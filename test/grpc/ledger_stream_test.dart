import 'package:fixnum/fixnum.dart';
import 'package:grpc/grpc.dart';
import 'package:sui_dart/grpc/generated/sui/rpc/v2/checkpoint.pb.dart' as pb;
import 'package:sui_dart/grpc/generated/sui/rpc/v2/event.pb.dart' as pb;
import 'package:sui_dart/grpc/generated/sui/rpc/v2/subscription_service.pbgrpc.dart';
import 'package:sui_dart/grpc/generated/sui/rpc/v2/ledger_service.pbgrpc.dart';
import 'package:sui_dart/grpc/generated/sui/rpc/v2/query_options.pb.dart' as pb;
import 'package:sui_dart/grpc/sui_grpc_client.dart';
import 'package:sui_dart/sui.dart';
import 'package:test/test.dart';

/// Events at checkpoints 1..3, one each. The first List call fails once.
class _LedgerService extends LedgerServiceBase {
  final requests = <ListEventsRequest>[];
  var failNext = true;
  var omitEventIndex = false;

  @override
  Future<GetServiceInfoResponse> getServiceInfo(
    ServiceCall call,
    GetServiceInfoRequest request,
  ) async => GetServiceInfoResponse(chainId: 'chain');

  @override
  Stream<ListEventsResponse> listEvents(
    ServiceCall call,
    ListEventsRequest request,
  ) async* {
    requests.add(request);
    if (failNext) {
      failNext = false;
      throw const GrpcError.unavailable('node restarting');
    }
    final after = request.options.hasAfter() ? request.options.after[0] : 0;
    final end = request.hasEndCheckpoint() ? request.endCheckpoint.toInt() : 4;
    for (var cp = 1; cp < end && cp <= 3; cp++) {
      if (cp <= after) continue;
      yield ListEventsResponse(
        event: pb.Event(
          packageId: '0x2',
          module: 'm',
          sender: '0x1',
          eventType: '0x2::m::E',
          checkpoint: Int64(cp),
          transactionDigest: 'D$cp',
          transactionIndex: Int64(0),
          eventIndex: omitEventIndex ? null : 0,
        ),
        watermark: pb.Watermark(
          cursor: [cp],
          checkpoint: Int64(cp - 1),
          cursorPosition: pb.LedgerPosition(
            checkpoint: Int64(cp),
            transactionIndex: Int64(0),
            eventIndex: 0,
          ),
        ),
      );
    }
    yield ListEventsResponse(
      end: pb.QueryEnd(reason: pb.QueryEndReason.QUERY_END_REASON_LEDGER_TIP),
      watermark: pb.Watermark(checkpoint: Int64(3)),
    );
  }

  @override
  Stream<ListCheckpointsResponse> listCheckpoints(
    ServiceCall call,
    ListCheckpointsRequest request,
  ) async* {
    // checkpoints 1..2 are indexed
    final start = request.startCheckpoint.toInt();
    for (var cp = start; cp <= 2; cp++) {
      yield ListCheckpointsResponse(
        checkpoint: pb.Checkpoint(sequenceNumber: Int64(cp), digest: 'C$cp'),
      );
    }
    yield ListCheckpointsResponse(
      end: pb.QueryEnd(reason: pb.QueryEndReason.QUERY_END_REASON_LEDGER_TIP),
      watermark: pb.Watermark(checkpoint: Int64(2)),
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// The live tip is 3: a cursor-only frame, then checkpoints 3 and 4.
class _Subscriptions extends SubscriptionServiceBase {
  @override
  Stream<SubscribeCheckpointsResponse> subscribeCheckpoints(
    ServiceCall call,
    SubscribeCheckpointsRequest request,
  ) async* {
    yield SubscribeCheckpointsResponse(cursor: Int64(2));
    for (final cp in [3, 4]) {
      yield SubscribeCheckpointsResponse(
        cursor: Int64(cp),
        checkpoint: pb.Checkpoint(sequenceNumber: Int64(cp), digest: 'C$cp'),
      );
    }
    await Future<void>.delayed(const Duration(days: 1));
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  late Server server;
  late SuiGrpcClient client;
  final ledger = _LedgerService();

  setUpAll(() async {
    server = Server.create(services: [ledger, _Subscriptions()]);
    await server.serve(address: 'localhost', port: 0);
    client = SuiGrpcClient(
      SuiGrpcClientOptions(
        baseUrl: 'localhost',
        port: server.port!,
        customChannel: ClientChannel(
          'localhost',
          port: server.port!,
          options: const ChannelOptions(
            credentials: ChannelCredentials.insecure(),
          ),
        ),
      ),
    );
  });

  tearDownAll(() async {
    await client.shutdown();
    await server.shutdown();
  });

  test('streamEvents retries a dropped call and resumes by token', () async {
    final statuses = <StreamStatus>[];
    final frames = await client
        .streamEvents(
          options: LedgerStreamOptions(
            startCheckpoint: 1,
            endCheckpoint: 4,
            retry: const StreamRetryOptions(
              initialDelay: Duration(milliseconds: 1),
            ),
            onStatus: statuses.add,
            completionFrames: true,
          ),
        )
        .toList();

    final items = frames.whereType<StreamItem<Event>>().toList();
    expect(items.map((f) => f.item.transactionDigest), ['D1', 'D2', 'D3']);
    expect(items.first.item.checkpoint, '1');
    expect(
      statuses.whereType<StreamRetrying>().single.reason,
      RetryReason.unavailable,
    );
    expect(
      (frames.last as StreamComplete).reason,
      StreamCompletionReason.checkpointBound,
    );

    // resuming after D1 asks the node to continue after its cursor
    final rest = await client
        .streamEvents(
          options: LedgerStreamOptions(
            startResumeToken: items.first.resumeToken,
            endCheckpoint: 4,
          ),
        )
        .toList();
    expect(
      rest.whereType<StreamItem<Event>>().map((f) => f.item.transactionDigest),
      ['D2', 'D3'],
    );
    expect(ledger.requests.last.options.after, [1]);

    // a token binds to its filter
    await expectLater(
      client
          .streamEvents(
            options: LedgerStreamOptions(
              startResumeToken: items.first.resumeToken,
              endCheckpoint: 4,
            ),
            filter: const EventFilter(sender: '0x1'),
          )
          .toList(),
      throwsA(
        isA<SuiStreamError>().having(
          (e) => e.code,
          'code',
          SuiStreamErrorCode.incompatibleToken,
        ),
      ),
    );
  });

  test('streamCheckpoints hands history over to the live feed', () async {
    final frames = await client
        .streamCheckpoints(
          options: const LedgerStreamOptions(startCheckpoint: 1),
        )
        .take(4)
        .toList();
    expect(
      frames.whereType<StreamItem<CheckpointResponse>>().map(
        (f) => f.item.sequenceNumber,
      ),
      ['1', '2', '3', '4'],
    );
  });

  test('a streamed event without its index is a protocol error', () async {
    ledger
      ..failNext = false
      ..omitEventIndex = true;
    addTearDown(() => ledger.omitEventIndex = false);
    await expectLater(
      client
          .streamEvents(
            options: const LedgerStreamOptions(
              startCheckpoint: 1,
              endCheckpoint: 4,
            ),
          )
          .toList(),
      throwsA(
        isA<SuiStreamError>().having(
          (e) => e.message,
          'message',
          'Ledger item is missing its event index',
        ),
      ),
    );
  });
}
