import 'dart:convert';
import 'dart:typed_data';

import 'package:bcs_dart/bcs.dart' show Bcs;
import 'package:fixnum/fixnum.dart';
import 'package:grpc/grpc.dart' show GrpcError, StatusCode;
import 'package:protobuf/protobuf.dart';
import 'package:sui_dart/cryptography/intent.dart' show IntentScope;
import 'package:sui_dart/grpc/generated/google/rpc/status.pb.dart'
    as rpc_status;
import 'package:protobuf/well_known_types/google/protobuf/field_mask.pb.dart';

import 'package:sui_dart/core/ledger_stream.dart';
import 'package:sui_dart/grpc/generated/google/rpc/error_details.pb.dart'
    as rpc_details;
import 'package:sui_dart/grpc/generated/sui/rpc/v2/bcs.pb.dart' as grpc_bcs;
import 'package:sui_dart/grpc/generated/sui/rpc/v2/checkpoint.pb.dart'
    show Checkpoint;
import 'package:sui_dart/grpc/generated/sui/rpc/v2/effects.pb.dart'
    as pb_effects;
import 'package:sui_dart/grpc/generated/sui/rpc/v2/execution_status.pb.dart'
    as pb_exec;
import 'package:sui_dart/grpc/generated/sui/rpc/v2/event.pb.dart' as grpc_event;
import 'package:sui_dart/grpc/generated/sui/rpc/v2/executed_transaction.pb.dart';
import 'package:sui_dart/grpc/generated/sui/rpc/v2/subscription_service.pbgrpc.dart'
    show
        SubscribeCheckpointsRequest,
        SubscribeCheckpointsResponse,
        SubscribeEventsRequest,
        SubscribeTransactionsRequest;
import 'package:sui_dart/grpc/generated/sui/rpc/v2/filter.pb.dart' as pb_filter;
import 'package:sui_dart/grpc/generated/sui/rpc/v2/ledger_service.pbgrpc.dart';
import 'package:sui_dart/grpc/generated/sui/rpc/v2/query_options.pb.dart'
    as pb_query;
import 'package:sui_dart/grpc/generated/sui/rpc/v2/move_package.pb.dart'
    hide TypeParameter;
import 'package:sui_dart/grpc/generated/sui/rpc/v2/move_package_service.pbgrpc.dart';
import 'package:sui_dart/grpc/generated/sui/rpc/v2/name_service.pbgrpc.dart';
import 'package:sui_dart/grpc/generated/sui/rpc/v2/object.pb.dart'
    as grpc_object;
import 'package:sui_dart/grpc/generated/sui/rpc/v2/owner.pb.dart' as pb_owner;
import 'package:sui_dart/grpc/generated/sui/rpc/v2/signature.pb.dart';
import 'package:sui_dart/grpc/generated/sui/rpc/v2/signature_verification_service.pbgrpc.dart';
import 'package:sui_dart/grpc/generated/sui/rpc/v2/state_service.pbgrpc.dart'
    hide Balance, CoinMetadata;
import 'package:sui_dart/grpc/generated/sui/rpc/v2/transaction_execution_service.pbgrpc.dart'
    hide CommandResult, CommandOutput;
import 'package:sui_dart/sui.dart' as sui_dart;
import 'package:sui_dart/builder/transaction.dart'
    show TransactionPlugin, chunk, simulationResolvePlugin;
import 'package:sui_dart/types/common.dart' hide ObjectOwner;
import 'package:sui_dart/utils/error.dart' show RetryReason;

import 'package:protobuf/well_known_types/google/protobuf/struct.pb.dart'
    as pb_struct;

import 'package:sui_dart/core/sui_core_client.dart';

import 'sui_grpc_client.dart';

// ignore: constant_identifier_names
const _MAX_OBJECTS_PER_BATCH = 50;

// System transactions report this sender.
final _zeroAddress = normalizeSuiAddress('0x0');

const _grpcStatusNames = <int, String>{
  StatusCode.cancelled: 'CANCELLED',
  StatusCode.unknown: 'UNKNOWN',
  StatusCode.invalidArgument: 'INVALID_ARGUMENT',
  StatusCode.deadlineExceeded: 'DEADLINE_EXCEEDED',
  StatusCode.notFound: 'NOT_FOUND',
  StatusCode.alreadyExists: 'ALREADY_EXISTS',
  StatusCode.permissionDenied: 'PERMISSION_DENIED',
  StatusCode.resourceExhausted: 'RESOURCE_EXHAUSTED',
  StatusCode.failedPrecondition: 'FAILED_PRECONDITION',
  StatusCode.aborted: 'ABORTED',
  StatusCode.outOfRange: 'OUT_OF_RANGE',
  StatusCode.unimplemented: 'UNIMPLEMENTED',
  StatusCode.internal: 'INTERNAL',
  StatusCode.unavailable: 'UNAVAILABLE',
  StatusCode.dataLoss: 'DATA_LOSS',
  StatusCode.unauthenticated: 'UNAUTHENTICATED',
};

/// Collects a server-streamed ledger query into a [Page].
///
/// One item over the page is requested as lookahead: the node reports its item
/// limit as reached without scanning past it, so a page filled exactly to the
/// limit would otherwise look the same as one with more behind it.
class _LedgerPage<T> {
  _LedgerPage(this.limit);

  final int limit;
  final List<T> _items = [];
  String? _frontier;
  String? _startCursor;
  String? _endCursor;
  pb_query.QueryEndReason? _endReason;
  bool _sawLookahead = false;

  void watermark(pb_query.Watermark watermark) {
    if (watermark.hasCursor()) _frontier = base64Encode(watermark.cursor);
  }

  void add(T Function() parse) {
    if (_items.length >= limit) {
      _sawLookahead = true;
      return;
    }
    _startCursor ??= _frontier;
    _endCursor = _frontier;
    _items.add(parse());
  }

  void end(pb_query.QueryEnd end) => _endReason = end.reason;

  Page<T> build() {
    // A clamped item limit means a full page may still have more behind it.
    final hasNextPage =
        _sawLookahead ||
        _endReason == pb_query.QueryEndReason.QUERY_END_REASON_ITEM_LIMIT ||
        _endReason == pb_query.QueryEndReason.QUERY_END_REASON_SCAN_LIMIT;

    return Page(
      data: _items,
      hasNextPage: hasNextPage,
      // An early-stopped scan resumes at the frontier, not at the last item.
      nextCursor: _sawLookahead
          ? _endCursor
          : hasNextPage
          ? (_frontier ?? _endCursor)
          : _endCursor,
      startCursor: _startCursor,
    );
  }
}

/// Converts a Google protobuf Value to a Dart dynamic value.
dynamic _protoValueToDart(pb_struct.Value value) {
  switch (value.whichKind()) {
    case pb_struct.Value_Kind.nullValue:
      return null;
    case pb_struct.Value_Kind.numberValue:
      // proto numbers are doubles; whole ones read back as int
      final number = value.numberValue;
      return number.isFinite &&
              number == number.truncateToDouble() &&
              number.abs() <= 9007199254740991
          ? number.toInt()
          : number;
    case pb_struct.Value_Kind.stringValue:
      return value.stringValue;
    case pb_struct.Value_Kind.boolValue:
      return value.boolValue;
    case pb_struct.Value_Kind.structValue:
      return _protoStructToDart(value.structValue);
    case pb_struct.Value_Kind.listValue:
      return value.listValue.values.map(_protoValueToDart).toList();
    case pb_struct.Value_Kind.notSet:
      return null;
  }
}

/// Converts a Google protobuf Struct to a Dart Map.
Map<String, dynamic> _protoStructToDart(pb_struct.Struct struct) {
  return struct.fields.map((k, v) => MapEntry(k, _protoValueToDart(v)));
}

/// Converts a Google protobuf Value to a `Map<String, dynamic>`.
/// For object JSON, the top-level value is always a struct.
Map<String, dynamic>? _protoValueToMap(pb_struct.Value value) {
  final result = _protoValueToDart(value);
  if (result is Map<String, dynamic>) return result;
  if (result is Map) return Map<String, dynamic>.from(result);
  return null;
}

class GrpcCoreClient implements SuiCoreClient {
  final SuiGrpcClient _client;

  GrpcCoreClient(this._client);

  @override
  List<String> get restrictedMoveCalls => _client.restrictedMoveCalls;

  @override
  TransactionPlugin resolveTransactionPlugin() => simulationResolvePlugin(
    this,
    simulate:
        (request, {required doGasSelection, required checksEnabled}) async {
          final result = await _simulate(
            request,
            doGasSelection: doGasSelection,
            checksEnabled: checksEnabled,
            include: const TransactionIncludeOptions(effects: true, bcs: true),
          );
          return (bcs: result.bcs, epoch: result.epoch, status: result.status);
        },
  );

  @override
  Future<List<ObjectResult>> getObjects(
    List<String> ids, {
    ObjectIncludeOptions? include,
  }) async {
    final readMask = _objectReadMask(include);
    final chunks = chunk(ids, _MAX_OBJECTS_PER_BATCH);

    final results = <GetObjectResult>[];
    for (final c in chunks) {
      final response = await _client.ledgerService.batchGetObjects(
        BatchGetObjectsRequest(
          requests: c.map((id) => GetObjectRequest(objectId: id)),
          readMask: readMask,
        ),
      );
      results.addAll(response.objects);
    }

    return [
      for (var i = 0; i < results.length; i++)
        switch (results[i].whichResult()) {
          GetObjectResult_Result.error => _objectError(
            results[i].error,
            i < ids.length ? ids[i] : null,
          ),
          GetObjectResult_Result.object => ObjectSuccess(
            _parseObject(results[i].object, include),
          ),
          _ => ObjectError(
            'Unexpected result type',
            code: 'unknown',
            reason: ObjectErrorReason.unknown,
            objectId: i < ids.length ? ids[i] : null,
          ),
        },
    ];
  }

  static ObjectError _objectError(rpc_status.Status status, String? objectId) {
    final notFound = status.code == StatusCode.notFound;
    return ObjectError(
      status.message,
      // Missing objects keep the `notExists` code so existing handlers work.
      code: notFound
          ? 'notExists'
          : (_grpcStatusNames[status.code] ?? 'unknown'),
      reason: notFound ? ObjectErrorReason.notFound : ObjectErrorReason.unknown,
      objectId: objectId,
      cause: status,
    );
  }

  @override
  Future<Page<ObjectData>> getOwnedObjects(
    String owner, {
    String? type,
    String? cursor,
    int? limit,
    ObjectIncludeOptions? include,
  }) async {
    final readMask = _objectReadMask(include);

    final response = await _client.stateService.listOwnedObjects(
      ListOwnedObjectsRequest(
        owner: owner,
        objectType: type,
        pageSize: limit,
        pageToken: cursor != null ? base64Decode(cursor) : null,
        readMask: readMask,
      ),
    );

    final hasNext =
        response.hasNextPageToken() && response.nextPageToken.isNotEmpty;
    return Page(
      data: response.objects.map((obj) => _parseObject(obj, include)).toList(),
      hasNextPage: hasNext,
      nextCursor: hasNext ? base64Encode(response.nextPageToken) : null,
    );
  }

  @override
  Future<Page<CoinData>> getCoins(
    String owner, {
    String coinType = '0x2::sui::SUI',
    String? cursor,
    int? limit,
  }) async {
    final normalizedCoinType = normalizeStructTagString(coinType);
    final objectType = '0x2::coin::Coin<$normalizedCoinType>';

    final response = await _client.stateService.listOwnedObjects(
      ListOwnedObjectsRequest(
        owner: owner,
        objectType: objectType,
        pageSize: limit,
        pageToken: cursor != null ? base64Decode(cursor) : null,
        readMask: FieldMask(
          paths: [
            'object_id',
            'version',
            'digest',
            'object_type',
            'owner',
            'balance',
          ],
        ),
      ),
    );

    final hasNext =
        response.hasNextPageToken() && response.nextPageToken.isNotEmpty;
    return Page(
      data: response.objects.map((obj) {
        return CoinData(
          objectId: obj.objectId,
          version: obj.version.toStringUnsigned(),
          digest: obj.digest,
          owner: obj.hasOwner() ? _mapOwner(obj.owner) : const UnknownOwner(),
          type: obj.hasObjectType() ? obj.objectType : objectType,
          balance: obj.balance.toStringUnsigned(),
        );
      }).toList(),
      hasNextPage: hasNext,
      nextCursor: hasNext ? base64Encode(response.nextPageToken) : null,
    );
  }

  @override
  Future<Balance> getBalance(
    String owner, {
    String coinType = '0x2::sui::SUI',
  }) async {
    final normalizedCoinType = normalizeStructTagString(coinType);

    final response = await _client.stateService.getBalance(
      GetBalanceRequest(owner: owner, coinType: normalizedCoinType),
    );

    final balance = response.balance;
    return Balance(
      coinType: balance.coinType,
      balance: balance.balance.toStringUnsigned(),
      coinBalance: balance.coinBalance.toStringUnsigned(),
      addressBalance: balance.addressBalance.toStringUnsigned(),
    );
  }

  @override
  Future<CoinMetadata?> getCoinMetadata(String coinType) async {
    final normalizedCoinType = normalizeStructTagString(coinType);

    final GetCoinInfoResponse response;
    try {
      response = await _client.stateService.getCoinInfo(
        GetCoinInfoRequest(coinType: normalizedCoinType),
      );
    } on GrpcError catch (error) {
      if (error.code == StatusCode.notFound) return null;
      rethrow;
    }

    if (!response.hasMetadata()) return null;

    final metadata = response.metadata;
    return CoinMetadata(
      id: metadata.id,
      decimals: metadata.decimals,
      name: metadata.name,
      symbol: metadata.symbol,
      description: metadata.description,
      iconUrl: metadata.iconUrl.isNotEmpty ? metadata.iconUrl : null,
    );
  }

  @override
  Future<List<Balance>> getAllBalances(String owner) async {
    final allBalances = [];
    List<int>? pageToken;

    while (true) {
      final response = await _client.stateService.listBalances(
        ListBalancesRequest(owner: owner, pageToken: pageToken),
      );

      allBalances.addAll(response.balances);

      if (!response.hasNextPageToken() || response.nextPageToken.isEmpty) {
        break;
      }
      pageToken = response.nextPageToken;
    }

    return allBalances.map((balance) {
      return Balance(
        coinType: balance.coinType,
        balance: balance.balance.toStringUnsigned(),
        coinBalance: balance.coinBalance.toStringUnsigned(),
        addressBalance: balance.addressBalance.toStringUnsigned(),
      );
    }).toList();
  }

  @override
  Future<TransactionResponse> getTransaction(
    String digest, {
    TransactionIncludeOptions? include,
  }) async {
    final readMask = _transactionReadMask(include);

    try {
      final response = await _client.ledgerService.getTransaction(
        GetTransactionRequest(digest: digest, readMask: readMask),
      );

      if (!response.hasTransaction()) {
        throw TransactionError(TransactionErrorReason.notFound, digest);
      }

      return _parseTransaction(response.transaction, include);
    } on GrpcError catch (error) {
      if (error.code == StatusCode.notFound) {
        throw TransactionError(
          TransactionErrorReason.notFound,
          digest,
          cause: error,
        );
      }
      rethrow;
    }
  }

  @override
  Future<TransactionResponse> executeTransaction(
    Uint8List transactionBytes,
    List<String> signatures, {
    TransactionIncludeOptions? include,
  }) async {
    final readMask = _transactionReadMask(include);

    final response = await _client.transactionExecutionService
        .executeTransaction(
          ExecuteTransactionRequest(
            transaction: .new(bcs: .new(value: transactionBytes)),
            signatures: signatures.map((sig) {
              return UserSignature(bcs: grpc_bcs.Bcs(value: base64Decode(sig)));
            }),
            readMask: readMask,
          ),
        );

    return _parseTransaction(response.transaction, include);
  }

  @override
  Future<TransactionResponse> simulateTransaction(
    sui_dart.Transaction transactionBlock, {
    TransactionIncludeOptions? include,
    bool? doGasSelection,
    bool? checksEnabled,
  }) async {
    // gRPC conversion is synchronous, so intents must resolve before it.
    await transactionBlock.prepareForSerialization(
      sui_dart.SerializeTransactionOptions(client: this),
    );
    return _simulate(
      transactionBlock,
      include: include,
      doGasSelection: doGasSelection,
      checksEnabled: checksEnabled,
    );
  }

  /// Skips the restricted-call check: build resolution has its own options.
  Future<TransactionResponse> _simulate(
    sui_dart.Transaction transactionBlock, {
    TransactionIncludeOptions? include,
    bool? doGasSelection,
    bool? checksEnabled,
  }) async {
    final readMask = _simulateReadMask(include);

    // An empty payment means address-balance gas, so the node must select gas.
    final payment = transactionBlock.getData().gasData.payment;
    final gasSelection = doGasSelection ?? (payment != null && payment.isEmpty);

    final response = await _client.transactionExecutionService
        .simulateTransaction(
          SimulateTransactionRequest(
            transaction: transactionBlock.toGrpcSimulationTransaction(),
            readMask: readMask,
            doGasSelection: gasSelection,
            checks: checksEnabled == false
                ? SimulateTransactionRequest_TransactionChecks.DISABLED
                : SimulateTransactionRequest_TransactionChecks.ENABLED,
          ),
        );

    final gasObject = response.transaction.effects.gasObject;
    var result = _parseTransaction(response.transaction, include).copyWith(
      gasPaymentMocked:
          gasObject.hasObjectId() &&
          sui_dart.normalizeSuiAddress(gasObject.objectId) ==
              sui_dart.MOCKED_GAS_OBJECT_ID,
    );

    if (include?.commandResults == true) {
      result = result.copyWith(
        commandResults: response.commandOutputs.map((cmdResult) {
          return CommandResult(
            returnValues: cmdResult.returnValues.map((output) {
              return CommandOutput(
                bcs: output.hasValue()
                    ? Uint8List.fromList(output.value.value)
                    : null,
              );
            }).toList(),
            mutatedReferences: cmdResult.mutatedByRef.map((output) {
              return CommandOutput(
                bcs: output.hasValue()
                    ? Uint8List.fromList(output.value.value)
                    : null,
              );
            }).toList(),
          );
        }).toList(),
      );
    }

    return result;
  }

  static final _eventReadMask = FieldMask(
    paths: [
      'package_id',
      'module',
      'sender',
      'event_type',
      'contents',
      'json',
      'checkpoint',
      'transaction_digest',
      'event_index',
    ],
  );

  Event _parseEvent(grpc_event.Event event) => Event(
    packageId: event.packageId,
    module: event.module,
    sender: event.sender,
    eventType: event.eventType,
    bcs: event.hasContents()
        ? Uint8List.fromList(event.contents.value)
        : Uint8List(0),
    json: event.hasJson() ? _protoValueToMap(event.json) : null,
    checkpoint: event.hasCheckpoint()
        ? event.checkpoint.toStringUnsigned()
        : null,
    transactionDigest: event.hasTransactionDigest()
        ? event.transactionDigest
        : null,
    eventIndex: event.hasEventIndex() ? event.eventIndex : null,
  );

  Event _parseLedgerEvent(grpc_event.Event event) {
    if (event.packageId.isEmpty ||
        event.module.isEmpty ||
        event.sender.isEmpty ||
        event.eventType.isEmpty ||
        !event.hasTransactionDigest() ||
        !event.hasEventIndex() ||
        !event.hasCheckpoint()) {
      throw StateError('listEvents response is missing expected event fields');
    }
    return _parseEvent(event);
  }

  /// Starts at the latest checkpoint; cancel to close the call. Server errors
  /// arrive on the stream.
  Stream<TransactionResponse> subscribeTransactions({
    TransactionFilter? filter,
    TransactionIncludeOptions? include,
  }) {
    final resolved = filter == null ? null : resolveTransactionFilter(filter);
    return _client.subscriptionService
        .subscribeTransactions(
          SubscribeTransactionsRequest(
            readMask: _transactionReadMask(include),
            filter: resolved == null ? null : _transactionFilter(resolved),
          ),
        )
        .where((frame) => frame.hasTransaction())
        .map((frame) => _parseTransaction(frame.transaction, include));
  }

  /// [filter] keeps checkpoints holding a matching transaction; [transactions]
  /// also returns their transactions with those fields.
  Stream<CheckpointResponse> subscribeCheckpoints({
    TransactionFilter? filter,
    TransactionIncludeOptions? transactions,
  }) {
    final resolved = filter == null ? null : resolveTransactionFilter(filter);
    return _client.subscriptionService
        .subscribeCheckpoints(
          SubscribeCheckpointsRequest(
            readMask: _checkpointReadMask(transactions),
            filter: resolved == null ? null : _transactionFilter(resolved),
          ),
        )
        // a filtered stream also sends progress frames: a cursor, no checkpoint
        .where((frame) => frame.hasCheckpoint())
        .map((frame) => _parseCheckpoint(frame.checkpoint, transactions));
  }

  FieldMask _checkpointReadMask(TransactionIncludeOptions? transactions) =>
      FieldMask(
        paths: [
          'sequence_number',
          'digest',
          'summary.epoch',
          'summary.timestamp',
          'summary.previous_digest',
          'summary.total_network_transactions',
          if (transactions != null)
            for (final path in _transactionReadMask(transactions).paths)
              'transactions.$path',
        ],
      );

  CheckpointResponse _parseCheckpoint(
    Checkpoint cp,
    TransactionIncludeOptions? transactions,
  ) {
    final summary = cp.summary;
    return CheckpointResponse(
      sequenceNumber: cp.sequenceNumber.toStringUnsigned(),
      digest: cp.hasDigest() ? cp.digest : null,
      epoch: summary.hasEpoch() ? summary.epoch.toStringUnsigned() : null,
      timestampMs: summary.hasTimestamp()
          ? (summary.timestamp.seconds * Int64(1000) +
                    Int64(summary.timestamp.nanos ~/ 1000000))
                .toString()
          : null,
      previousDigest: summary.hasPreviousDigest()
          ? summary.previousDigest
          : null,
      totalNetworkTransactions: summary.hasTotalNetworkTransactions()
          ? summary.totalNetworkTransactions.toStringUnsigned()
          : null,
      transactions: transactions == null
          ? null
          : [
              for (final tx in cp.transactions)
                _parseTransaction(tx, transactions),
            ],
    );
  }

  /// Same lifetime as [subscribeTransactions].
  Stream<Event> subscribeEvents({EventFilter? filter}) {
    final resolved = filter == null ? null : resolveEventFilter(filter);
    return _client.subscriptionService
        .subscribeEvents(
          SubscribeEventsRequest(
            readMask: _eventReadMask,
            filter: resolved == null ? null : _eventFilter(resolved),
          ),
        )
        .where((frame) => frame.hasEvent())
        .map((frame) => _parseEvent(frame.event));
  }

  @override
  Future<Page<TransactionResponse>> listTransactions({
    TransactionFilter? filter,
    String? after,
    String? before,
    QueryOrder? order,
    int? limit,
    int? startCheckpoint,
    int? endCheckpoint,
    TransactionIncludeOptions? include,
  }) async {
    final pagination = resolvePagination(
      after: after,
      before: before,
      order: order,
      limit: limit,
    );
    final resolved = filter == null ? null : resolveTransactionFilter(filter);
    validateCheckpointRange(startCheckpoint, endCheckpoint);

    final stream = _client.ledgerService.listTransactions(
      ListTransactionsRequest(
        readMask: _transactionReadMask(include),
        startCheckpoint: _checkpoint(startCheckpoint),
        endCheckpoint: _checkpoint(endCheckpoint),
        filter: resolved == null ? null : _transactionFilter(resolved),
        options: _queryOptions(pagination),
      ),
    );

    final page = _LedgerPage<TransactionResponse>(pagination.limit);
    await for (final frame in stream) {
      if (frame.hasWatermark()) page.watermark(frame.watermark);
      if (frame.hasTransaction()) {
        page.add(() => _parseTransaction(frame.transaction, include));
      }
      if (frame.hasEnd()) page.end(frame.end);
    }

    return page.build();
  }

  @override
  Future<Page<Event>> listEvents({
    EventFilter? filter,
    String? after,
    String? before,
    QueryOrder? order,
    int? limit,
    int? startCheckpoint,
    int? endCheckpoint,
  }) async {
    final pagination = resolvePagination(
      after: after,
      before: before,
      order: order,
      limit: limit,
    );
    final resolved = filter == null ? null : resolveEventFilter(filter);
    validateCheckpointRange(startCheckpoint, endCheckpoint);

    final stream = _client.ledgerService.listEvents(
      ListEventsRequest(
        readMask: _eventReadMask,
        startCheckpoint: _checkpoint(startCheckpoint),
        endCheckpoint: _checkpoint(endCheckpoint),
        filter: resolved == null ? null : _eventFilter(resolved),
        options: _queryOptions(pagination),
      ),
    );

    final page = _LedgerPage<Event>(pagination.limit);
    await for (final frame in stream) {
      if (frame.hasWatermark()) page.watermark(frame.watermark);
      if (frame.hasEvent()) page.add(() => _parseLedgerEvent(frame.event));
      if (frame.hasEnd()) page.end(frame.end);
    }

    return page.build();
  }

  @override
  Future<Page<CheckpointResponse>> listCheckpoints({
    String? after,
    String? before,
    QueryOrder? order,
    int? limit,
    int? startCheckpoint,
    int? endCheckpoint,
  }) async {
    final pagination = resolvePagination(
      after: after,
      before: before,
      order: order,
      limit: limit,
    );
    validateCheckpointRange(startCheckpoint, endCheckpoint);

    final stream = _client.ledgerService.listCheckpoints(
      ListCheckpointsRequest(
        readMask: FieldMask(
          paths: [
            'sequence_number',
            'digest',
            'summary.epoch',
            'summary.timestamp',
          ],
        ),
        startCheckpoint: _checkpoint(startCheckpoint),
        endCheckpoint: _checkpoint(endCheckpoint),
        options: _queryOptions(pagination),
      ),
    );

    final page = _LedgerPage<CheckpointResponse>(pagination.limit);
    await for (final frame in stream) {
      if (frame.hasWatermark()) page.watermark(frame.watermark);
      if (frame.hasCheckpoint()) {
        page.add(() {
          final cp = frame.checkpoint;
          if (!cp.hasSequenceNumber() ||
              !cp.hasDigest() ||
              !cp.summary.hasEpoch() ||
              !cp.summary.hasTimestamp()) {
            throw StateError(
              'listCheckpoints response is missing expected checkpoint fields',
            );
          }
          final timestamp = cp.summary.timestamp;
          return CheckpointResponse(
            sequenceNumber: cp.sequenceNumber.toStringUnsigned(),
            digest: cp.digest,
            epoch: cp.summary.epoch.toStringUnsigned(),
            timestampMs:
                (timestamp.seconds * Int64(1000) +
                        Int64(timestamp.nanos ~/ 1000000))
                    .toString(),
          );
        });
      }
      if (frame.hasEnd()) page.end(frame.end);
    }

    return page.build();
  }

  static Int64? _checkpoint(int? checkpoint) =>
      checkpoint == null ? null : Int64(checkpoint);

  static pb_query.QueryOptions _queryOptions(ResolvedPagination pagination) {
    return pb_query.QueryOptions(
      // One item over the page as lookahead; see [_LedgerPage].
      limit: pagination.limit + 1,
      // an empty cursor is no cursor
      after: pagination.after?.isNotEmpty == true
          ? base64Decode(pagination.after!)
          : null,
      before: pagination.before?.isNotEmpty == true
          ? base64Decode(pagination.before!)
          : null,
      ordering: pagination.descending
          ? pb_query.Ordering.ORDERING_DESCENDING
          : pb_query.Ordering.ORDERING_ASCENDING,
    );
  }

  /// One term: every predicate ANDed. Null when the filter matches all.
  static pb_filter.TransactionFilter? _transactionFilter(
    ResolvedTransactionFilter filter,
  ) {
    final literals = [
      if (filter.sender case final address?)
        pb_filter.TransactionLiteral(
          sender: pb_filter.SenderFilter(address: address),
        ),
      if (filter.affectedAddress case final address?)
        pb_filter.TransactionLiteral(
          affectedAddress: pb_filter.AffectedAddressFilter(address: address),
        ),
      if (filter.affectedObject case final objectId?)
        pb_filter.TransactionLiteral(
          affectedObject: pb_filter.AffectedObjectFilter(objectId: objectId),
        ),
      if (filter.function case final function?)
        pb_filter.TransactionLiteral(
          moveCall: pb_filter.MoveCallFilter(function: function),
        ),
    ];
    return literals.isEmpty
        ? null
        : pb_filter.TransactionFilter(
            terms: [pb_filter.TransactionTerm(literals: literals)],
          );
  }

  static pb_filter.EventFilter? _eventFilter(ResolvedEventFilter filter) {
    final literals = [
      if (filter.sender case final address?)
        pb_filter.EventLiteral(
          sender: pb_filter.SenderFilter(address: address),
        ),
      if (filter.emitModule case final module?)
        pb_filter.EventLiteral(
          emitModule: pb_filter.EmitModuleFilter(module: module),
        ),
      if (filter.wireEventType case final eventType?)
        pb_filter.EventLiteral(
          eventType: pb_filter.EventTypeFilter(eventType: eventType),
        ),
    ];
    return literals.isEmpty
        ? null
        : pb_filter.EventFilter(
            terms: [pb_filter.EventTerm(literals: literals)],
          );
  }

  @override
  Stream<StreamFrame<CheckpointResponse>> streamCheckpoints({
    LedgerStreamOptions options = const LedgerStreamOptions(),
    TransactionIncludeOptions? transactions,
  }) => ledgerStream(
    options,
    () => _GrpcStreamAdapter<Checkpoint, CheckpointResponse>(
      this,
      StreamFamily.checkpoints,
      filter: null,
      readMask: _checkpointReadMask(transactions),
      item: (frame) => frame.hasCheckpoint() ? frame.checkpoint : null,
      position: (frame, item) {
        if (item != null) return StreamPosition.item(_big(item.sequenceNumber));
        if (!frame.hasCursor()) {
          throw const SuiStreamError(
            SuiStreamErrorCode.protocol,
            'Checkpoint subscription frame is missing its cursor',
          );
        }
        return StreamPosition.boundary(_big(frame.cursor) + BigInt.one);
      },
      list: (request) => _client.ledgerService.listCheckpoints(
        ListCheckpointsRequest(
          readMask: request.readMask,
          startCheckpoint: request.start,
          endCheckpoint: request.end,
          options: request.options,
        ),
      ),
      openFeed: (readMask) => _client.subscriptionService.subscribeCheckpoints(
        SubscribeCheckpointsRequest(readMask: readMask),
      ),
      map: (cp) => _parseCheckpoint(cp, transactions),
    ),
  );

  @override
  Stream<StreamFrame<TransactionResponse>> streamTransactions({
    LedgerStreamOptions options = const LedgerStreamOptions(),
    TransactionFilter? filter,
    TransactionIncludeOptions? include,
  }) => ledgerStream(options, () {
    final resolved = _streamFilter(
      () => filter == null ? null : resolveTransactionFilter(filter),
    );
    final native = resolved == null ? null : _transactionFilter(resolved);
    return _GrpcStreamAdapter<ExecutedTransaction, TransactionResponse>(
      this,
      StreamFamily.transactions,
      filter: resolved?.toJson(),
      readMask: FieldMask(
        paths: [..._transactionReadMask(include).paths, 'transaction_index'],
      ),
      item: (frame) => frame.hasTransaction() ? frame.transaction : null,
      position: (frame, tx) => _framePosition(
        frame,
        tx == null
            ? null
            : (
                checkpoint: tx.hasCheckpoint() ? tx.checkpoint : null,
                transactionIndex: tx.hasTransactionIndex()
                    ? tx.transactionIndex
                    : null,
                eventIndex: null,
              ),
      ),
      list: (request) => _client.ledgerService.listTransactions(
        ListTransactionsRequest(
          readMask: request.readMask,
          startCheckpoint: request.start,
          endCheckpoint: request.end,
          filter: native,
          options: request.options,
        ),
      ),
      openFeed: (readMask) => _client.subscriptionService.subscribeTransactions(
        SubscribeTransactionsRequest(readMask: readMask, filter: native),
      ),
      map: (tx) {
        if (!tx.hasDigest() || !tx.effects.hasStatus()) {
          throw const SuiStreamError(
            SuiStreamErrorCode.protocol,
            'Transaction stream response is incomplete',
          );
        }
        return _parseTransaction(tx, include);
      },
    );
  });

  @override
  Stream<StreamFrame<Event>> streamEvents({
    LedgerStreamOptions options = const LedgerStreamOptions(),
    EventFilter? filter,
  }) => ledgerStream(options, () {
    final resolved = _streamFilter(
      () => filter == null ? null : resolveEventFilter(filter),
    );
    final native = resolved == null ? null : _eventFilter(resolved);
    return _GrpcStreamAdapter<grpc_event.Event, Event>(
      this,
      StreamFamily.events,
      filter: resolved?.toJson(),
      readMask: FieldMask(
        paths: [..._eventReadMask.paths, 'transaction_index'],
      ),
      item: (frame) => frame.hasEvent() ? frame.event : null,
      position: (frame, event) => _framePosition(
        frame,
        event == null
            ? null
            : (
                checkpoint: event.hasCheckpoint() ? event.checkpoint : null,
                transactionIndex: event.hasTransactionIndex()
                    ? event.transactionIndex
                    : null,
                eventIndex: event.hasEventIndex()
                    ? event.eventIndex
                    : throw const SuiStreamError(
                        SuiStreamErrorCode.protocol,
                        'Ledger item is missing its event index',
                      ),
              ),
      ),
      list: (request) => _client.ledgerService.listEvents(
        ListEventsRequest(
          readMask: request.readMask,
          startCheckpoint: request.start,
          endCheckpoint: request.end,
          filter: native,
          options: request.options,
        ),
      ),
      openFeed: (readMask) => _client.subscriptionService.subscribeEvents(
        SubscribeEventsRequest(readMask: readMask, filter: native),
      ),
      map: _parseLedgerEvent,
    );
  });

  @override
  Future<String> getReferenceGasPrice() async {
    final response = await _client.ledgerService.getEpoch(
      GetEpochRequest(readMask: FieldMask(paths: ['reference_gas_price'])),
    );

    return response.epoch.referenceGasPrice.toStringUnsigned();
  }

  @override
  Future<SystemState> getCurrentSystemState() async {
    final response = await _client.ledgerService.getEpoch(
      GetEpochRequest(
        readMask: FieldMask(
          paths: [
            'epoch',
            'reference_gas_price',
            'start',
            'system_state.version',
            'system_state.epoch',
            'system_state.protocol_version',
            'system_state.reference_gas_price',
            'system_state.epoch_start_timestamp_ms',
            'system_state.safe_mode',
            'system_state.safe_mode_storage_rewards',
            'system_state.safe_mode_computation_rewards',
            'system_state.safe_mode_storage_rebates',
            'system_state.safe_mode_non_refundable_storage_fee',
            'system_state.parameters',
            'system_state.storage_fund',
            'system_state.stake_subsidy',
          ],
        ),
      ),
    );

    final epoch = response.epoch;
    return SystemState(
      epoch: epoch.epoch.toStringUnsigned(),
      referenceGasPrice: epoch.referenceGasPrice.toStringUnsigned(),
      systemState: epoch.hasSystemState()
          ? epoch.systemState.toProto3Json() as Map<String, dynamic>
          : null,
      epochStartTimestampMs: epoch.hasStart()
          ? (epoch.start.seconds * Int64(1000) +
                    Int64(epoch.start.nanos ~/ 1000000))
                .toString()
          : null,
    );
  }

  @override
  Future<ProtocolConfig> getProtocolConfig() async {
    final response = await _client.ledgerService.getEpoch(
      GetEpochRequest(readMask: FieldMask(paths: ['protocol_config'])),
    );

    if (!response.hasEpoch() || !response.epoch.hasProtocolConfig()) {
      throw StateError('Protocol config not found in response');
    }
    final config = response.epoch.protocolConfig;
    return ProtocolConfig(
      protocolVersion: config.protocolVersion.toStringUnsigned(),
      featureFlags: Map.of(config.featureFlags),
      attributes: Map.of(config.attributes),
    );
  }

  @override
  Future<Page<DynamicFieldEntry>> getDynamicFields(
    String parentId, {
    String? cursor,
    int? limit,
    bool includeValue = false,
  }) async {
    final response = await _client.stateService.listDynamicFields(
      ListDynamicFieldsRequest(
        parent: parentId,
        pageSize: limit,
        pageToken: cursor != null ? base64Decode(cursor) : null,
        readMask: FieldMask(
          paths: [
            'kind',
            'field_id',
            'name',
            'value_type',
            'child_id',
            // a dynamic object field's `value` is only the child's ID
            if (includeValue) ...['value', 'child_object.contents'],
          ],
        ),
      ),
    );

    final hasNext =
        response.hasNextPageToken() && response.nextPageToken.isNotEmpty;
    return Page(
      data: response.dynamicFields.map((field) {
        final isObject = field.kind == DynamicField_DynamicFieldKind.OBJECT;
        final kind = isObject ? 'DynamicObject' : 'DynamicField';
        final nameType = field.name.name;
        DynamicFieldValue? value;
        if (includeValue) {
          final bytes = isObject
              ? (field.childObject.hasContents()
                    ? field.childObject.contents.value
                    : null)
              : (field.hasValue() ? field.value.value : null);
          if (bytes == null) {
            throw StateError(
              'Missing value for dynamic field ${field.fieldId}',
            );
          }
          value = DynamicFieldValue(
            type: field.valueType,
            bcs: Uint8List.fromList(bytes),
          );
        }
        return DynamicFieldEntry(
          kind: kind,
          fieldId: field.fieldId,
          type: dynamicFieldType(kind, nameType, field.valueType),
          name: DynamicFieldName(
            type: nameType,
            bcs: Uint8List.fromList(field.name.value),
          ),
          valueType: field.valueType,
          value: value,
          childId: isObject ? field.childId : null,
        );
      }).toList(),
      hasNextPage: hasNext,
      nextCursor: hasNext ? base64Encode(response.nextPageToken) : null,
    );
  }

  @override
  Future<VerifySignatureResult> verifySignature(
    String signature, {
    required String address,
    Object? personalMessage,
    Uint8List? transaction,
    bool checkAddressAliases = true,
  }) async {
    final resolved = resolveVerifySignature(
      address: address,
      personalMessage: personalMessage,
      transaction: transaction,
    );
    final signatureBytes = decodeSignature(signature);
    if (signatureBytes == null) {
      return const VerifySignatureResult(
        isValid: false,
        reason: 'Cannot parse signature',
      );
    }

    final VerifySignatureResponse response;
    try {
      response = await _client.signatureVerificationService.verifySignature(
        VerifySignatureRequest(
          message: grpc_bcs.Bcs(
            name: resolved.personal ? 'PersonalMessage' : 'TransactionData',
            // a personal message goes as a BCS `vector<u8>`
            value: resolved.personal
                ? Bcs.vector(Bcs.u8()).serialize(resolved.message).toBytes()
                : resolved.message,
          ),
          signature: UserSignature(bcs: grpc_bcs.Bcs(value: signatureBytes)),
          address: resolved.address,
          checkAddressAliases: checkAddressAliases,
        ),
      );
    } on GrpcError catch (error) {
      // the SDK builds every other field: the node can't parse the signature
      if (error.code == StatusCode.invalidArgument) {
        return VerifySignatureResult(isValid: false, reason: error.message);
      }
      rethrow;
    }

    if (!response.hasIsValid()) {
      throw StateError('The node returned no signature verification verdict');
    }
    // nodes without alias support ignore the flag and check the address only
    if (checkAddressAliases && !response.addressAliasesChecked) {
      throw StateError(
        'The node does not support checking address aliases; pass '
        '`checkAddressAliases: false` to verify the exact address only.',
      );
    }
    return response.isValid
        ? const VerifySignatureResult(isValid: true)
        : VerifySignatureResult(
            isValid: false,
            reason: response.hasReason()
                ? response.reason
                : 'Signature is not valid',
          );
  }

  @override
  @Deprecated('Use verifySignature')
  Future<VerifySignatureResult> verifyZkLoginSignature(
    Uint8List bytes,
    String signature, {
    required String address,
    IntentScope intentScope = IntentScope.transactionData,
  }) => intentScope == IntentScope.personalMessage
      ? verifySignature(signature, address: address, personalMessage: bytes)
      : verifySignature(signature, address: address, transaction: bytes);

  @override
  Future<String?> defaultNameServiceName(String address) async {
    try {
      final response = await _client.nameService.reverseLookupName(
        ReverseLookupNameRequest(address: address),
      );
      if (response.hasRecord() && response.record.hasName()) {
        return response.record.name;
      }
      return null;
    } on GrpcError catch (error) {
      if (_isNameServiceMiss(error)) return null;
      rethrow;
    }
  }

  @override
  Future<String?> resolveNameServiceAddress(String name) async {
    try {
      final response = await _client.nameService.lookupName(
        LookupNameRequest(name: name),
      );
      if (response.hasRecord() && response.record.hasTargetAddress()) {
        return response.record.targetAddress;
      }
      return null;
    } on GrpcError catch (error) {
      if (_isNameServiceMiss(error)) return null;
      rethrow;
    }
  }

  // expired names are RESOURCE_EXHAUSTED, like throttling, so match the text
  static bool _isNameServiceMiss(GrpcError error) =>
      error.code == StatusCode.notFound ||
      (error.code == StatusCode.resourceExhausted &&
          error.message == 'name has expired');

  @override
  Future<MoveFunction> getMoveFunction(
    String packageId,
    String moduleName,
    String functionName,
  ) async {
    final response = await _client.movePackageService.getFunction(
      GetFunctionRequest(
        packageId: packageId,
        moduleName: moduleName,
        name: functionName,
      ),
    );

    final func = response.function;
    return MoveFunction(
      name: func.name,
      visibility: _mapVisibility(func.visibility),
      isEntry: func.isEntry,
      typeParameters: func.typeParameters.map((tp) {
        return TypeParameter(
          abilities: tp.constraints.map(_mapAbility).toList(),
        );
      }).toList(),
      parameters: func.parameters.map(_parseNormalizedMoveType).toList(),
      returnTypes: func.returns.map(_parseNormalizedMoveType).toList(),
    );
  }

  @override
  Future<String> getChainIdentifier() async {
    final response = await _client.ledgerService.getServiceInfo(
      GetServiceInfoRequest(),
    );
    if (response.chainId.isEmpty) {
      throw StateError('Chain identifier not found in service info');
    }
    return response.chainId;
  }

  // ---------------------------------------------------------------------------
  // Private helpers
  // ---------------------------------------------------------------------------

  FieldMask _objectReadMask(ObjectIncludeOptions? include) {
    final paths = <String>[
      'object_id',
      'version',
      'digest',
      'object_type',
      'owner',
    ];

    if (include?.previousTransaction == true) paths.add('previous_transaction');
    if (include?.content == true) paths.add('contents');
    if (include?.json == true) paths.add('json');
    if (include?.objectBcs == true) paths.add('bcs');
    if (include?.display == true) paths.add('display');

    return FieldMask(paths: paths);
  }

  // The header backs an `Unknown` kind when the BCS can't be decoded.
  static const _transactionDataPaths = [
    'transaction.bcs',
    'transaction.kind',
    'transaction.gas_payment',
    'transaction.expiration',
  ];

  FieldMask _transactionReadMask(TransactionIncludeOptions? include) {
    // status is always requested: without it a failed transaction reads as
    // successful. The full effects message still needs include.effects.
    final paths = <String>[
      'digest',
      'signatures',
      'checkpoint',
      'timestamp',
      'effects.status',
      'effects.epoch',
      'transaction.sender',
    ];

    if (include?.transaction == true) paths.addAll(_transactionDataPaths);
    if (include?.effects == true) paths.add('effects');
    if (include?.events == true) paths.add('events');
    if (include?.balanceChanges == true) paths.add('balance_changes');
    if (include?.bcs == true) paths.add('transaction.bcs');
    if (include?.objectTypes == true) {
      paths.addAll([
        'effects.changed_objects.object_id',
        'effects.changed_objects.object_type',
      ]);
    }

    return FieldMask(paths: paths);
  }

  FieldMask _simulateReadMask(TransactionIncludeOptions? include) {
    // Without status a failed simulation reads as successful.
    final paths = <String>[
      'transaction.digest',
      'transaction.signatures',
      'transaction.effects.status',
      'transaction.effects.epoch',
      'transaction.transaction.sender',
    ];

    if (include?.transaction == true) {
      paths.addAll(_transactionDataPaths.map((path) => 'transaction.$path'));
    }
    if (include?.effects == true) {
      paths.add('transaction.effects');
    } else {
      paths.add('transaction.effects.gas_object.object_id');
    }
    if (include?.events == true) {
      paths.add('transaction.events');
      paths.add('transaction.events.events.json');
    }
    if (include?.balanceChanges == true) {
      paths.add('transaction.balance_changes');
    }
    if (include?.bcs == true) paths.add('transaction.transaction.bcs');
    if (include?.objectTypes == true) {
      paths.addAll([
        'transaction.effects.changed_objects.object_id',
        'transaction.effects.changed_objects.object_type',
      ]);
    }
    if (include?.commandResults == true) paths.add('command_outputs');

    return FieldMask(paths: paths);
  }

  ObjectData _parseObject(
    grpc_object.Object obj,
    ObjectIncludeOptions? include,
  ) {
    return ObjectData(
      objectId: obj.objectId,
      version: obj.version.toStringUnsigned(),
      digest: obj.digest,
      owner: obj.hasOwner() ? _mapOwner(obj.owner) : const UnknownOwner(),
      type: obj.objectType,
      previousTransaction: include?.previousTransaction == true
          ? obj.previousTransaction
          : null,
      content: (include?.content == true && obj.hasContents())
          ? Uint8List.fromList(obj.contents.value)
          : null,
      objectBcs: (include?.objectBcs == true && obj.hasBcs())
          ? Uint8List.fromList(obj.bcs.value)
          : null,
      json: (include?.json == true && obj.hasJson())
          ? _protoValueToMap(obj.json)
          : null,
      display: (include?.display == true && obj.hasDisplay())
          ? _protoValueToMap(obj.display.output)
          : null,
    );
  }

  TransactionResponse _parseTransaction(
    ExecutedTransaction tx,
    TransactionIncludeOptions? include,
  ) {
    // no status must not read as success
    final status = ExecutionStatus.of(
      tx.effects.status.success,
      tx.effects.status.hasError()
          ? _parseExecutionError(tx.effects.status.error)
          : null,
    );

    // Extract epoch from effects
    final epoch = (tx.hasEffects() && tx.effects.hasEpoch())
        ? tx.effects.epoch.toStringUnsigned()
        : null;

    // Extract signatures
    final signatures = tx.signatures
        .map((sig) => base64Encode(sig.bcs.value))
        .toList();

    return TransactionResponse(
      digest: tx.digest,
      sender: tx.transaction.hasSender()
          ? sui_dart.normalizeSuiAddress(tx.transaction.sender)
          : _zeroAddress,
      signatures: signatures,
      epoch: epoch,
      status: status,
      transaction: include?.transaction == true && tx.hasTransaction()
          ? sui_dart.ledgerTransactionDataFromGrpc(tx.transaction)
          : null,
      effects: (include?.effects == true && tx.hasEffects())
          ? _parseTransactionEffects(tx.effects)
          : null,
      events: include?.events == true
          ? tx.events.events.map((event) {
              return Event(
                packageId: event.packageId,
                module: event.module,
                sender: event.sender,
                eventType: event.eventType,
                bcs: event.hasContents()
                    ? Uint8List.fromList(event.contents.value)
                    : Uint8List(0),
                json: event.hasJson() ? _protoValueToMap(event.json) : null,
              );
            }).toList()
          : null,
      objectTypes: include?.objectTypes == true
          ? {
              for (final obj in tx.effects.changedObjects)
                if (obj.hasObjectType()) obj.objectId: obj.objectType,
            }
          : null,
      balanceChanges: include?.balanceChanges == true
          ? tx.balanceChanges.map((change) {
              return BalanceChange(
                address: change.address,
                coinType: change.coinType,
                amount: change.amount,
              );
            }).toList()
          : null,
      bcs:
          (include?.bcs == true &&
              tx.hasTransaction() &&
              tx.transaction.hasBcs())
          ? Uint8List.fromList(tx.transaction.bcs.value)
          : null,
      checkpoint: tx.hasCheckpoint() ? tx.checkpoint.toStringUnsigned() : null,
      timestampMs: tx.hasTimestamp()
          ? (tx.timestamp.seconds * Int64(1000) +
                    Int64(tx.timestamp.nanos ~/ 1000000))
                .toString()
          : null,
    );
  }

  /// Effects in the gRPC proto3 JSON form, as GraphQL `effectsJson` returns.
  static TransactionEffects parseEffectsJson(Map<String, dynamic> json) {
    final effects = _parseTransactionEffects(
      pb_effects.TransactionEffects()
        ..mergeFromProto3Json(json, ignoreUnknownFields: true),
    );
    // A lenient parse drops an enum value it does not know; binary decoding
    // over gRPC would read it as unknown.
    String? lenient(
      dynamic raw,
      String key,
      List<ProtobufEnum> known,
      String? v,
    ) =>
        raw is Map &&
            raw[key] is String &&
            !known.any((value) => value.name == raw[key])
        ? 'Unknown'
        : v;
    ChangedObject fix(ChangedObject o, dynamic raw) => ChangedObject(
      objectId: o.objectId,
      idOperation: lenient(
        raw,
        'idOperation',
        pb_effects.ChangedObject_IdOperation.values,
        o.idOperation,
      ),
      inputState: lenient(
        raw,
        'inputState',
        pb_effects.ChangedObject_InputObjectState.values,
        o.inputState,
      ),
      outputState: lenient(
        raw,
        'outputState',
        pb_effects.ChangedObject_OutputObjectState.values,
        o.outputState,
      ),
      inputVersion: o.inputVersion,
      inputDigest: o.inputDigest,
      inputOwner: o.inputOwner,
      outputVersion: o.outputVersion,
      outputDigest: o.outputDigest,
      outputOwner: o.outputOwner,
      objectType: o.objectType,
    );
    final rawChanged = json['changedObjects'] as List? ?? const [];
    final rawUnchanged = json['unchangedConsensusObjects'] as List? ?? const [];
    final rawGas = json['gasObject'];
    final gas = effects.gasObject;
    return TransactionEffects(
      bcs: effects.bcs,
      version: effects.version,
      transactionDigest: effects.transactionDigest,
      lamportVersion: effects.lamportVersion,
      status: effects.status,
      gasUsed: effects.gasUsed,
      gasObject: gas == null
          ? null
          : GasObject(
              objectId: gas.objectId,
              inputState: lenient(
                rawGas,
                'inputState',
                pb_effects.ChangedObject_InputObjectState.values,
                gas.inputState,
              ),
              outputState: lenient(
                rawGas,
                'outputState',
                pb_effects.ChangedObject_OutputObjectState.values,
                gas.outputState,
              ),
            ),
      dependencies: effects.dependencies,
      changedObjects: [
        for (final (i, o)
            in (effects.changedObjects ?? const <ChangedObject>[]).indexed)
          fix(o, i < rawChanged.length ? rawChanged[i] : null),
      ],
      unchangedConsensusObjects: [
        for (final (i, o)
            in (effects.unchangedConsensusObjects ??
                    const <UnchangedConsensusObject>[])
                .indexed)
          UnchangedConsensusObject(
            kind: lenient(
              i < rawUnchanged.length ? rawUnchanged[i] : null,
              'kind',
              pb_effects
                  .UnchangedConsensusObject_UnchangedConsensusObjectKind
                  .values,
              o.kind,
            ),
            objectId: o.objectId,
            version: o.version,
            digest: o.digest,
            objectType: o.objectType,
          ),
      ],
      eventsDigest: effects.eventsDigest,
      auxiliaryDataDigest: effects.auxiliaryDataDigest,
    );
  }

  static TransactionEffects _parseTransactionEffects(
    pb_effects.TransactionEffects effects,
  ) {
    return TransactionEffects(
      version: effects.hasVersion() ? effects.version : 2,
      transactionDigest: effects.hasTransactionDigest()
          ? effects.transactionDigest
          : null,
      lamportVersion: effects.hasLamportVersion()
          ? effects.lamportVersion.toStringUnsigned()
          : null,
      status: effects.hasStatus()
          ? ExecutionStatus.of(
              effects.status.success,
              effects.status.hasError()
                  ? _parseExecutionError(effects.status.error)
                  : null,
            )
          : null,
      gasUsed: effects.hasGasUsed()
          ? GasUsed(
              computationCost: effects.gasUsed.computationCost
                  .toStringUnsigned(),
              storageCost: effects.gasUsed.storageCost.toStringUnsigned(),
              storageRebate: effects.gasUsed.storageRebate.toStringUnsigned(),
              nonRefundableStorageFee: effects.gasUsed.nonRefundableStorageFee
                  .toStringUnsigned(),
            )
          : null,
      gasObject: effects.hasGasObject()
          ? GasObject(
              objectId: effects.gasObject.objectId,
              inputState: effects.gasObject.hasInputState()
                  ? _mapInputObjectState(effects.gasObject.inputState)
                  : null,
              outputState: effects.gasObject.hasOutputState()
                  ? _mapOutputObjectState(effects.gasObject.outputState)
                  : null,
            )
          : null,
      dependencies: effects.dependencies.toList(),
      changedObjects: effects.changedObjects.map((obj) {
        return ChangedObject(
          objectId: obj.objectId,
          idOperation: obj.hasIdOperation()
              ? _mapIdOperation(obj.idOperation)
              : null,
          inputState: obj.hasInputState()
              ? _mapInputObjectState(obj.inputState)
              : null,
          outputState: obj.hasOutputState()
              ? _mapOutputObjectState(obj.outputState)
              : null,
          inputVersion: obj.hasInputVersion()
              ? obj.inputVersion.toStringUnsigned()
              : null,
          inputDigest: obj.hasInputDigest() ? obj.inputDigest : null,
          inputOwner: obj.hasInputOwner() ? _mapOwner(obj.inputOwner) : null,
          outputVersion: obj.hasOutputVersion()
              ? obj.outputVersion.toStringUnsigned()
              : null,
          outputDigest: obj.hasOutputDigest() ? obj.outputDigest : null,
          outputOwner: obj.hasOutputOwner() ? _mapOwner(obj.outputOwner) : null,
          objectType: obj.objectType.isNotEmpty ? obj.objectType : null,
        );
      }).toList(),
      unchangedConsensusObjects: effects.unchangedConsensusObjects.map((obj) {
        return UnchangedConsensusObject(
          kind: obj.hasKind()
              ? _mapUnchangedConsensusObjectKind(obj.kind)
              : null,
          objectId: obj.objectId,
          version: obj.hasVersion() ? obj.version.toStringUnsigned() : null,
          digest: obj.digest.isNotEmpty ? obj.digest : null,
          objectType: obj.objectType.isNotEmpty ? obj.objectType : null,
        );
      }).toList(),
      eventsDigest: effects.hasEventsDigest() ? effects.eventsDigest : null,
      auxiliaryDataDigest: effects.hasAuxiliaryDataDigest()
          ? effects.auxiliaryDataDigest
          : null,
      bcs: effects.hasBcs() ? Uint8List.fromList(effects.bcs.value) : null,
    );
  }

  static ExecutionError _parseExecutionError(pb_exec.ExecutionError error) {
    ExecutionErrorDetail? detail;

    switch (error.whichErrorDetails()) {
      case pb_exec.ExecutionError_ErrorDetails.abort:
        detail = AbortDetail(_parseMoveAbort(error.abort));
        break;
      case pb_exec.ExecutionError_ErrorDetails.sizeError:
        detail = SizeErrorDetail(
          size: error.sizeError.size.toStringUnsigned(),
          maxSize: error.sizeError.maxSize.toStringUnsigned(),
        );
        break;
      case pb_exec.ExecutionError_ErrorDetails.commandArgumentError:
        detail = CommandArgumentErrorDetail(
          argument: error.commandArgumentError.argument,
          kind: _mapErrorName(error.commandArgumentError.kind),
        );
        break;
      case pb_exec.ExecutionError_ErrorDetails.typeArgumentError:
        detail = TypeArgumentErrorDetail(
          typeArgument: error.typeArgumentError.typeArgument,
          kind: _mapErrorName(error.typeArgumentError.kind),
        );
        break;
      case pb_exec.ExecutionError_ErrorDetails.packageUpgradeError:
        detail = PackageUpgradeErrorDetail(
          kind: _mapErrorName(error.packageUpgradeError.kind),
          packageId: error.packageUpgradeError.packageId,
          digest: error.packageUpgradeError.hasDigest()
              ? error.packageUpgradeError.digest
              : null,
        );
        break;
      case pb_exec.ExecutionError_ErrorDetails.indexError:
        detail = IndexErrorDetail(
          index: error.indexError.index,
          subresult: error.indexError.subresult,
        );
        break;
      case pb_exec.ExecutionError_ErrorDetails.objectId:
        detail = ObjectIdErrorDetail(error.objectId);
        break;
      case pb_exec.ExecutionError_ErrorDetails.coinDenyListError:
        detail = CoinDenyListErrorDetail(
          address: error.coinDenyListError.address,
          coinType: error.coinDenyListError.coinType,
        );
        break;
      case pb_exec.ExecutionError_ErrorDetails.congestedObjects:
        detail = CongestedObjectsDetail(
          error.congestedObjects.objects.toList(),
        );
        break;
      case pb_exec.ExecutionError_ErrorDetails.notSet:
        break;
    }

    final command = error.hasCommand() ? error.command.toInt() : null;
    final clever = detail is AbortDetail ? detail.abort.cleverError : null;
    return ExecutionError(
      message: detail is AbortDetail
          ? formatMoveAbortMessage(
              command: command,
              location: detail.abort.location,
              abortCode: detail.abort.abortCode,
              cleverLineNumber: clever?.lineNumber,
              cleverConstantName: clever?.constantName,
              cleverValue: clever?.value,
            )
          : error.description,
      kind: _mapErrorName(error.kind),
      command: command,
      detail: detail,
    );
  }

  static MoveAbort _parseMoveAbort(pb_exec.MoveAbort abort) {
    final ce = abort.cleverError;
    final cleverError = abort.hasCleverError()
        ? CleverError(
            errorCode: ce.hasErrorCode() ? ce.errorCode.toInt() : null,
            lineNumber: ce.hasLineNumber() ? ce.lineNumber.toInt() : null,
            constantName: ce.hasConstantName() ? ce.constantName : null,
            constantType: ce.hasConstantType() ? ce.constantType : null,
            value: switch (ce.whichValue()) {
              pb_exec.CleverError_Value.rendered => ce.rendered,
              pb_exec.CleverError_Value.raw => base64Encode(ce.raw),
              _ => null,
            },
          )
        : null;

    return MoveAbort(
      abortCode: abort.abortCode.toStringUnsigned(),
      location: abort.hasLocation()
          ? MoveAbortLocation(
              package: abort.location.package,
              module: abort.location.module,
              instruction: abort.location.instruction,
              functionName: abort.location.hasFunctionName()
                  ? abort.location.functionName
                  : null,
            )
          : null,
      cleverError: cleverError,
    );
  }

  // ---------------------------------------------------------------------------
  // Enum mappers
  // ---------------------------------------------------------------------------

  static Owner _mapOwner(pb_owner.Owner owner) {
    switch (owner.kind) {
      case pb_owner.Owner_OwnerKind.ADDRESS:
        return AddressOwner(owner.address);
      case pb_owner.Owner_OwnerKind.OBJECT:
        return ObjectOwner(owner.address);
      case pb_owner.Owner_OwnerKind.SHARED:
        return SharedOwner(owner.version.toStringUnsigned());
      case pb_owner.Owner_OwnerKind.IMMUTABLE:
        return const ImmutableOwner();
      case pb_owner.Owner_OwnerKind.CONSENSUS_ADDRESS:
        return ConsensusAddressOwner(
          address: owner.address,
          startVersion: owner.version.toStringUnsigned(),
        );
      default:
        return const UnknownOwner();
    }
  }

  /// The PascalCase name of a protobuf enum value; `Unknown` for unset ones.
  static String _mapErrorName(ProtobufEnum? value) {
    final name = value?.name;
    if (name == null || name.endsWith('_UNKNOWN') || name == 'UNKNOWN') {
      return 'Unknown';
    }
    return name
        .split('_')
        .map((word) => word[0] + word.substring(1).toLowerCase())
        .join();
  }

  static String _mapIdOperation(
    pb_effects.ChangedObject_IdOperation operation,
  ) => switch (operation) {
    pb_effects.ChangedObject_IdOperation.CREATED => 'Created',
    pb_effects.ChangedObject_IdOperation.DELETED => 'Deleted',
    pb_effects.ChangedObject_IdOperation.NONE ||
    pb_effects.ChangedObject_IdOperation.ID_OPERATION_UNKNOWN => 'None',
    _ => 'Unknown',
  };

  static String _mapInputObjectState(
    pb_effects.ChangedObject_InputObjectState state,
  ) => switch (state) {
    pb_effects.ChangedObject_InputObjectState.INPUT_OBJECT_STATE_EXISTS =>
      'Exists',
    pb_effects
        .ChangedObject_InputObjectState
        .INPUT_OBJECT_STATE_DOES_NOT_EXIST =>
      'DoesNotExist',
    _ => 'Unknown',
  };

  static String _mapOutputObjectState(
    pb_effects.ChangedObject_OutputObjectState state,
  ) => switch (state) {
    pb_effects
        .ChangedObject_OutputObjectState
        .OUTPUT_OBJECT_STATE_OBJECT_WRITE =>
      'ObjectWrite',
    pb_effects
        .ChangedObject_OutputObjectState
        .OUTPUT_OBJECT_STATE_PACKAGE_WRITE =>
      'PackageWrite',
    pb_effects
        .ChangedObject_OutputObjectState
        .OUTPUT_OBJECT_STATE_DOES_NOT_EXIST =>
      'DoesNotExist',
    pb_effects
        .ChangedObject_OutputObjectState
        .OUTPUT_OBJECT_STATE_ACCUMULATOR_WRITE =>
      'AccumulatorWriteV1',
    _ => 'Unknown',
  };

  static String _mapUnchangedConsensusObjectKind(
    pb_effects.UnchangedConsensusObject_UnchangedConsensusObjectKind kind,
  ) => switch (kind) {
    pb_effects
        .UnchangedConsensusObject_UnchangedConsensusObjectKind
        .READ_ONLY_ROOT =>
      'ReadOnlyRoot',
    pb_effects
        .UnchangedConsensusObject_UnchangedConsensusObjectKind
        .MUTATE_CONSENSUS_STREAM_ENDED =>
      'MutateConsensusStreamEnded',
    pb_effects
        .UnchangedConsensusObject_UnchangedConsensusObjectKind
        .READ_CONSENSUS_STREAM_ENDED =>
      'ReadConsensusStreamEnded',
    pb_effects.UnchangedConsensusObject_UnchangedConsensusObjectKind.CANCELED =>
      'Cancelled',
    pb_effects
        .UnchangedConsensusObject_UnchangedConsensusObjectKind
        .PER_EPOCH_CONFIG =>
      'PerEpochConfig',
    _ => 'Unknown',
  };

  static String _mapVisibility(FunctionDescriptor_Visibility visibility) {
    switch (visibility) {
      case FunctionDescriptor_Visibility.PRIVATE:
        return 'Private';
      case FunctionDescriptor_Visibility.PUBLIC:
        return 'Public';
      case FunctionDescriptor_Visibility.FRIEND:
        return 'Friend';
      default:
        return 'Unknown';
    }
  }

  static String _mapAbility(Ability ability) {
    switch (ability) {
      case Ability.COPY:
        return 'Copy';
      case Ability.DROP:
        return 'Drop';
      case Ability.STORE:
        return 'Store';
      case Ability.KEY:
        return 'Key';
      default:
        return 'Unknown';
    }
  }

  static NormalizedMoveType _parseNormalizedMoveType(OpenSignature sig) {
    final body = _parseNormalizedMoveTypeBody(sig.body);

    if (sig.reference == OpenSignature_Reference.IMMUTABLE) {
      return MoveTypeReference(body);
    } else if (sig.reference == OpenSignature_Reference.MUTABLE) {
      return MoveTypeMutableReference(body);
    }
    return body;
  }

  static NormalizedMoveType _parseNormalizedMoveTypeBody(
    OpenSignatureBody body,
  ) {
    switch (body.type) {
      case OpenSignatureBody_Type.ADDRESS:
        return const MoveTypePrimitive('Address');
      case OpenSignatureBody_Type.BOOL:
        return const MoveTypePrimitive('Bool');
      case OpenSignatureBody_Type.U8:
        return const MoveTypePrimitive('U8');
      case OpenSignatureBody_Type.U16:
        return const MoveTypePrimitive('U16');
      case OpenSignatureBody_Type.U32:
        return const MoveTypePrimitive('U32');
      case OpenSignatureBody_Type.U64:
        return const MoveTypePrimitive('U64');
      case OpenSignatureBody_Type.U128:
        return const MoveTypePrimitive('U128');
      case OpenSignatureBody_Type.U256:
        return const MoveTypePrimitive('U256');
      case OpenSignatureBody_Type.VECTOR:
        return MoveTypeVector(
          body.typeParameterInstantiation.isNotEmpty
              ? _parseNormalizedMoveTypeBody(
                  body.typeParameterInstantiation.first,
                )
              : null,
        );
      case OpenSignatureBody_Type.DATATYPE:
        final parts = body.typeName.split('::');
        return MoveTypeStruct(
          address: parts.first,
          module: parts.length > 1 ? parts[1] : '',
          name: parts.length > 2 ? parts[2] : '',
          typeArguments: body.typeParameterInstantiation
              .map(_parseNormalizedMoveTypeBody)
              .toList(),
        );
      case OpenSignatureBody_Type.TYPE_PARAMETER:
        return MoveTypeParameter(body.typeParameter);
      default:
        return const MoveTypePrimitive('Unknown');
    }
  }
}

BigInt _big(Int64 value) => BigInt.parse(value.toStringUnsigned());

/// A filter error is an invalid option, never retried.
R _streamFilter<R>(R Function() resolve) {
  try {
    return resolve();
  } on ArgumentError catch (error) {
    throw SuiStreamError(
      SuiStreamErrorCode.invalidOptions,
      '${error.message}',
      cause: error,
    );
  }
}

StreamPosition _watermarkPosition(pb_query.Watermark? watermark) {
  if (watermark == null || watermark.cursor.isEmpty) {
    throw const SuiStreamError(
      SuiStreamErrorCode.protocol,
      'Ledger response is missing its watermark cursor',
    );
  }
  final at = watermark.cursorPosition;
  if (!watermark.hasCursorPosition() || !at.hasCheckpoint()) {
    throw const SuiStreamError(
      SuiStreamErrorCode.protocol,
      'Ledger watermark is missing its cursor position',
    );
  }
  return StreamPosition.boundary(
    _big(at.checkpoint),
    cursor: Uint8List.fromList(watermark.cursor),
    // unset indexes read as 0, as on the server
    transactionIndex: _big(at.transactionIndex),
    eventIndex: at.hasEventIndex() ? at.eventIndex : null,
    nextUncovered: watermark.hasCheckpoint()
        ? _big(watermark.checkpoint) + BigInt.one
        : null,
  );
}

typedef _Coordinates = ({
  Int64? checkpoint,
  Int64? transactionIndex,
  int? eventIndex,
});

StreamPosition _framePosition(_GrpcFrame frame, _Coordinates? item) {
  final position = _watermarkPosition(frame.watermark);
  if (item == null) return position;
  SuiStreamError missing(String field) => SuiStreamError(
    SuiStreamErrorCode.protocol,
    'Ledger item is missing its $field',
  );
  final checkpoint = item.checkpoint ?? (throw missing('checkpoint'));
  final transactionIndex =
      item.transactionIndex ?? (throw missing('transaction index'));
  return StreamPosition.item(
    _big(checkpoint),
    transactionIndex: _big(transactionIndex),
    eventIndex: item.eventIndex,
    cursor: Uint8List.fromList(frame.watermark!.cursor),
    nextUncovered: position.nextUncovered,
  );
}

class _GrpcFrame {
  _GrpcFrame(dynamic frame)
    : raw = frame,
      // checkpoint subscriptions report a cursor instead of a watermark
      watermark = frame is SubscribeCheckpointsResponse || !frame.hasWatermark()
          ? null
          : frame.watermark,
      end =
          frame is ListCheckpointsResponse ||
              frame is ListTransactionsResponse ||
              frame is ListEventsResponse
          ? (frame.hasEnd() ? frame.end : null)
          : null;

  final dynamic raw;
  final pb_query.Watermark? watermark;
  final pb_query.QueryEnd? end;

  bool hasCheckpoint() => raw.hasCheckpoint();
  Checkpoint get checkpoint => raw.checkpoint;
  bool hasCursor() => raw is SubscribeCheckpointsResponse && raw.hasCursor();
  Int64 get cursor => raw.cursor;
  bool hasTransaction() => raw.hasTransaction();
  ExecutedTransaction get transaction => raw.transaction;
  bool hasEvent() => raw.hasEvent();
  grpc_event.Event get event => raw.event;
}

class _ListQuery {
  _ListQuery(this.readMask, this.start, this.end, this.options);
  final FieldMask readMask;
  final Int64? start;
  final Int64? end;
  final pb_query.QueryOptions options;
}

/// Servers clamp larger limits to their own maximum.
const _streamPageLimit = 1000;

/// A ledger stream over gRPC: List calls for pages, Subscribe calls for live
/// delivery. Subscriptions start at the live tip.
class _GrpcStreamAdapter<I, T> extends LedgerStreamAdapter<I, T> {
  _GrpcStreamAdapter(
    this._core,
    this.family, {
    required Object? filter,
    required this.readMask,
    required this.item,
    required this.position,
    required this.list,
    required this.openFeed,
    required this.map,
  }) : _filter = filter;

  final GrpcCoreClient _core;
  @override
  final StreamFamily family;
  final Object? _filter;
  final FieldMask readMask;
  final I? Function(_GrpcFrame frame) item;
  final StreamPosition Function(_GrpcFrame frame, I? item) position;
  final Stream<dynamic> Function(_ListQuery request) list;
  final Stream<dynamic> Function(FieldMask readMask) openFeed;
  final T Function(I item) map;

  @override
  String get transport => 'grpc';

  @override
  bool get liveFromTip => true;

  @override
  Future<({String chain, Object? filter, BigInt? indexedTip})>
  initialize() async => (
    chain: await _core.getChainIdentifier(),
    filter: _filter,
    indexedTip: null,
  );

  @override
  Future<BigInt> indexedTip() async {
    final stream = _core._client.ledgerService.listCheckpoints(
      ListCheckpointsRequest(
        readMask: FieldMask(paths: ['sequence_number']),
        options: pb_query.QueryOptions(
          limit: 1,
          ordering: pb_query.Ordering.ORDERING_DESCENDING,
        ),
      ),
    );
    await for (final frame in stream) {
      if (frame.hasCheckpoint()) return _big(frame.checkpoint.sequenceNumber);
    }
    // a new network has nothing indexed for a moment; retry
    throw const GrpcError.unavailable('No checkpoint is indexed yet');
  }

  @override
  Stream<StreamPageEvent<I>> fetchPage(StreamPageRequest request) async* {
    final ascending = request.order == QueryOrder.ascending;
    Int64? int64(BigInt? value) =>
        value == null ? null : Int64.parseInt(value.toString());
    pb_query.QueryEnd? end;
    pb_query.Watermark? endWatermark;
    try {
      await for (final raw in list(
        _ListQuery(
          readMask,
          int64(request.start),
          int64(request.end),
          pb_query.QueryOptions(
            limit: _streamPageLimit,
            ordering: ascending
                ? pb_query.Ordering.ORDERING_ASCENDING
                : pb_query.Ordering.ORDERING_DESCENDING,
            after: request.after,
            before: request.before,
          ),
        ),
      )) {
        final frame = _GrpcFrame(raw);
        final found = item(frame);
        if (frame.end != null) {
          end = frame.end;
          endWatermark = frame.watermark;
        }
        if (found != null) {
          yield StreamPageItem(position(frame, found), found);
        } else if (frame.end == null && frame.watermark != null) {
          // a filtered scan reports its frontier between items
          yield StreamPageItem(_watermarkPosition(frame.watermark));
        }
      }
    } on GrpcError catch (error) {
      if (error.code != StatusCode.outOfRange) rethrow;
      final info = _ledgerErrorInfo(error);
      if (info?.reason == 'ABOVE_LATEST_AVAILABLE') {
        yield const StreamPageEnd(more: false, notIndexed: true);
        return;
      }
      final floor = BigInt.tryParse(
        info?.metadata['lowestAvailableCheckpoint'] ?? '',
      );
      // a descending read with no low end stops at the floor, after its items
      if (info?.reason == 'BELOW_EARLIEST_AVAILABLE' &&
          !ascending &&
          request.start == null &&
          floor != null) {
        yield StreamPageEnd(more: false, retainedFrom: floor);
        return;
      }
      throw SuiStreamError(
        SuiStreamErrorCode.historyUnavailable,
        error.message ?? '$error',
        cause: error,
      );
    }

    final reason = end?.reason;
    if (reason == null) {
      throw const SuiStreamError(
        SuiStreamErrorCode.protocol,
        'List RPC completed without QueryEnd',
      );
    }
    if (reason == pb_query.QueryEndReason.QUERY_END_REASON_UNKNOWN) {
      throw const SuiStreamError(
        SuiStreamErrorCode.protocol,
        'Unknown QueryEnd reason',
      );
    }
    final more =
        reason == pb_query.QueryEndReason.QUERY_END_REASON_ITEM_LIMIT ||
        reason == pb_query.QueryEndReason.QUERY_END_REASON_SCAN_LIMIT;
    final checkpoint = endWatermark != null && endWatermark.hasCheckpoint()
        ? _big(endWatermark.checkpoint)
        : null;
    // an empty scan at the tip reports no checkpoint: nothing past the start
    // is indexed yet, which only a read with an end has to wait for
    if (ascending &&
        checkpoint == null &&
        reason == pb_query.QueryEndReason.QUERY_END_REASON_LEDGER_TIP &&
        request.end != null) {
      yield const StreamPageEnd(more: false, notIndexed: true);
      return;
    }
    yield StreamPageEnd(
      more: more,
      cursor: more && endWatermark != null && endWatermark.cursor.isNotEmpty
          ? Uint8List.fromList(endWatermark.cursor)
          : null,
      // an ITEM_LIMIT end is the last item's frame, which already placed it
      position: reason == pb_query.QueryEndReason.QUERY_END_REASON_SCAN_LIMIT
          ? _watermarkPosition(endWatermark)
          : null,
      covered: ascending ? checkpoint : null,
      retainedFrom: !ascending && !more && request.start == null
          ? checkpoint
          : null,
    );
  }

  @override
  Stream<StreamLiveEvent<I>> subscribe(
    StreamBound? from,
    void Function() onOpen,
  ) => openFeed(readMask).map((raw) {
    final frame = _GrpcFrame(raw);
    final found = item(frame);
    return StreamLiveEvent(position(frame, found), found);
  });

  @override
  T mapItem(I item) => map(item);

  @override
  RetryReason? retryReason(Object error) {
    if (error is! GrpcError) return null;
    return switch (error.code) {
      StatusCode.unavailable ||
      StatusCode.dataLoss ||
      StatusCode.cancelled ||
      StatusCode.aborted => RetryReason.unavailable,
      StatusCode.resourceExhausted => RetryReason.rateLimited,
      // sui reports transient storage failures as INTERNAL
      StatusCode.deadlineExceeded ||
      StatusCode.unknown ||
      StatusCode.internal => RetryReason.serverError,
      _ => null,
    };
  }
}

rpc_details.ErrorInfo? _ledgerErrorInfo(GrpcError error) {
  final encoded = error.trailers?['grpc-status-details-bin'];
  if (encoded == null) return null;
  try {
    final status = rpc_status.Status.fromBuffer(
      base64Decode(base64.normalize(encoded)),
    );
    for (final detail in status.details) {
      final url = detail.typeUrl;
      if (url.substring(url.lastIndexOf('/') + 1) != 'google.rpc.ErrorInfo') {
        continue;
      }
      final info = rpc_details.ErrorInfo.fromBuffer(detail.value);
      return info.domain == 'sui.io' ? info : null;
    }
  } catch (_) {
    // unreadable details
  }
  return null;
}
