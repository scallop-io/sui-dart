import 'dart:typed_data';

import 'package:fixnum/fixnum.dart';
import 'package:grpc/grpc.dart';
import 'package:protobuf/well_known_types/google/protobuf/timestamp.pb.dart';
import 'package:sui_dart/grpc/generated/google/rpc/status.pb.dart' as rpc;
import 'package:sui_dart/grpc/generated/sui/rpc/v2/checkpoint.pb.dart' as pb;
import 'package:sui_dart/grpc/generated/sui/rpc/v2/checkpoint_summary.pb.dart'
    as pb;
import 'package:sui_dart/grpc/generated/sui/rpc/v2/effects.pb.dart' as pb;
import 'package:sui_dart/grpc/generated/sui/rpc/v2/executed_transaction.pb.dart'
    as pb;
import 'package:sui_dart/grpc/generated/sui/rpc/v2/execution_status.pb.dart'
    as pb;
import 'package:sui_dart/grpc/generated/sui/rpc/v2/ledger_service.pbgrpc.dart';
import 'package:sui_dart/grpc/generated/sui/rpc/v2/query_options.pb.dart' as pb;
import 'package:sui_dart/grpc/generated/sui/rpc/v2/signature_verification_service.pbgrpc.dart';
import 'package:sui_dart/grpc/generated/sui/rpc/v2/state_service.pbgrpc.dart'
    hide Balance, CoinMetadata, DynamicField;
import 'package:sui_dart/grpc/generated/sui/rpc/v2/transaction.pb.dart' as pb;
import 'package:sui_dart/grpc/sui_grpc_client.dart';
import 'package:sui_dart/sui.dart' hide Transaction;
import 'package:test/test.dart';

class _LedgerService extends LedgerServiceBase {
  ListCheckpointsRequest? lastList;

  @override
  Stream<ListCheckpointsResponse> listCheckpoints(
    ServiceCall call,
    ListCheckpointsRequest request,
  ) async* {
    lastList = request;
    for (final seq in [10, 11]) {
      yield ListCheckpointsResponse(watermark: pb.Watermark(cursor: [seq]));
      yield ListCheckpointsResponse(
        checkpoint: pb.Checkpoint(
          sequenceNumber: Int64(seq),
          digest: 'digest-$seq',
          summary: pb.CheckpointSummary(
            epoch: Int64(3),
            timestamp: Timestamp(seconds: Int64(seq), nanos: 5000000),
          ),
        ),
      );
    }
    yield ListCheckpointsResponse(
      end: pb.QueryEnd(reason: pb.QueryEndReason.QUERY_END_REASON_LEDGER_TIP),
    );
  }

  @override
  Future<GetTransactionResponse> getTransaction(
    ServiceCall call,
    GetTransactionRequest request,
  ) async => GetTransactionResponse(
    transaction: pb.ExecutedTransaction(
      digest: request.digest,
      transaction: pb.Transaction(sender: '0x7'),
      effects: pb.TransactionEffects(
        status: pb.ExecutionStatus(
          success: false,
          error: pb.ExecutionError(
            abort: pb.MoveAbort(
              abortCode: Int64(2),
              cleverError: pb.CleverError(
                errorCode: Int64(2),
                lineNumber: Int64(14),
                constantName: 'EBad',
                raw: [1, 2],
              ),
            ),
          ),
        ),
      ),
    ),
  );

  @override
  Future<BatchGetObjectsResponse> batchGetObjects(
    ServiceCall call,
    BatchGetObjectsRequest request,
  ) async => BatchGetObjectsResponse(
    objects: [
      for (final _ in request.requests)
        GetObjectResult(
          error: rpc.Status(code: StatusCode.notFound, message: 'not found'),
        ),
    ],
  );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _StateService extends StateServiceBase {
  @override
  Future<GetCoinInfoResponse> getCoinInfo(
    ServiceCall call,
    GetCoinInfoRequest request,
  ) async => throw const GrpcError.internal('storage hiccup');

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _VerifyService extends SignatureVerificationServiceBase {
  VerifySignatureRequest? last;
  bool aliasesChecked = true;

  @override
  Future<VerifySignatureResponse> verifySignature(
    ServiceCall call,
    VerifySignatureRequest request,
  ) async {
    last = request;
    return VerifySignatureResponse(
      isValid: true,
      addressAliasesChecked: aliasesChecked && request.checkAddressAliases,
    );
  }
}

void main() {
  late Server server;
  late SuiGrpcClient client;
  final ledger = _LedgerService();
  final verify = _VerifyService();

  setUpAll(() async {
    server = Server.create(services: [ledger, verify, _StateService()]);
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

  test('listCheckpoints pages checkpoint summaries', () async {
    final page = await client.listCheckpoints(
      limit: 5,
      startCheckpoint: 10,
      endCheckpoint: 12,
    );
    expect(ledger.lastList!.startCheckpoint, Int64(10));
    expect(ledger.lastList!.options.limit, 6);
    expect(page.data.map((cp) => cp.sequenceNumber), ['10', '11']);
    expect(page.data.first.timestampMs, '10005');
    expect(page.data.first.epoch, '3');
    expect(page.hasNextPage, isFalse);
    expect(page.startCursor, 'Cg==');
    expect(page.nextCursor, 'Cw==');
  });

  test('a transaction has a sender and a full clever error', () async {
    final tx = await client.getTransaction('D');
    expect(tx.sender, normalizeSuiAddress('0x7'));
    final error = tx.status.error!;
    final clever = (error.detail as AbortDetail).abort.cleverError!;
    expect(clever.errorCode, 2);
    expect(clever.lineNumber, 14);
    expect(clever.value, 'AQI=');
    expect(error.message, contains("'EBad': AQI="));
  });

  test('verifySignature checks address aliases by default', () async {
    final result = await client.verifySignature(
      'AA==',
      address: '0x5',
      personalMessage: 'hi',
    );
    expect(result.isValid, isTrue);
    expect(verify.last!.checkAddressAliases, isTrue);
    expect(verify.last!.message.name, 'PersonalMessage');
    expect(verify.last!.address, normalizeSuiAddress('0x5'));

    verify.aliasesChecked = false;
    await expectLater(
      client.verifySignature('AA==', address: '0x5', personalMessage: 'hi'),
      throwsStateError,
    );
    final strict = await client.verifySignature(
      'AA==',
      address: '0x5',
      transaction: Uint8List(1),
      checkAddressAliases: false,
    );
    expect(strict.isValid, isTrue);
    verify.aliasesChecked = true;

    expect(
      (await client.verifySignature(
        '%%',
        address: '0x5',
        personalMessage: 'hi',
      )).isValid,
      isFalse,
    );
  });

  test(
    'getAddressAliases without an alias object is the address alone',
    () async {
      final aliases = await client.getAddressAliases('0x5');
      expect(aliases.enabled, isFalse);
      expect(aliases.aliases, [normalizeSuiAddress('0x5')]);
    },
  );

  test('verify helpers ask the node when given a client', () async {
    final keypair = Ed25519Keypair();
    final message = Uint8List.fromList([1, 2]);
    final signed = keypair.signPersonalMessage(message);
    final key = await verifyPersonalMessageSignature(
      message,
      signed.signature,
      client: client.core,
      address: keypair.toSuiAddress(),
    );
    expect(key.toSuiAddress(), keypair.toSuiAddress());
    expect(verify.last!.address, keypair.toSuiAddress());
  });

  test('events are [] when asked for; an empty cursor is none', () async {
    final tx = await client.getTransaction(
      'D',
      include: const TransactionIncludeOptions(events: true),
    );
    expect(tx.events, isEmpty);

    await client.listCheckpoints(after: '', limit: 1);
    expect(ledger.lastList!.options.hasAfter(), isFalse);
  });

  test(
    'a failed coin metadata read throws, never reads as unregistered',
    () async {
      await expectLater(
        client.getCoinMetadata('0x2::sui::SUI'),
        throwsA(
          isA<GrpcError>().having((e) => e.code, 'code', StatusCode.internal),
        ),
      );
    },
  );
}
