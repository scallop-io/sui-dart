import 'dart:async';
import 'dart:typed_data';

import 'package:sui_dart/core/ledger_stream.dart'
    show StreamAbort, streamFilterHash;
import 'package:sui_dart/grpc/types.dart' show EventFilter, QueryOrder;
import 'package:sui_dart/sui.dart';
import 'package:test/test.dart';

class _Flaky implements Exception {}

/// A transactions stream over checkpoints 1..[last], one transaction each.
/// Pages read up to [tip]; each subscription runs the next of [feeds].
class _FakeAdapter extends LedgerStreamAdapter<int, String> {
  _FakeAdapter({this.tip = 3, this.feeds = const []});

  int tip;
  final List<Stream<int> Function()> feeds;
  int subscriptions = 0;
  final pages = <StreamPageRequest>[];

  @override
  String get transport => 'grpc';
  @override
  StreamFamily get family => StreamFamily.transactions;
  @override
  bool get liveFromTip => true;

  @override
  Future<({String chain, Object? filter, BigInt? indexedTip})>
  initialize() async => (chain: 'test', filter: null, indexedTip: null);

  @override
  Future<BigInt> indexedTip() async => BigInt.from(tip);

  static StreamPosition position(int cp) => StreamPosition.item(
    BigInt.from(cp),
    transactionIndex: BigInt.zero,
    cursor: Uint8List.fromList([cp]),
  );

  @override
  Stream<StreamPageEvent<int>> fetchPage(StreamPageRequest r) async* {
    pages.add(r);
    final ascending = r.order == QueryOrder.ascending;
    final start = r.start?.toInt() ?? 0;
    final end = r.end?.toInt();
    var items = [
      for (var cp = 1; cp <= tip; cp++)
        if (cp >= start && (end == null || cp < end)) cp,
    ];
    if (r.after != null) items = items.where((cp) => cp > r.after![0]).toList();
    if (r.before != null) {
      items = items.where((cp) => cp < r.before![0]).toList();
    }
    if (!ascending) items = items.reversed.toList();
    final page = items.take(2).toList();
    for (final cp in page) {
      yield StreamPageItem(position(cp), cp);
    }
    final more = items.length > 2;
    yield StreamPageEnd(
      more: more,
      cursor: more ? Uint8List.fromList([page.last]) : null,
      covered: ascending
          ? BigInt.from(end == null ? tip : min(tip, end - 1))
          : null,
    );
  }

  @override
  Stream<StreamLiveEvent<int>> subscribe(
    StreamBound? from,
    void Function() onOpen,
  ) => feeds[subscriptions++]().map((cp) => StreamLiveEvent(position(cp), cp));

  @override
  String mapItem(int item) => 'tx$item';

  @override
  RetryReason? retryReason(Object error) =>
      error is _Flaky ? RetryReason.unavailable : null;
}

int min(int a, int b) => a < b ? a : b;

const _fast = StreamRetryOptions(
  initialDelay: Duration(milliseconds: 1),
  maxDelay: Duration(milliseconds: 2),
  maxAttempts: 2,
);

List<String> _items(List<StreamFrame<String>> frames) => [
  for (final frame in frames)
    if (frame is StreamItem<String>) frame.item,
];

void main() {
  test('a finite read delivers each item once and completes', () async {
    final frames = await ledgerStream(
      const LedgerStreamOptions(
        startCheckpoint: 1,
        follow: false,
        completionFrames: true,
      ),
      () => _FakeAdapter(),
    ).toList();
    expect(_items(frames), ['tx1', 'tx2', 'tx3']);
    final complete = frames.last as StreamComplete<String>;
    expect(complete.reason, StreamCompletionReason.indexedTip);
    expect(complete.resumeToken, startsWith('sui-stream:'));
  });

  test('a descending read reaches genesis', () async {
    final frames = await ledgerStream(
      const LedgerStreamOptions(
        order: QueryOrder.descending,
        completionFrames: true,
      ),
      () => _FakeAdapter(),
    ).toList();
    expect(_items(frames), ['tx3', 'tx2', 'tx1']);
    expect(
      (frames.last as StreamComplete).reason,
      StreamCompletionReason.genesis,
    );
  });

  test('a resume token continues right after its item', () async {
    final first = await ledgerStream(
      const LedgerStreamOptions(startCheckpoint: 1, follow: false),
      () => _FakeAdapter(),
    ).toList();
    final token = (first[1] as StreamItem<String>).resumeToken;

    final rest = await ledgerStream(
      LedgerStreamOptions(startResumeToken: token, follow: false),
      () => _FakeAdapter(tip: 5),
    ).toList();
    expect(_items(rest), ['tx3', 'tx4', 'tx5']);
  });

  test('tokens are checked against the stream', () async {
    final frames = await ledgerStream(
      const LedgerStreamOptions(startCheckpoint: 1, follow: false),
      () => _FakeAdapter(),
    ).toList();
    final token = (frames.first as StreamItem<String>).resumeToken;

    Matcher code(SuiStreamErrorCode code) =>
        throwsA(isA<SuiStreamError>().having((e) => e.code, 'code', code));
    expect(
      ledgerStream(
        const LedgerStreamOptions(startResumeToken: 'sui-stream:AAAA'),
        () => _FakeAdapter(),
      ).toList(),
      code(SuiStreamErrorCode.invalidToken),
    );
    expect(
      ledgerStream(
        LedgerStreamOptions(
          startResumeToken: token,
          order: QueryOrder.descending,
        ),
        () => _FakeAdapter(),
      ).toList(),
      code(SuiStreamErrorCode.incompatibleToken),
    );
    expect(
      ledgerStream(
        const LedgerStreamOptions(follow: false),
        () => _FakeAdapter(),
      ).toList(),
      code(SuiStreamErrorCode.invalidOptions),
    );
  });

  test('a dropped feed reconnects without losing or repeating items', () async {
    final statuses = <StreamStatus>[];
    late _FakeAdapter adapter;
    adapter = _FakeAdapter(
      feeds: [
        // live tip at 5: the core replays the gap first, then the feed fails
        () async* {
          adapter.tip = 5;
          yield 5;
          throw _Flaky();
        },
        // after the reconnect the index has 6, which the feed repeats
        () async* {
          adapter.tip = 6;
          yield 6;
          yield 7;
          await Completer<void>().future;
        },
      ],
    );
    final frames = await ledgerStream(
      LedgerStreamOptions(
        startCheckpoint: 1,
        retry: _fast,
        pollInterval: const Duration(milliseconds: 5),
        onStatus: statuses.add,
      ),
      () => adapter,
    ).take(7).toList();

    expect(_items(frames), ['tx1', 'tx2', 'tx3', 'tx4', 'tx5', 'tx6', 'tx7']);
    expect(
      statuses.whereType<StreamRetrying>().single.reason,
      RetryReason.unavailable,
    );
    expect(adapter.subscriptions, 2);
    // the reconnect resumed after what was covered, not from the start
    expect(
      adapter.pages.where((r) => r.start == BigInt.one && r.after == null),
      hasLength(1),
    );
    expect(adapter.pages.where((r) => r.start == BigInt.from(6)), isNotEmpty);
  });

  test(
    'a feed that keeps ending without progress fails as disconnected',
    () async {
      await expectLater(
        ledgerStream(
          const LedgerStreamOptions(startCheckpoint: 1, retry: _fast),
          () => _FakeAdapter(
            feeds: [
              for (var i = 0; i < 4; i++) () => const Stream<int>.empty(),
            ],
          ),
        ).toList(),
        throwsA(
          isA<SuiStreamError>().having(
            (e) => e.code,
            'code',
            SuiStreamErrorCode.disconnected,
          ),
        ),
      );
    },
  );

  test('an error with no retry reason ends the stream at once', () async {
    final adapter = _FakeAdapter(
      feeds: [() => Stream<int>.error(StateError('bad'))],
    );
    await expectLater(
      ledgerStream(
        const LedgerStreamOptions(startCheckpoint: 1, retry: _fast),
        () => adapter,
      ).toList(),
      throwsStateError,
    );
    expect(adapter.subscriptions, 1);
  });

  test('cancelling closes a quiet feed', () async {
    var cancelled = false;
    final adapter = _FakeAdapter(
      feeds: [
        () => Stream<int>.multi((controller) {
          controller.onCancel = () => cancelled = true;
        }),
      ],
    );
    final items = <StreamFrame<String>>[];
    final subscription = ledgerStream(
      const LedgerStreamOptions(startCheckpoint: 1),
      () => adapter,
    ).listen(items.add);
    while (adapter.subscriptions == 0) {
      await Future<void>.delayed(const Duration(milliseconds: 1));
    }
    await subscription.cancel().timeout(const Duration(seconds: 1));
    expect(_items(items), ['tx1', 'tx2', 'tx3']);
    expect(cancelled, isTrue);
  });

  group('cancel', () {
    /// Runs [body] and returns the errors that escaped to the zone.
    Future<List<Object>> uncaught(Future<void> Function() body) async {
      final errors = <Object>[];
      await runZonedGuarded(body, (error, _) => errors.add(error));
      await Future<void>.delayed(const Duration(milliseconds: 150));
      return errors;
    }

    Future<void> cancelWhilePending(_Pending adapter) async {
      final statuses = <StreamStatus>[];
      final subscription = ledgerStream(
        LedgerStreamOptions(
          startCheckpoint: 1,
          endCheckpoint: 5,
          retry: const StreamRetryOptions(initialDelay: Duration(seconds: 5)),
          onStatus: statuses.add,
        ),
        () => adapter,
      ).listen((_) {}, onError: (Object e) => fail('error after cancel: $e'));
      await Future<void>.delayed(const Duration(milliseconds: 20));
      final count = statuses.length;
      await subscription.cancel().timeout(const Duration(seconds: 1));
      await Future<void>.delayed(const Duration(milliseconds: 100));
      expect(statuses, hasLength(count));
    }

    test('during a failing initialize ends quietly', () async {
      expect(
        await uncaught(() => cancelWhilePending(_Pending(init: true))),
        isEmpty,
      );
    });

    test('during a retry sleep ends quietly', () async {
      expect(
        await uncaught(
          () => cancelWhilePending(_Pending(page: true, delay: Duration.zero)),
        ),
        isEmpty,
      );
    });

    test('during a failing page ends quietly', () async {
      expect(
        await uncaught(() => cancelWhilePending(_Pending(page: true))),
        isEmpty,
      );
    });
  });

  test('waits remove their abort listener', () async {
    final abort = StreamAbort();
    for (var i = 0; i < 3; i++) {
      await abort.sleep(Duration.zero);
      await abort.race(Future.value(i));
      await abort.guard(Stream.fromIterable([i])).toList();
    }
    expect(abort.listenerCount, 0);
  });

  test('a guard listened to after the abort closes at once', () async {
    final abort = StreamAbort()..abort();
    final source = StreamController<int>();
    expect(await abort.guard(source.stream).toList(), isEmpty);
    expect(source.hasListener, isFalse);
  });

  test('backoff stays within maxDelay at high attempt counts', () async {
    final delays = <Duration>[];
    await expectLater(
      ledgerStream(
        LedgerStreamOptions(
          startCheckpoint: 1,
          endCheckpoint: 5,
          retry: const StreamRetryOptions(
            maxDelay: Duration(microseconds: 1),
            maxAttempts: 60,
          ),
          onStatus: (status) {
            if (status is StreamRetrying) delays.add(status.delay);
          },
        ),
        () => _Pending(page: true, delay: Duration.zero),
      ).toList(),
      throwsA(isA<_Flaky>()),
    );
    expect(delays, hasLength(60));
    expect(
      delays.every((d) => d.inMicroseconds >= 0 && d.inMicroseconds <= 1),
      isTrue,
    );
  });

  test('a full event type hashes into tokens unchanged', () {
    final filter = resolveEventFilter(
      EventFilter(
        eventType: '0x2::coin::CoinCreated<0x2::sui::SUI>',
        sender: '0x${'ab' * 32}',
      ),
    ).toJson();
    expect(filter['eventType'], '0x2::coin::CoinCreated<0x2::sui::SUI>');
    expect(
      resolveEventFilter(
        const EventFilter(eventType: '0x2::kiosk::ItemListed'),
      ).wireEventType,
      '${normalizeSuiAddress('0x2')}::kiosk::ItemListed',
    );
    final hash = streamFilterHash(
      filter,
    ).map((b) => b.toRadixString(16).padLeft(2, '0')).join();
    // the same filter hashed by @mysten/sui 3.0.1
    expect(
      hash,
      'f0b2f859c0be9c23a5a646e4b87056b1e85c86068a7a5b3b10dfdac8d3e89db3',
    );
  });
}

/// Fails retryably after [delay], in initialize or in every page.
class _Pending extends _FakeAdapter {
  _Pending({
    this.init = false,
    this.page = false,
    this.delay = const Duration(milliseconds: 50),
  });

  final bool init;
  final bool page;
  final Duration delay;

  @override
  Future<({String chain, Object? filter, BigInt? indexedTip})>
  initialize() async {
    if (init) {
      await Future<void>.delayed(delay);
      throw _Flaky();
    }
    return super.initialize();
  }

  @override
  Stream<StreamPageEvent<int>> fetchPage(StreamPageRequest r) async* {
    await Future<void>.delayed(delay);
    if (page) throw _Flaky();
    yield* super.fetchPage(r);
  }
}
