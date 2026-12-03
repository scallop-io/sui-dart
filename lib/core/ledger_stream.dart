import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:bcs_dart/bcs.dart';
import 'package:meta/meta.dart' show visibleForTesting;
import 'package:sui_dart/grpc/types.dart' show QueryOrder;
import 'package:sui_dart/utils/error.dart';
import 'package:sui_dart/utils/sha.dart' show blake2b;

// The core owns tokens, planning, paging, the live handoff, retries,
// deduplication and statuses; a transport adapter reads pages, opens
// subscriptions and builds positions.

enum SuiStreamErrorCode {
  /// An invalid option or bound. Never retried.
  invalidOptions,

  /// Not a resume token, an unsupported version, or a non-canonical encoding.
  invalidToken,

  /// A token from another transport, chain, family or filter, or a changed
  /// order.
  incompatibleToken,

  /// The server pruned the history the stream needs.
  historyUnavailable,

  /// The server broke a documented invariant.
  protocol,

  /// The live feed kept ending without progress until the retry budget ran
  /// out.
  disconnected,
}

/// A ledger stream failure that is not a transport error.
class SuiStreamError extends SuiClientError {
  const SuiStreamError(this.code, super.message, {super.cause});

  final SuiStreamErrorCode code;
}

/// Internal: a live feed ended. Never escapes a stream.
class _Disconnected implements Exception {
  const _Disconnected();
}

enum StreamFamily { checkpoints, transactions, events }

enum StreamDelivery { subscribe, poll }

sealed class StreamFrame<T> {
  const StreamFrame();
}

/// An item. Save [resumeToken] only once the item is processed: a stream
/// started from it continues after the item.
class StreamItem<T> extends StreamFrame<T> {
  const StreamItem(this.item, this.resumeToken);

  final T item;
  final String resumeToken;
}

/// A resumable position no item reported, such as the end of an empty range.
/// Sent only with [LedgerStreamOptions.progressFrames].
class StreamProgress<T> extends StreamFrame<T> {
  const StreamProgress(this.resumeToken);

  final String resumeToken;
}

enum StreamCompletionReason {
  checkpointBound,
  indexedTip,
  genesis,
  retentionLimit,
}

/// Sent once after a finite stream finishes, with
/// [LedgerStreamOptions.completionFrames].
class StreamComplete<T> extends StreamFrame<T> {
  const StreamComplete(this.reason, [this.resumeToken]);

  final StreamCompletionReason reason;

  /// The last delivered position, if there is one.
  final String? resumeToken;
}

/// Connection state, for diagnostics only. Use frame tokens to resume.
sealed class StreamStatus {
  const StreamStatus();
}

/// An attempt is starting; [attempt] counts failures without progress.
class StreamConnecting extends StreamStatus {
  const StreamConnecting(this.attempt);
  final int attempt;
}

/// The attempt received its first page or live frame, or its feed opened.
class StreamConnected extends StreamStatus {
  const StreamConnected();
}

class StreamRetrying extends StreamStatus {
  const StreamRetrying(this.attempt, this.delay, this.reason, this.error);
  final int attempt;
  final Duration delay;
  final RetryReason reason;
  final Object error;
}

class StreamRetryOptions {
  /// Each further failure doubles it.
  final Duration initialDelay;
  final Duration maxDelay;

  /// Consecutive failures without progress before the stream throws. 0
  /// disables retries.
  final int maxAttempts;

  const StreamRetryOptions({
    this.initialDelay = const Duration(milliseconds: 250),
    this.maxDelay = const Duration(seconds: 30),
    this.maxAttempts = 10,
  });
}

class LedgerStreamOptions {
  /// Start at this checkpoint (inclusive). Give this or [startResumeToken];
  /// a finite ascending read needs one.
  final int? startCheckpoint;

  /// Continue after the frame that carried this token.
  final String? startResumeToken;

  /// A finite stream stops before this checkpoint.
  final int? endCheckpoint;

  /// Defaults to the token's order, else ascending.
  final QueryOrder? order;

  /// Keep following new checkpoints. Defaults to true for an ascending
  /// stream without an end.
  final bool? follow;
  final StreamDelivery delivery;

  /// Between polls, and between reads while the server indexes.
  final Duration pollInterval;
  final StreamRetryOptions retry;

  /// Called synchronously with each status. Throwing ends the stream.
  final void Function(StreamStatus status)? onStatus;
  final bool completionFrames;
  final bool progressFrames;

  const LedgerStreamOptions({
    this.startCheckpoint,
    this.startResumeToken,
    this.endCheckpoint,
    this.order,
    this.follow,
    this.delivery = StreamDelivery.subscribe,
    this.pollInterval = const Duration(seconds: 1),
    this.retry = const StreamRetryOptions(),
    this.onStatus,
    this.completionFrames = false,
    this.progressFrames = false,
  });
}

enum PositionKind { item, boundary, progress }

/// Where a stream stands. `item`: a delivered item in [checkpoint].
/// `boundary`: just before [checkpoint], or with [transactionIndex] just
/// before that key. `progress`: a cursor without a checkpoint (GraphQL).
/// [nextUncovered] is the first checkpoint not known to be delivered.
class StreamPosition {
  final PositionKind kind;
  final Uint8List? cursor;
  final BigInt? checkpoint;
  final BigInt? transactionIndex;
  final int? eventIndex;
  final String? itemId;
  final BigInt? nextUncovered;

  const StreamPosition._(
    this.kind, {
    this.cursor,
    this.checkpoint,
    this.transactionIndex,
    this.eventIndex,
    this.itemId,
    this.nextUncovered,
  });

  factory StreamPosition.item(
    BigInt checkpoint, {
    Uint8List? cursor,
    BigInt? transactionIndex,
    int? eventIndex,
    String? itemId,
    BigInt? nextUncovered,
  }) => StreamPosition._(
    PositionKind.item,
    checkpoint: checkpoint,
    cursor: cursor,
    transactionIndex: transactionIndex,
    eventIndex: eventIndex,
    itemId: itemId,
    nextUncovered: nextUncovered,
  );

  /// Zero indexes are the plain boundary, which resumes without a cursor.
  factory StreamPosition.boundary(
    BigInt checkpoint, {
    Uint8List? cursor,
    BigInt? transactionIndex,
    int? eventIndex,
    BigInt? nextUncovered,
  }) {
    final inside =
        (transactionIndex ?? BigInt.zero) != BigInt.zero ||
        (eventIndex ?? 0) != 0;
    return StreamPosition._(
      PositionKind.boundary,
      checkpoint: checkpoint,
      cursor: inside ? cursor : null,
      transactionIndex: inside ? transactionIndex : null,
      eventIndex: inside ? eventIndex : null,
      nextUncovered: nextUncovered,
    );
  }

  factory StreamPosition.progress(Uint8List cursor) =>
      StreamPosition._(PositionKind.progress, cursor: cursor);

  /// Whether items of its checkpoint can lie on both sides of it.
  bool get insideCheckpoint =>
      kind == PositionKind.item || transactionIndex != null;

  static final _bcs = Bcs.struct('StreamPosition', {
    'kind': Bcs.enumeration('StreamPositionKind', {
      'Item': null,
      'Boundary': null,
      'Progress': null,
    }),
    'cursor': Bcs.option(Bcs.byteVector()),
    'checkpoint': Bcs.option(Bcs.u64()),
    'transactionIndex': Bcs.option(Bcs.u64()),
    'eventIndex': Bcs.option(Bcs.u32()),
    'itemId': Bcs.option(Bcs.string()),
    'nextUncovered': Bcs.option(Bcs.u64()),
  });

  Map<String, dynamic> _toBcs() => {
    'kind': {_kindNames[kind.index]: true},
    'cursor': cursor,
    'checkpoint': checkpoint,
    'transactionIndex': transactionIndex,
    'eventIndex': eventIndex,
    'itemId': itemId,
    'nextUncovered': nextUncovered,
  };

  static StreamPosition _fromBcs(Map value) {
    BigInt? big(dynamic v) => v == null ? null : BigInt.parse('$v');
    return StreamPosition._(
      PositionKind.values[_kindNames.indexOf(value['kind'][r'$kind'])],
      cursor: value['cursor'] == null
          ? null
          : Uint8List.fromList(List<int>.from(value['cursor'])),
      checkpoint: big(value['checkpoint']),
      transactionIndex: big(value['transactionIndex']),
      eventIndex: value['eventIndex'],
      itemId: value['itemId'],
      nextUncovered: big(value['nextUncovered']),
    );
  }

  static const _kindNames = ['Item', 'Boundary', 'Progress'];
}

/// Ledger order of two positions, or null where coordinates don't decide it.
int? comparePositions(StreamPosition a, StreamPosition b) {
  final ca = a.checkpoint, cb = b.checkpoint;
  if (ca == null || cb == null) return null;
  if (ca != cb) return ca.compareTo(cb).sign;
  if (a.kind == PositionKind.boundary && b.kind == PositionKind.boundary) {
    return _compareKeys(a, b);
  }
  if (a.kind == PositionKind.boundary) return _boundaryToItem(a, b);
  if (b.kind == PositionKind.boundary) {
    final comparison = _boundaryToItem(b, a);
    return comparison == null ? null : -comparison;
  }
  if (a.itemId != null || b.itemId != null) {
    return a.itemId == b.itemId ? 0 : null;
  }
  return _compareKeys(a, b);
}

int _compareKeys(StreamPosition a, StreamPosition b) {
  final tx = (a.transactionIndex ?? BigInt.zero).compareTo(
    b.transactionIndex ?? BigInt.zero,
  );
  if (tx != 0) return tx.sign;
  return (a.eventIndex ?? 0).compareTo(b.eventIndex ?? 0).sign;
}

int? _boundaryToItem(StreamPosition boundary, StreamPosition item) {
  if (boundary.transactionIndex == null) return -1;
  if (item.transactionIndex == null) return null;
  return _compareKeys(boundary, item) <= 0 ? -1 : 1;
}

BigInt? _nextUncoveredAt(StreamPosition position, StreamFamily family) {
  if (position.nextUncovered != null) return position.nextUncovered;
  final checkpoint = position.checkpoint;
  if (checkpoint == null) return null;
  return position.kind == PositionKind.item &&
          family == StreamFamily.checkpoints
      ? checkpoint + BigInt.one
      : checkpoint;
}

const _tokenPrefix = 'sui-stream:';

final _envelope = Bcs.enumeration('StreamToken', {
  'V1': Bcs.struct('StreamTokenV1', {
    'transport': Bcs.enumeration('StreamTransport', {
      'grpc': null,
      'graphql': null,
    }),
    'family': Bcs.enumeration('StreamFamily', {
      'checkpoints': null,
      'transactions': null,
      'events': null,
    }),
    'chain': Bcs.string(),
    // blake2b-256 of the canonical resolved filter
    'filter': Bcs.fixedArray(32, Bcs.u8()),
    'order': Bcs.enumeration('StreamOrder', {
      'ascending': null,
      'descending': null,
    }),
    'position': StreamPosition._bcs,
  }),
});

class _Token {
  final String transport;
  final StreamFamily family;
  final String chain;
  final Uint8List filter;
  final QueryOrder order;
  final StreamPosition position;

  const _Token(
    this.transport,
    this.family,
    this.chain,
    this.filter,
    this.order,
    this.position,
  );
}

String _encodeToken(_Token token) =>
    _tokenPrefix +
    base64Encode(
      _envelope.serialize({
        'V1': {
          'transport': {token.transport: true},
          'family': {token.family.name: true},
          'chain': token.chain,
          'filter': token.filter,
          'order': {token.order.name: true},
          'position': token.position._toBcs(),
        },
      }).toBytes(),
    );

/// Rejects anything [_encodeToken] would not produce byte for byte.
_Token _decodeToken(String value) {
  SuiStreamError invalid([Object? cause]) => SuiStreamError(
    SuiStreamErrorCode.invalidToken,
    'Invalid or unsupported stream resume token',
    cause: cause,
  );
  _Token token;
  try {
    if (!value.startsWith(_tokenPrefix)) throw const FormatException();
    final v1 = _envelope.parse(
      base64Decode(value.substring(_tokenPrefix.length)),
    )['V1'];
    token = _Token(
      v1['transport'][r'$kind'],
      StreamFamily.values.byName(v1['family'][r'$kind']),
      v1['chain'],
      Uint8List.fromList(List<int>.from(v1['filter'])),
      QueryOrder.values.byName(v1['order'][r'$kind']),
      StreamPosition._fromBcs(v1['position']),
    );
  } catch (cause) {
    throw invalid(cause);
  }
  // re-encoding rejects trailing bytes and non-canonical BCS or base64
  if (_encodeToken(token) != value) throw invalid();
  final position = token.position;
  if (position.kind == PositionKind.progress
      ? position.checkpoint != null || position.cursor == null
      : position.checkpoint == null) {
    throw invalid();
  }
  return token;
}

bool _sameBytes(List<int>? a, List<int>? b) {
  if (a == null || b == null || a.length != b.length) return false;
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}

/// Binds tokens to the resolved filter: blake2b-256 of JSON with sorted keys.
Uint8List streamFilterHash(Object? filter) =>
    blake2b(utf8.encode(_canonical(filter)));

String _canonical(Object? value) {
  if (value == null) return 'null';
  if (value is BigInt) return jsonEncode(value.toString());
  if (value is List) return '[${value.map(_canonical).join(',')}]';
  if (value is Map) {
    final entries = value.entries.where((e) => e.value != null).toList()
      ..sort((a, b) => '${a.key}'.compareTo('${b.key}'));
    return '{${entries.map((e) => '${jsonEncode('${e.key}')}:${_canonical(e.value)}').join(',')}}';
  }
  return jsonEncode(value);
}

/// A checkpoint start (inclusive), or a position the stream continues after.
sealed class StreamBound {
  const StreamBound();
}

class CheckpointBound extends StreamBound {
  const CheckpointBound(this.checkpoint);
  final BigInt checkpoint;
}

class PositionBound extends StreamBound {
  const PositionBound(this.position);
  final StreamPosition position;
}

/// One page: checkpoints `[start, end)`, after the start-side cursor.
class StreamPageRequest {
  BigInt? start;
  BigInt? end;

  /// Ascending: continue after this cursor. Descending: [before].
  Uint8List? after;
  Uint8List? before;
  final QueryOrder order;

  StreamPageRequest(this.order);

  StreamPageRequest copy() => StreamPageRequest(order)
    ..start = start
    ..end = end
    ..after = after
    ..before = before;
}

/// A page item, or without one, a resume point the server reported mid-page.
/// A page ends with exactly one [StreamPageEnd].
sealed class StreamPageEvent<I> {
  const StreamPageEvent();
}

class StreamPageItem<I> extends StreamPageEvent<I> {
  const StreamPageItem(this.position, [this.item]);
  final StreamPosition position;
  final I? item;
}

class StreamPageEnd<I> extends StreamPageEvent<I> {
  const StreamPageEnd({
    required this.more,
    this.cursor,
    this.position,
    this.covered,
    this.retainedFrom,
    this.notIndexed = false,
  });

  /// [cursor] continues the scan; [position] is that point, where reported.
  final bool more;
  final Uint8List? cursor;
  final StreamPosition? position;

  /// Ascending, last page: every match through this checkpoint was read.
  final BigInt? covered;

  /// A descending read without a low end stopped at this oldest checkpoint.
  final BigInt? retainedFrom;

  /// The server has not indexed what the page needs; wait and read again.
  final bool notIndexed;
}

class StreamLiveEvent<I> {
  const StreamLiveEvent(this.position, [this.item]);
  final StreamPosition position;

  /// Null for progress.
  final I? item;
}

abstract class LedgerStreamAdapter<I, T> {
  /// `grpc` or `graphql`; part of every token.
  String get transport;
  StreamFamily get family;

  /// True: subscriptions start at the live tip, so the core pages history
  /// first and replays the gap. False: `subscribe(from)` backfills on the
  /// server.
  bool get liveFromTip;

  /// Resume adapters only: whether `subscribe(from)` can backfill from [from].
  bool canResume(StreamBound from) => true;

  /// The chain, the resolved filter hashed into tokens, and optionally the
  /// indexed tip.
  Future<({String chain, Object? filter, BigInt? indexedTip})> initialize();
  Future<BigInt> indexedTip();
  Stream<StreamPageEvent<I>> fetchPage(StreamPageRequest request);

  /// [onOpen] reports `Connected` for a feed that can stay quiet.
  Stream<StreamLiveEvent<I>> subscribe(
    StreamBound? from,
    void Function() onOpen,
  );
  T mapItem(I item);

  /// Why retrying may get past [error], or null when it cannot.
  RetryReason? retryReason(Object error);
}

@visibleForTesting
class StreamAbort {
  bool aborted = false;

  int get listenerCount => _listeners.length;

  final _listeners = <void Function()>{};

  void abort() {
    if (aborted) return;
    aborted = true;
    for (final listener in [..._listeners]) {
      listener();
    }
  }

  // Each listener lives only as long as one wait.
  void Function() _listen(void Function() listener) {
    _listeners.add(listener);
    return () => _listeners.remove(listener);
  }

  /// [future]'s result, or [_Aborted] once aborted. A late error of [future]
  /// is dropped.
  Future<R> race<R>(Future<R> future) {
    if (aborted) {
      future.ignore();
      return Future.error(const _Aborted());
    }
    final completer = Completer<R>();
    final remove = _listen(() {
      if (!completer.isCompleted) completer.completeError(const _Aborted());
    });
    future.then(
      (value) {
        if (!completer.isCompleted) completer.complete(value);
      },
      onError: (Object error, StackTrace stack) {
        if (!completer.isCompleted) completer.completeError(error, stack);
      },
    );
    return completer.future.whenComplete(remove);
  }

  /// [source], closed early on abort so a quiet feed's read doesn't block.
  Stream<E> guard<E>(Stream<E> source) {
    late StreamController<E> controller;
    StreamSubscription<E>? subscription;
    void Function()? remove;
    Future<void> cancelSource() async {
      remove?.call();
      try {
        await subscription?.cancel();
      } catch (_) {
        // the consumer is gone; a late failure has nowhere to go
      }
    }

    controller = StreamController<E>(
      sync: true,
      onListen: () {
        if (aborted) {
          controller.close();
          return;
        }
        subscription = source.listen(
          controller.add,
          onError: controller.addError,
          onDone: () {
            remove?.call();
            controller.close();
          },
        );
        remove = _listen(() {
          cancelSource();
          controller.close();
        });
      },
      onPause: () => subscription?.pause(),
      onResume: () => subscription?.resume(),
      onCancel: cancelSource,
    );
    return controller.stream;
  }

  /// Returns early on abort.
  Future<void> sleep(Duration delay) {
    if (aborted) return Future.value();
    final completer = Completer<void>();
    final timer = Timer(delay, completer.complete);
    final remove = _listen(() {
      timer.cancel();
      if (!completer.isCompleted) completer.complete();
    });
    return completer.future.whenComplete(remove);
  }
}

class _Aborted implements Exception {
  const _Aborted();
}

enum _Mode { finite, poll, follow }

class _Plan {
  final _Mode mode;
  final QueryOrder order;
  final _Token? token;
  StreamBound? start;
  BigInt? end;
  final StreamCompletionReason completion;

  _Plan(
    this.mode,
    this.order,
    this.token,
    this.start,
    this.end,
    this.completion,
  );
}

_Plan _validateOptions(
  LedgerStreamOptions options,
  LedgerStreamAdapter adapter,
) {
  SuiStreamError invalidOptions(String message) =>
      SuiStreamError(SuiStreamErrorCode.invalidOptions, message);
  if (options.startCheckpoint != null && options.startResumeToken != null) {
    throw invalidOptions('Give startCheckpoint or startResumeToken, not both');
  }
  final token = options.startResumeToken == null
      ? null
      : _decodeToken(options.startResumeToken!);
  if (token != null &&
      (token.transport != adapter.transport ||
          token.family != adapter.family)) {
    throw _incompatibleToken();
  }
  final order = options.order ?? token?.order ?? QueryOrder.ascending;
  if (token != null && token.order != order) {
    throw const SuiStreamError(
      SuiStreamErrorCode.incompatibleToken,
      'A resume token cannot change traversal order',
    );
  }
  final ascending = order == QueryOrder.ascending;
  final hasEnd = options.endCheckpoint != null;
  final hasStart = token != null || options.startCheckpoint != null;
  final follow = options.follow ?? (ascending && !hasEnd);
  if (follow && (!ascending || hasEnd)) {
    throw invalidOptions(
      'Following requires ascending order without an end bound',
    );
  }
  if (!follow && ascending && !hasStart) {
    throw invalidOptions('Ascending finite streams require a start');
  }
  if (options.pollInterval <= Duration.zero) {
    throw invalidOptions('pollInterval must be positive');
  }
  final retry = options.retry;
  if (retry.initialDelay.isNegative ||
      retry.maxDelay.isNegative ||
      retry.maxAttempts < 0) {
    throw invalidOptions('retry options must not be negative');
  }

  BigInt? checkpoint(int? value, String name) {
    if (value == null) return null;
    if (value < 0 || value > 9007199254740991) {
      throw invalidOptions(
        'Invalid $name "$value": expected a non-negative integer',
      );
    }
    return BigInt.from(value);
  }

  final start = checkpoint(options.startCheckpoint, 'start');
  final end = checkpoint(options.endCheckpoint, 'end');
  if (start != null && end != null && (ascending ? start > end : start < end)) {
    throw invalidOptions('Stream start and end bounds are reversed');
  }

  return _Plan(
    !follow
        ? _Mode.finite
        : options.delivery == StreamDelivery.poll
        ? _Mode.poll
        : _Mode.follow,
    order,
    token,
    token != null
        ? PositionBound(token.position)
        : start != null
        ? CheckpointBound(start)
        : null,
    end,
    end != null
        ? StreamCompletionReason.checkpointBound
        : ascending
        ? StreamCompletionReason.indexedTip
        : StreamCompletionReason.genesis,
  );
}

SuiStreamError _incompatibleToken() => const SuiStreamError(
  SuiStreamErrorCode.incompatibleToken,
  'Resume token belongs to a different transport, chain, stream family or '
  'filter',
);

StreamPageRequest _passRequest(
  StreamBound? start,
  BigInt? end,
  QueryOrder order,
  StreamFamily family,
) {
  final ascending = order == QueryOrder.ascending;
  final request = StreamPageRequest(order);
  switch (start) {
    case CheckpointBound(:final checkpoint):
      if (ascending) {
        request.start = checkpoint;
      } else {
        request.end = checkpoint + BigInt.one;
      }
    case PositionBound(:final position):
      final checkpoint = position.checkpoint;
      // a delivered checkpoint and a plain boundary resume by checkpoint;
      // anything inside a checkpoint resumes by its cursor
      final whole =
          family == StreamFamily.checkpoints &&
          position.kind == PositionKind.item;
      final inside = !whole && position.insideCheckpoint;
      if (position.cursor != null && (checkpoint == null || inside)) {
        if (ascending) {
          request.after = position.cursor;
        } else {
          request.before = position.cursor;
        }
      }
      if (checkpoint != null) {
        if (ascending) {
          request.start = whole ? checkpoint + BigInt.one : checkpoint;
        } else {
          request.end = inside ? checkpoint + BigInt.one : checkpoint;
        }
      }
    case null:
  }
  if (end != null) {
    if (ascending) {
      request.end = end;
    } else {
      request.start = end + BigInt.one;
    }
  }
  return request;
}

/// Committed state shared by every attempt. Every event goes through
/// [_isStale] then [_commit], which keeps delivery exactly-once across
/// reconnects and overlapping replays.
class _Session<I, T> {
  _Session(
    this.plan,
    this.adapter,
    this.options,
    this.abort,
    this.status,
    ({String chain, Object? filter}) identity,
  ) : _chain = identity.chain,
      _filter = streamFilterHash(identity.filter),
      _ascending = plan.order == QueryOrder.ascending {
    final start = plan.start;
    if (start is PositionBound) committed = start.position;
    if (start != null && _ascending) {
      nextUncovered = switch (start) {
        CheckpointBound(:final checkpoint) => checkpoint,
        PositionBound(:final position) => _nextUncoveredAt(
          position,
          adapter.family,
        ),
      };
    }
  }

  final _Plan plan;
  final LedgerStreamAdapter<I, T> adapter;
  final LedgerStreamOptions options;
  final StreamAbort abort;
  final _Status status;
  final String _chain;
  final Uint8List _filter;
  final bool _ascending;

  StreamPosition? committed;
  BigInt? nextUncovered;
  StreamPosition? _attemptStart;
  bool _retentionLimit = false;

  StreamBound? get start =>
      committed != null ? PositionBound(committed!) : plan.start;

  void beginAttempt() => _attemptStart = committed;
  bool advancedThisAttempt() => !identical(committed, _attemptStart);

  Stream<StreamFrame<T>> replay(BigInt? end) async* {
    while (true) {
      final complete = _PassResult();
      await for (final frame in _pass(end, complete)) {
        yield frame;
      }
      if (complete.complete) return;
      await abort.sleep(options.pollInterval);
      if (abort.aborted) return;
    }
  }

  Stream<StreamFrame<T>> baseline(StreamPosition position) =>
      _commit(StreamLiveEvent<I>(position));

  /// A feed's end is a disconnect.
  Stream<StreamFrame<T>> deliver(Stream<StreamLiveEvent<I>> feed) async* {
    _attemptStart = committed;
    await for (final event in feed) {
      status.connected();
      if (!_isStale(event)) {
        await for (final frame in _commit(event)) {
          yield frame;
        }
      }
    }
    if (!abort.aborted) throw const _Disconnected();
  }

  Stream<StreamFrame<T>> complete() async* {
    if (!options.completionFrames) return;
    yield StreamComplete(
      _retentionLimit ? StreamCompletionReason.retentionLimit : plan.completion,
      committed == null ? null : _token(committed!),
    );
  }

  Stream<StreamFrame<T>> _pass(BigInt? end, _PassResult result) async* {
    final ascending = _ascending;
    final request = _passRequest(start, end, plan.order, adapter.family);
    final passStart = start;
    var placed =
        passStart is! PositionBound || passStart.position.checkpoint != null;
    while (true) {
      var empty = true;
      StreamPageEnd<I>? pageEnd;
      await for (final event in abort.guard(
        adapter.fetchPage(request.copy()),
      )) {
        status.connected();
        switch (event) {
          case StreamPageItem<I>(:final position, :final item):
            placed = position.checkpoint != null;
            if (item != null) empty = false;
            final live = StreamLiveEvent<I>(position, item);
            if (!_isStale(live)) {
              await for (final frame in _commit(live)) {
                yield frame;
              }
            }
          case StreamPageEnd<I>():
            pageEnd = event;
        }
      }
      if (abort.aborted) return;
      if (pageEnd == null) throw _protocol('Page ended without its end');
      if (pageEnd.notIndexed) return;

      if (pageEnd.more) {
        final cursor = pageEnd.cursor;
        if (cursor == null) {
          throw _protocol('Page has more items but no cursor');
        }
        final sent = ascending ? request.after : request.before;
        if (_sameBytes(sent, cursor)) {
          throw _protocol('Pagination did not advance');
        }
        // an empty page or a reported scan point moves the resume point
        final position =
            pageEnd.position ??
            (empty ? StreamPosition.progress(cursor) : null);
        if (position != null) {
          placed = position.checkpoint != null;
          final live = StreamLiveEvent<I>(position);
          if (!_isStale(live)) {
            await for (final frame in _commit(live)) {
              yield frame;
            }
          }
        }
        if (ascending) {
          request.after = cursor;
        } else {
          request.before = cursor;
        }
        continue;
      }

      if (!ascending) {
        if (end != null) {
          final live = StreamLiveEvent<I>(
            StreamPosition.boundary(end + BigInt.one),
          );
          if (!_isStale(live)) {
            await for (final frame in _commit(live)) {
              yield frame;
            }
          }
        }
        if (end == null &&
            (pageEnd.retainedFrom ?? BigInt.zero) > BigInt.zero) {
          _retentionLimit = true;
        }
        result.complete = true;
        return;
      }

      final covered = pageEnd.covered;
      var boundary = covered == null ? request.end : covered + BigInt.one;
      if (boundary != null) {
        if (request.end != null && boundary > request.end!) {
          boundary = request.end!;
        }
        if (request.start != null && boundary < request.start!) {
          boundary = request.start!;
        }
        if (placed) {
          final live = StreamLiveEvent<I>(StreamPosition.boundary(boundary));
          if (!_isStale(live)) {
            await for (final frame in _commit(live)) {
              yield frame;
            }
          }
        }
      }
      result.complete =
          end == null || covered == null || covered >= end - BigInt.one;
      return;
    }
  }

  bool _isStale(StreamLiveEvent<I> event) {
    final position = event.position;
    final last = committed;
    if (position.checkpoint == null &&
        last != null &&
        last.checkpoint == null &&
        _sameBytes(position.cursor, last.cursor)) {
      return true;
    }
    final next = _ascending ? nextUncovered : null;
    final BigInt? at = event.item == null
        ? _nextUncoveredAt(position, adapter.family)
        : position.checkpoint;
    return (next != null && at != null && at < next) ||
        _isBehindOrAt(position, last);
  }

  bool _isBehindOrAt(StreamPosition a, StreamPosition? b) {
    if (b == null) return false;
    final comparison = comparePositions(a, b);
    if (comparison == null) return false;
    return (_ascending ? comparison : -comparison) <= 0;
  }

  Stream<StreamFrame<T>> _commit(StreamLiveEvent<I> event) async* {
    if (abort.aborted) return;
    final position = event.position;
    final at = _ascending ? _nextUncoveredAt(position, adapter.family) : null;
    if (at != null && (nextUncovered == null || at > nextUncovered!)) {
      nextUncovered = at;
    }
    committed = position;
    final item = event.item;
    if (item != null) {
      yield StreamItem(adapter.mapItem(item), _token(position));
    } else if (options.progressFrames) {
      yield StreamProgress(_token(position));
    }
  }

  String _token(StreamPosition position) => _encodeToken(
    _Token(
      adapter.transport,
      adapter.family,
      _chain,
      _filter,
      plan.order,
      position,
    ),
  );
}

class _PassResult {
  bool complete = false;
}

SuiStreamError _protocol(String message) =>
    SuiStreamError(SuiStreamErrorCode.protocol, message);

class _Status {
  _Status(this._onStatus);

  final void Function(StreamStatus)? _onStatus;
  bool _connected = false;
  bool callbackFailed = false;

  void connecting(int attempt) {
    _connected = false;
    _emit(StreamConnecting(attempt));
  }

  void connected() {
    if (_connected) return;
    _connected = true;
    _emit(const StreamConnected());
  }

  void retrying(
    int attempt,
    Duration delay,
    RetryReason reason,
    Object error,
  ) => _emit(StreamRetrying(attempt, delay, reason, error));

  void _emit(StreamStatus status) {
    try {
      _onStatus?.call(status);
    } catch (_) {
      callbackFailed = true;
      rethrow;
    }
  }
}

/// A resumable ledger stream over [createAdapter]. Nothing runs before the
/// first listener; cancelling closes open calls.
Stream<StreamFrame<T>> ledgerStream<I, T>(
  LedgerStreamOptions options,
  LedgerStreamAdapter<I, T> Function() createAdapter,
) {
  final abort = StreamAbort();
  late StreamController<StreamFrame<T>> controller;
  StreamSubscription<StreamFrame<T>>? subscription;
  controller = StreamController<StreamFrame<T>>(
    onListen: () {
      subscription = _run(options, createAdapter, abort).listen(
        controller.add,
        onError: controller.addError,
        onDone: controller.close,
      );
    },
    onPause: () => subscription?.pause(),
    onResume: () => subscription?.resume(),
    onCancel: () {
      abort.abort();
      // not awaited: a pending step ends on the abort, and its late failure
      // has nowhere to go
      subscription?.cancel().ignore();
    },
  );
  return controller.stream;
}

/// Ends quietly once aborted, whatever the pending step does.
Stream<StreamFrame<T>> _run<I, T>(
  LedgerStreamOptions options,
  LedgerStreamAdapter<I, T> Function() createAdapter,
  StreamAbort abort,
) async* {
  try {
    await for (final frame in _runStream(options, createAdapter, abort)) {
      yield frame;
    }
  } catch (error, stack) {
    if (abort.aborted || error is _Aborted) return;
    Error.throwWithStackTrace(error, stack);
  }
}

Stream<StreamFrame<T>> _runStream<I, T>(
  LedgerStreamOptions options,
  LedgerStreamAdapter<I, T> Function() createAdapter,
  StreamAbort abort,
) async* {
  final adapter = createAdapter();
  final status = _Status(options.onStatus);
  final retry = options.retry;
  final plan = _validateOptions(options, adapter);
  final random = Random();
  var attempt = 0;

  // Waits, then reports the next attempt, or rethrows when [error] ends it.
  Future<void> backOff(Object error, StackTrace stack, bool advanced) async {
    final reason =
        abort.aborted || status.callbackFailed || error is SuiStreamError
        ? null
        : error is _Disconnected
        ? RetryReason.unavailable
        : adapter.retryReason(error);
    if (reason == null) Error.throwWithStackTrace(error, stack);
    attempt = advanced ? 1 : attempt + 1;
    if (attempt > retry.maxAttempts) {
      if (error is _Disconnected) {
        throw SuiStreamError(
          SuiStreamErrorCode.disconnected,
          'Live feed kept disconnecting without progress',
          cause: error,
        );
      }
      Error.throwWithStackTrace(error, stack);
    }
    // doubles: the integer form overflows from attempt 47
    final exponential =
        retry.initialDelay.inMicroseconds * pow(2.0, min(attempt - 1, 52));
    final capped = min(retry.maxDelay.inMicroseconds.toDouble(), exponential);
    final delay = Duration(
      microseconds: (capped * (1 - random.nextDouble() / 5)).round(),
    );
    status.retrying(attempt, delay, reason, error);
    await abort.sleep(delay);
    if (abort.aborted) throw const _Aborted();
    status.connecting(attempt);
  }

  Future<R> withRetries<R>(Future<R> Function() request) async {
    while (true) {
      try {
        return await abort.race(request());
      } catch (error, stack) {
        if (error is _Aborted) rethrow;
        await backOff(error, stack, false);
      }
    }
  }

  status.connecting(0);
  final identity = await withRetries(adapter.initialize);
  if (identity.chain.isEmpty) {
    throw _protocol('Stream chain identity is missing');
  }
  final token = plan.token;
  if (token != null &&
      (token.chain != identity.chain ||
          !_sameBytes(token.filter, streamFilterHash(identity.filter)))) {
    throw _incompatibleToken();
  }
  final ascending = plan.order == QueryOrder.ascending;
  final anchorsAtLiveTip = plan.mode == _Mode.follow && adapter.liveFromTip;
  final needsStart = plan.start == null && !anchorsAtLiveTip;
  final needsEnd = plan.mode == _Mode.finite && ascending && plan.end == null;
  if (needsStart || needsEnd) {
    final BigInt tip =
        identity.indexedTip ?? await withRetries<BigInt>(adapter.indexedTip);
    if (needsStart) {
      plan.start = CheckpointBound(ascending ? tip + BigInt.one : tip);
    }
    if (needsEnd) plan.end = tip + BigInt.one;
  }

  final session = _Session<I, T>(plan, adapter, options, abort, status, (
    chain: identity.chain,
    filter: identity.filter,
  ));
  // startup retries don't spend the stream's budget
  attempt = 0;
  if (plan.mode == _Mode.finite && plan.start != null) {
    final range = _passRequest(
      plan.start,
      plan.end,
      plan.order,
      adapter.family,
    );
    if (range.start != null &&
        range.end != null &&
        range.start! >= range.end!) {
      await for (final frame in session.complete()) {
        yield frame;
      }
      return;
    }
  }

  while (!abort.aborted) {
    session.beginAttempt();
    try {
      switch (plan.mode) {
        case _Mode.finite:
          await for (final frame in session.replay(plan.end)) {
            yield frame;
          }
          if (!abort.aborted) {
            await for (final frame in session.complete()) {
              yield frame;
            }
          }
          return;
        case _Mode.poll:
          while (!abort.aborted) {
            await for (final frame in session.replay(null)) {
              yield frame;
            }
            await abort.sleep(options.pollInterval);
          }
          return;
        case _Mode.follow:
          await for (final frame in _followLive(session, adapter)) {
            yield frame;
          }
          return;
      }
    } catch (error, stack) {
      await backOff(error, stack, session.advancedThisAttempt());
    }
  }
}

/// Rerun on every reconnect. A resume adapter subscribes after the resume
/// point. A from-tip adapter pages history first, then replays the gap up to
/// the feed's first frame.
Stream<StreamFrame<T>> _followLive<I, T>(
  _Session<I, T> session,
  LedgerStreamAdapter<I, T> adapter,
) async* {
  final start = session.start;
  final fromTip = adapter.liveFromTip;
  if (start != null && (fromTip || !adapter.canResume(start))) {
    await for (final frame in session.replay(null)) {
      yield frame;
    }
  }
  // a token exists before the first match
  if (session.committed == null && start is CheckpointBound) {
    await for (final frame in session.baseline(
      StreamPosition.boundary(start.checkpoint),
    )) {
      yield frame;
    }
  }
  if (session.abort.aborted) return;

  session._attemptStart = session.committed;
  final feed = StreamIterator(
    session.abort.guard(
      adapter.subscribe(session.start, session.status.connected),
    ),
  );
  try {
    final pending = <StreamLiveEvent<I>>[];
    if (fromTip && start != null) {
      if (!await feed.moveNext()) {
        if (session.abort.aborted) return;
        throw const _Disconnected();
      }
      session.status.connected();
      final first = feed.current;
      pending.add(first);
      final checkpoint = first.position.checkpoint;
      if (checkpoint == null) {
        throw _protocol('Live frame is missing its checkpoint');
      }
      // replaying through a frame inside a checkpoint overlaps the feed, and
      // the session drops what it repeats
      final inside =
          adapter.family != StreamFamily.checkpoints &&
          first.position.insideCheckpoint;
      final end = inside ? checkpoint + BigInt.one : checkpoint;
      final next = session.nextUncovered;
      if (next == null || next < end) {
        await for (final frame in session.replay(end)) {
          yield frame;
        }
      }
    }

    Stream<StreamLiveEvent<I>> events() async* {
      await for (final frame in Stream.fromIterable(pending)) {
        yield frame;
      }
      while (await feed.moveNext()) {
        yield feed.current;
      }
    }

    await for (final frame in session.deliver(events())) {
      yield frame;
    }
  } finally {
    await feed.cancel();
  }
}
