import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:sui_dart/builder/transaction_block_data.dart'
    show LedgerTransactionData;
import 'package:sui_dart/builder/transaction_resolver.dart'
    show ledgerTransactionDataFromGrpc;
import 'package:sui_dart/grpc/generated/sui/rpc/v2/bcs.pb.dart' as grpc_bcs;
import 'package:sui_dart/grpc/generated/sui/rpc/v2/transaction.pb.dart'
    as grpc_transaction;
import 'package:sui_dart/cryptography/intent.dart' show IntentScope;
import 'package:sui_dart/builder/transaction.dart'
    show
        ResolvedSimulation,
        SerializeTransactionOptions,
        Transaction,
        TransactionPlugin,
        simulationResolvePlugin;
import 'package:sui_dart/core/ledger_stream.dart';
import 'package:sui_dart/core/sui_core_client.dart';
import 'package:sui_dart/utils/error.dart' show RetryReason;
import 'package:sui_dart/grpc/grpc_core_client.dart' show GrpcCoreClient;
import 'package:sui_dart/grpc/types.dart';
import 'package:sui_dart/types/common.dart'
    show normalizeStructTagString, normalizeSuiAddress;
import 'package:sui_dart/types/framework.dart' show MOCKED_GAS_OBJECT_ID;

import 'graphql_operation.dart';
import 'graphql_transport.dart'
    show GraphQLError, GraphQLException, GraphQLRequestException;
import 'operations.graphql.dart' as generated;
import 'schema.graphql.dart' as schema;
import 'sui_graphql_client.dart';

// Aliases for long generated type names.
typedef _MgoObject = generated.Query$MultiGetObjects$multiGetObjects;
typedef _OwnedNode = generated.Query$GetOwnedObjects$address$objects$nodes;
typedef _CoreOwner = generated.Fragment$CoreOwnerFields;
typedef _CoreAddressOwner = generated.Fragment$CoreOwnerFields$$AddressOwner;
typedef _CoreObjectOwner = generated.Fragment$CoreOwnerFields$$ObjectOwner;
typedef _CoreShared = generated.Fragment$CoreOwnerFields$$Shared;
typedef _CoreConsensusOwner =
    generated.Fragment$CoreOwnerFields$$ConsensusAddressOwner;
typedef _CoreImmutable = generated.Fragment$CoreOwnerFields$$Immutable;
typedef _DfNode = generated.Query$GetDynamicFields$address$dynamicFields$nodes;
typedef _DfMoveObjectValue =
    generated.Query$GetDynamicFields$address$dynamicFields$nodes$value$$MoveObject;
typedef _DfMoveValue =
    generated.Query$GetDynamicFields$address$dynamicFields$nodes$value$$MoveValue;
typedef _SimCommand =
    generated.Query$SimulateTransaction$simulateTransaction$outputs;
typedef _ListedEvent = generated.Fragment$CoreListedEvent;

/// GraphQL-backed [SuiCoreClient]. [executeTransaction] throws
/// `UnsupportedError`; use the gRPC transport for it.

/// Chunk size for `multiGetObjects`. The node caps request bytes, not key
/// count, so this is a safe chunk rather than the node's own threshold.
const _objectBatchSize = 40;

class GraphQLCoreClient implements SuiCoreClient {
  GraphQLCoreClient(this._client);

  final SuiGraphQLClient _client;

  @override
  List<String> get restrictedMoveCalls => _client.restrictedMoveCalls;

  static final _getBalanceOperation =
      GraphQLOperation<
        generated.Query$GetBalance,
        generated.Variables$Query$GetBalance
      >(
        document: generated.documentNodeQueryGetBalance,
        operationName: 'GetBalance',
        decodeData: generated.Query$GetBalance.fromJson,
        encodeVariables: (v) => v.toJson(),
      );

  static final _getAllBalancesOperation =
      GraphQLOperation<
        generated.Query$GetAllBalances,
        generated.Variables$Query$GetAllBalances
      >(
        document: generated.documentNodeQueryGetAllBalances,
        operationName: 'GetAllBalances',
        decodeData: generated.Query$GetAllBalances.fromJson,
        encodeVariables: (v) => v.toJson(),
      );

  static final _multiGetObjectsOperation =
      GraphQLOperation<
        generated.Query$MultiGetObjects,
        generated.Variables$Query$MultiGetObjects
      >(
        document: generated.documentNodeQueryMultiGetObjects,
        operationName: 'MultiGetObjects',
        decodeData: generated.Query$MultiGetObjects.fromJson,
        encodeVariables: (v) => v.toJson(),
      );

  static final _getOwnedObjectsOperation =
      GraphQLOperation<
        generated.Query$GetOwnedObjects,
        generated.Variables$Query$GetOwnedObjects
      >(
        document: generated.documentNodeQueryGetOwnedObjects,
        operationName: 'GetOwnedObjects',
        decodeData: generated.Query$GetOwnedObjects.fromJson,
        encodeVariables: (v) => v.toJson(),
      );

  static final _getCoinMetadataOperation =
      GraphQLOperation<
        generated.Query$GetCoinMetadata,
        generated.Variables$Query$GetCoinMetadata
      >(
        document: generated.documentNodeQueryGetCoinMetadata,
        operationName: 'GetCoinMetadata',
        decodeData: generated.Query$GetCoinMetadata.fromJson,
        encodeVariables: (v) => v.toJson(),
      );

  static final _getEpochOperation =
      GraphQLOperation<generated.Query$GetEpoch, GraphQLNoVariables>(
        document: generated.documentNodeQueryGetEpoch,
        operationName: 'GetEpoch',
        decodeData: generated.Query$GetEpoch.fromJson,
        encodeVariables: (_) => const {},
      );

  static final _getDynamicFieldsOperation =
      GraphQLOperation<
        generated.Query$GetDynamicFields,
        generated.Variables$Query$GetDynamicFields
      >(
        document: generated.documentNodeQueryGetDynamicFields,
        operationName: 'GetDynamicFields',
        decodeData: generated.Query$GetDynamicFields.fromJson,
        encodeVariables: (v) => v.toJson(),
      );

  static final _resolveTransactionOperation =
      GraphQLOperation<
        generated.Query$ResolveTransaction,
        generated.Variables$Query$ResolveTransaction
      >(
        document: generated.documentNodeQueryResolveTransaction,
        operationName: 'ResolveTransaction',
        decodeData: generated.Query$ResolveTransaction.fromJson,
        encodeVariables: (v) => v.toJson(),
      );

  static final _simulateTransactionOperation =
      GraphQLOperation<
        generated.Query$SimulateTransaction,
        generated.Variables$Query$SimulateTransaction
      >(
        document: generated.documentNodeQuerySimulateTransaction,
        operationName: 'SimulateTransaction',
        decodeData: generated.Query$SimulateTransaction.fromJson,
        encodeVariables: (v) => v.toJson(),
      );

  static final _getMoveFunctionOperation =
      GraphQLOperation<
        generated.Query$GetMoveFunction,
        generated.Variables$Query$GetMoveFunction
      >(
        document: generated.documentNodeQueryGetMoveFunction,
        operationName: 'GetMoveFunction',
        decodeData: generated.Query$GetMoveFunction.fromJson,
        encodeVariables: (v) => v.toJson(),
      );

  static final _getTransactionOperation =
      GraphQLOperation<
        generated.Query$GetTransaction,
        generated.Variables$Query$GetTransaction
      >(
        document: generated.documentNodeQueryGetTransaction,
        operationName: 'GetTransaction',
        decodeData: generated.Query$GetTransaction.fromJson,
        encodeVariables: (v) => v.toJson(),
      );

  static final _getTransactionEventsOperation =
      GraphQLOperation<
        generated.Query$GetTransactionEvents,
        generated.Variables$Query$GetTransactionEvents
      >(
        document: generated.documentNodeQueryGetTransactionEvents,
        operationName: 'GetTransactionEvents',
        decodeData: generated.Query$GetTransactionEvents.fromJson,
        encodeVariables: (v) => v.toJson(),
      );

  static final _getTransactionBalanceChangesOperation =
      GraphQLOperation<
        generated.Query$GetTransactionBalanceChanges,
        generated.Variables$Query$GetTransactionBalanceChanges
      >(
        document: generated.documentNodeQueryGetTransactionBalanceChanges,
        operationName: 'GetTransactionBalanceChanges',
        decodeData: generated.Query$GetTransactionBalanceChanges.fromJson,
        encodeVariables: (v) => v.toJson(),
      );

  static final _defaultNameServiceNameOperation =
      GraphQLOperation<
        generated.Query$GetDefaultNameServiceName,
        generated.Variables$Query$GetDefaultNameServiceName
      >(
        document: generated.documentNodeQueryGetDefaultNameServiceName,
        operationName: 'GetDefaultNameServiceName',
        decodeData: generated.Query$GetDefaultNameServiceName.fromJson,
        encodeVariables: (v) => v.toJson(),
      );

  static final _resolveNameServiceAddressOperation =
      GraphQLOperation<
        generated.Query$ResolveNameServiceAddress,
        generated.Variables$Query$ResolveNameServiceAddress
      >(
        document: generated.documentNodeQueryResolveNameServiceAddress,
        operationName: 'ResolveNameServiceAddress',
        decodeData: generated.Query$ResolveNameServiceAddress.fromJson,
        encodeVariables: (v) => v.toJson(),
      );

  static final _getProtocolConfigOperation =
      GraphQLOperation<generated.Query$GetProtocolConfig, GraphQLNoVariables>(
        document: generated.documentNodeQueryGetProtocolConfig,
        operationName: 'GetProtocolConfig',
        decodeData: generated.Query$GetProtocolConfig.fromJson,
        encodeVariables: (_) => const {},
      );

  static final _listTransactionsOperation =
      GraphQLOperation<
        generated.Query$ListTransactions,
        generated.Variables$Query$ListTransactions
      >(
        document: generated.documentNodeQueryListTransactions,
        operationName: 'ListTransactions',
        decodeData: generated.Query$ListTransactions.fromJson,
        encodeVariables: (v) => v.toJson(),
      );

  static final _ledgerStreamStateOperation =
      GraphQLOperation<generated.Query$LedgerStreamState, GraphQLNoVariables>(
        document: generated.documentNodeQueryLedgerStreamState,
        operationName: 'LedgerStreamState',
        decodeData: generated.Query$LedgerStreamState.fromJson,
        encodeVariables: (_) => const {},
      );

  static final _scanCheckpointsOperation =
      GraphQLOperation<
        generated.Query$ScanCheckpoints,
        generated.Variables$Query$ScanCheckpoints
      >(
        document: generated.documentNodeQueryScanCheckpoints,
        operationName: 'ScanCheckpoints',
        decodeData: generated.Query$ScanCheckpoints.fromJson,
        encodeVariables: (v) => v.toJson(),
      );

  static final _scanTransactionsOperation =
      GraphQLOperation<
        generated.Query$ScanTransactions,
        generated.Variables$Query$ScanTransactions
      >(
        document: generated.documentNodeQueryScanTransactions,
        operationName: 'ScanTransactions',
        decodeData: generated.Query$ScanTransactions.fromJson,
        encodeVariables: (v) => v.toJson(),
      );

  static final _scanEventsOperation =
      GraphQLOperation<
        generated.Query$ScanEvents,
        generated.Variables$Query$ScanEvents
      >(
        document: generated.documentNodeQueryScanEvents,
        operationName: 'ScanEvents',
        decodeData: generated.Query$ScanEvents.fromJson,
        encodeVariables: (v) => v.toJson(),
      );

  static final _subscribeCheckpointsOperation =
      GraphQLOperation<
        generated.Subscription$SubscribeCheckpoints,
        generated.Variables$Subscription$SubscribeCheckpoints
      >(
        document: generated.documentNodeSubscriptionSubscribeCheckpoints,
        operationName: 'SubscribeCheckpoints',
        decodeData: generated.Subscription$SubscribeCheckpoints.fromJson,
        encodeVariables: (v) => v.toJson(),
      );

  static final _subscribeTransactionsOperation =
      GraphQLOperation<
        generated.Subscription$SubscribeTransactions,
        generated.Variables$Subscription$SubscribeTransactions
      >(
        document: generated.documentNodeSubscriptionSubscribeTransactions,
        operationName: 'SubscribeTransactions',
        decodeData: generated.Subscription$SubscribeTransactions.fromJson,
        encodeVariables: (v) => v.toJson(),
      );

  static final _subscribeEventsOperation =
      GraphQLOperation<
        generated.Subscription$SubscribeEvents,
        generated.Variables$Subscription$SubscribeEvents
      >(
        document: generated.documentNodeSubscriptionSubscribeEvents,
        operationName: 'SubscribeEvents',
        decodeData: generated.Subscription$SubscribeEvents.fromJson,
        encodeVariables: (v) => v.toJson(),
      );

  static final _listCheckpointsOperation =
      GraphQLOperation<
        generated.Query$ListCheckpoints,
        generated.Variables$Query$ListCheckpoints
      >(
        document: generated.documentNodeQueryListCheckpoints,
        operationName: 'ListCheckpoints',
        decodeData: generated.Query$ListCheckpoints.fromJson,
        encodeVariables: (v) => v.toJson(),
      );

  static final _verifySignatureOperation =
      GraphQLOperation<
        generated.Query$VerifySignature,
        generated.Variables$Query$VerifySignature
      >(
        document: generated.documentNodeQueryVerifySignature,
        operationName: 'VerifySignature',
        decodeData: generated.Query$VerifySignature.fromJson,
        encodeVariables: (v) => v.toJson(),
      );

  static final _listEventsOperation =
      GraphQLOperation<
        generated.Query$ListEvents,
        generated.Variables$Query$ListEvents
      >(
        document: generated.documentNodeQueryListEvents,
        operationName: 'ListEvents',
        decodeData: generated.Query$ListEvents.fromJson,
        encodeVariables: (v) => v.toJson(),
      );

  static Never _unsupported(String method) => throw UnsupportedError(
    'GraphQLCoreClient.$method is unavailable on the GraphQL transport; use the gRPC transport',
  );

  static Balance _mapBalance(generated.Fragment$CoreBalanceFields balance) =>
      Balance(
        coinType: balance.coinType?.repr ?? '',
        balance: balance.totalBalance ?? '0',
        coinBalance: balance.coinBalance ?? '0',
        addressBalance: balance.addressBalance ?? '0',
      );

  static ObjectData _mapObject(_MgoObject obj) {
    final contents = obj.asMoveObject?.contents;
    return ObjectData(
      objectId: obj.address,
      version: obj.version?.toString() ?? '',
      digest: obj.digest ?? '',
      owner: _mapOwner(obj.owner),
      type:
          contents?.type?.repr ?? (obj.asMovePackage != null ? 'package' : ''),
      json: contents?.json,
      content: contents?.bcs == null ? null : base64Decode(contents!.bcs!),
      objectBcs: obj.objectBcs == null ? null : base64Decode(obj.objectBcs!),
      previousTransaction: obj.previousTransaction?.digest,
      display: contents?.display?.output,
    );
  }

  static ObjectData _mapOwnedObject(_OwnedNode node) {
    final contents = node.contents;
    return ObjectData(
      objectId: node.address,
      version: node.version?.toString() ?? '',
      digest: node.digest ?? '',
      owner: _mapOwner(node.owner),
      type: contents?.type?.repr ?? '',
      json: contents?.json,
      content: contents?.bcs == null ? null : base64Decode(contents!.bcs!),
      objectBcs: node.objectBcs == null ? null : base64Decode(node.objectBcs!),
      previousTransaction: node.previousTransaction?.digest,
      display: contents?.display?.output,
    );
  }

  static CoinData _mapCoin(_OwnedNode node) {
    final contents = node.contents;
    return CoinData(
      objectId: node.address,
      version: node.version?.toString() ?? '',
      digest: node.digest ?? '',
      owner: _mapOwner(node.owner),
      type: contents?.type?.repr ?? '',
      balance: contents?.json?['balance']?.toString() ?? '0',
    );
  }

  static Owner _mapOwner(_CoreOwner? owner) => switch (owner) {
    _CoreAddressOwner o => AddressOwner(o.address?.address ?? ''),
    _CoreObjectOwner o => ObjectOwner(o.address?.address ?? ''),
    _CoreShared o => SharedOwner(o.initialSharedVersion?.toString() ?? '0'),
    _CoreConsensusOwner o => ConsensusAddressOwner(
      address: o.address?.address ?? '',
      startVersion: o.startVersion?.toString() ?? '0',
    ),
    _CoreImmutable() => const ImmutableOwner(),
    _ => const UnknownOwner(),
  };

  static DynamicFieldEntry _mapDynamicField(_DfNode node, bool includeValue) {
    final nameType = node.name?.type?.repr ?? '';
    final value = node.value;
    final isObject = value is _DfMoveObjectValue;
    final kind = isObject ? 'DynamicObject' : 'DynamicField';
    final valueType =
        switch (value) {
          _DfMoveObjectValue() => value.contents?.type?.repr,
          _DfMoveValue() => value.type?.repr,
          _ => null,
        } ??
        '';
    DynamicFieldValue? fieldValue;
    if (includeValue) {
      final bytes = switch (value) {
        _DfMoveObjectValue() => value.contents?.bcs,
        _DfMoveValue() => value.bcs,
        _ => null,
      };
      if (bytes == null) {
        throw StateError('Missing value for dynamic field ${node.address}');
      }
      fieldValue = DynamicFieldValue(type: valueType, bcs: base64Decode(bytes));
    }
    return DynamicFieldEntry(
      kind: kind,
      fieldId: node.address,
      type: dynamicFieldType(
        kind,
        nameType,
        valueType.isEmpty ? 'undefined' : valueType,
      ),
      name: DynamicFieldName(
        type: nameType,
        bcs: node.name?.bcs == null ? null : base64Decode(node.name!.bcs!),
      ),
      valueType: valueType,
      value: fieldValue,
      childId: value is _DfMoveObjectValue ? value.address : null,
    );
  }

  static Uint8List _decodeBcs(String? bcs) =>
      bcs == null ? Uint8List(0) : base64Decode(bcs);

  static String _mapVisibility(schema.Enum$MoveVisibility? visibility) =>
      switch (visibility) {
        schema.Enum$MoveVisibility.PUBLIC => 'Public',
        schema.Enum$MoveVisibility.PRIVATE => 'Private',
        schema.Enum$MoveVisibility.FRIEND => 'Friend',
        _ => 'Unknown',
      };

  static String _mapAbility(schema.Enum$MoveAbility ability) =>
      switch (ability) {
        schema.Enum$MoveAbility.COPY => 'Copy',
        schema.Enum$MoveAbility.DROP => 'Drop',
        schema.Enum$MoveAbility.KEY => 'Key',
        schema.Enum$MoveAbility.STORE => 'Store',
        _ => 'Unknown',
      };

  static CommandResult _mapSimCommand(_SimCommand cmd) => CommandResult(
    returnValues:
        cmd.returnValues
            ?.map(
              (v) => CommandOutput(
                bcs: v.value?.bcs == null ? null : base64Decode(v.value!.bcs!),
              ),
            )
            .toList() ??
        const [],
    mutatedReferences:
        cmd.mutatedReferences
            ?.map(
              (v) => CommandOutput(
                bcs: v.value?.bcs == null ? null : base64Decode(v.value!.bcs!),
              ),
            )
            .toList() ??
        const [],
  );

  @override
  TransactionPlugin resolveTransactionPlugin() =>
      simulationResolvePlugin(this, simulate: _resolveSimulate);

  Future<ResolvedSimulation> _resolveSimulate(
    Transaction request, {
    required bool doGasSelection,
    required bool checksEnabled,
  }) async {
    final data = await _client.executeData(
      _resolveTransactionOperation,
      generated.Variables$Query$ResolveTransaction(
        transaction:
            request.toGrpcTransaction().toProto3Json() as Map<String, dynamic>,
        doGasSelection: doGasSelection,
        checksEnabled: checksEnabled,
      ),
    );
    final transaction = data.simulateTransaction.effects?.transaction;
    final effects = transaction?.effects;
    final error = effects?.executionError;
    final bcs = transaction?.transactionBcs;
    return (
      bcs: bcs == null ? null : base64Decode(bcs),
      epoch: effects?.epoch?.epochId.toString(),
      status: ExecutionStatus.of(
        effects?.status == schema.Enum$ExecutionStatus.SUCCESS,
        error == null
            ? null
            : _parseExecutionError(
                message: error.message,
                abortCode: error.abortCode,
                sourceLineNumber: error.sourceLineNumber,
                instructionOffset: error.instructionOffset,
                identifier: error.identifier,
                constant: error.constant,
                package: error.module?.package?.address,
                module: error.module?.name,
                functionName: error.function?.name,
              ),
      ),
    );
  }

  @override
  Future<List<ObjectResult>> getObjects(
    List<String> objectIds, {
    ObjectIncludeOptions? include,
  }) async {
    if (objectIds.isEmpty) return const [];
    final results = <ObjectResult>[];
    for (var start = 0; start < objectIds.length; start += _objectBatchSize) {
      final stop = start + _objectBatchSize;
      final batch = objectIds.sublist(
        start,
        stop < objectIds.length ? stop : objectIds.length,
      );
      final data = await _client.executeData(
        _multiGetObjectsOperation,
        generated.Variables$Query$MultiGetObjects(
          keys: batch.map((id) => schema.Input$ObjectKey(address: id)).toList(),
          includeContent: include?.content,
          includePreviousTransaction: include?.previousTransaction,
          includeObjectBcs: include?.objectBcs,
          includeDisplay: include?.display,
        ),
      );
      final objects = data.multiGetObjects;
      for (var i = 0; i < objects.length; i++) {
        results.add(
          objects[i] == null
              ? ObjectError(
                  'Object ${batch[i]} not found',
                  code: 'notExists',
                  reason: ObjectErrorReason.notFound,
                  objectId: batch[i],
                )
              : ObjectSuccess(_mapObject(objects[i]!)),
        );
      }
    }
    return results;
  }

  @override
  Future<Page<ObjectData>> getOwnedObjects(
    String address, {
    String? type,
    String? cursor,
    int? limit,
    ObjectIncludeOptions? include,
  }) async {
    final data = await _client.executeData(
      _getOwnedObjectsOperation,
      generated.Variables$Query$GetOwnedObjects(
        address: address,
        type: type,
        first: limit,
        after: cursor,
        includeContent: include?.content,
        includePreviousTransaction: include?.previousTransaction,
        includeObjectBcs: include?.objectBcs,
        includeDisplay: include?.display,
      ),
    );
    final connection = data.address?.objects;
    if (connection == null) throw StateError('Missing response data');
    return Page(
      data: connection.nodes.map(_mapOwnedObject).toList(),
      hasNextPage: connection.pageInfo.hasNextPage,
      nextCursor: connection.pageInfo.endCursor,
    );
  }

  @override
  Future<Page<CoinData>> getCoins(
    String address, {
    String coinType = '0x2::sui::SUI',
    String? cursor,
    int? limit,
  }) async {
    final normalized = normalizeStructTagString(coinType);
    final data = await _client.executeData(
      _getOwnedObjectsOperation,
      generated.Variables$Query$GetOwnedObjects(
        address: address,
        type: '0x2::coin::Coin<$normalized>',
        first: limit,
        after: cursor,
      ),
    );
    final connection = data.address?.objects;
    if (connection == null) throw StateError('Missing response data');
    return Page(
      data: connection.nodes.map(_mapCoin).toList(),
      hasNextPage: connection.pageInfo.hasNextPage,
      nextCursor: connection.pageInfo.endCursor,
    );
  }

  @override
  Future<Balance> getBalance(
    String address, {
    String coinType = '0x2::sui::SUI',
  }) async {
    final normalized = normalizeStructTagString(coinType);
    final data = await _client.executeData(
      _getBalanceOperation,
      generated.Variables$Query$GetBalance(
        address: address,
        coinType: normalized,
      ),
    );
    final balance = data.address?.balance;
    if (balance == null) {
      return Balance(
        coinType: normalized,
        balance: '0',
        coinBalance: '0',
        addressBalance: '0',
      );
    }
    return _mapBalance(balance);
  }

  @override
  Future<CoinMetadata?> getCoinMetadata(String coinType) async {
    final normalized = normalizeStructTagString(coinType);
    final data = await _client.executeData(
      _getCoinMetadataOperation,
      generated.Variables$Query$GetCoinMetadata(coinType: normalized),
    );
    final metadata = data.coinMetadata;
    if (metadata == null) return null;
    return CoinMetadata(
      id: metadata.address,
      decimals: metadata.decimals ?? 0,
      name: metadata.name ?? '',
      symbol: metadata.symbol ?? '',
      description: metadata.description ?? '',
      iconUrl: metadata.iconUrl,
    );
  }

  @override
  Future<List<Balance>> getAllBalances(String address) async {
    final balances = <Balance>[];
    String? after;
    while (true) {
      final data = await _client.executeData(
        _getAllBalancesOperation,
        generated.Variables$Query$GetAllBalances(
          address: address,
          first: 50,
          after: after,
        ),
      );
      final connection = data.address?.balances;
      if (connection == null) break;
      balances.addAll(connection.nodes.map(_mapBalance));
      if (!connection.pageInfo.hasNextPage) break;
      after = connection.pageInfo.endCursor;
      if (after == null) break;
    }
    return balances;
  }

  @override
  Future<TransactionResponse> getTransaction(
    String digest, {
    TransactionIncludeOptions? include,
  }) async {
    final data = await _client.executeData(
      _getTransactionOperation,
      generated.Variables$Query$GetTransaction(
        digest: digest,
        includeEffects: include?.effects,
        includeEvents: include?.events,
        includeBalanceChanges: include?.balanceChanges,
        includeEffectsJson:
            include?.effects == true || include?.objectTypes == true
            ? true
            : null,
        includeBcs: include?.bcs == true || include?.transaction == true
            ? true
            : null,
        includeTransaction: include?.transaction,
      ),
    );
    final tx = data.transaction;
    if (tx == null) {
      throw TransactionError(TransactionErrorReason.notFound, digest);
    }
    return _mapTransaction(tx, include);
  }

  Future<TransactionResponse> _mapTransaction(
    generated.Fragment$CoreTransactionFields tx,
    TransactionIncludeOptions? include,
  ) async {
    final effects = tx.effects;
    final timestamp = effects?.timestamp;
    final error = effects?.executionError;
    final status = ExecutionStatus.of(
      effects?.status == schema.Enum$ExecutionStatus.SUCCESS,
      error == null
          ? null
          : _parseExecutionError(
              message: error.message,
              abortCode: error.abortCode,
              sourceLineNumber: error.sourceLineNumber,
              instructionOffset: error.instructionOffset,
              identifier: error.identifier,
              constant: error.constant,
              package: error.module?.package?.address,
              module: error.module?.name,
              functionName: error.function?.name,
            ),
    );
    final effectsJson = effects?.effectsJson;
    final parsed = effectsJson == null
        ? null
        : GrpcCoreClient.parseEffectsJson(effectsJson);
    return TransactionResponse(
      digest: tx.digest,
      // system transactions have no sender
      sender: normalizeSuiAddress(tx.sender?.address ?? '0x0'),
      signatures: [
        for (final sig in tx.signatures)
          if (sig.signatureBytes != null) sig.signatureBytes!,
      ],
      epoch: effects?.epoch?.epochId.toString(),
      status: status,
      effects: include?.effects == true && parsed != null
          ? TransactionEffects(
              bcs: effects?.effectsBcs == null
                  ? null
                  : base64Decode(effects!.effectsBcs!),
              version: parsed.version,
              transactionDigest: parsed.transactionDigest,
              lamportVersion: parsed.lamportVersion,
              status: parsed.status,
              gasUsed: parsed.gasUsed,
              gasObject: parsed.gasObject,
              dependencies: parsed.dependencies,
              changedObjects: parsed.changedObjects,
              unchangedConsensusObjects: parsed.unchangedConsensusObjects,
              eventsDigest: parsed.eventsDigest,
              auxiliaryDataDigest: parsed.auxiliaryDataDigest,
            )
          : null,
      events: include?.events == true
          ? await _allEvents(tx.digest, effects?.events)
          : null,
      balanceChanges: include?.balanceChanges == true
          ? await _allBalanceChanges(tx.digest, effects?.balanceChanges)
          : null,
      objectTypes: include?.objectTypes == true
          ? {
              for (final obj
                  in parsed?.changedObjects ?? const <ChangedObject>[])
                if (obj.objectType case final type?) obj.objectId: type,
            }
          : null,
      transaction: include?.transaction == true ? _ledgerTransaction(tx) : null,
      bcs: include?.bcs == true && tx.transactionBcs != null
          ? base64Decode(tx.transactionBcs!)
          : null,
      timestampMs: timestamp == null
          ? null
          : DateTime.tryParse(timestamp)?.millisecondsSinceEpoch.toString(),
      checkpoint: effects?.checkpoint?.sequenceNumber.toString(),
    );
  }

  /// The JSON header backs an `Unknown` kind when the BCS can't be decoded.
  static LedgerTransactionData? _ledgerTransaction(
    generated.Fragment$CoreTransactionFields tx,
  ) {
    final grpcTx = grpc_transaction.Transaction();
    try {
      grpcTx.mergeFromProto3Json(tx.transactionJson, ignoreUnknownFields: true);
    } catch (_) {
      // the BCS may still decode
    }
    if (tx.transactionBcs case final bcs?) {
      grpcTx.bcs = grpc_bcs.Bcs(value: base64Decode(bcs));
    }
    return ledgerTransactionDataFromGrpc(grpcTx);
  }

  Future<List<Event>> _allEvents(
    String digest,
    generated.Fragment$CoreEventPage? page,
  ) async {
    final events = <Event>[];
    while (page != null) {
      for (final node in page.nodes) {
        final packageId = node.transactionModule?.package?.address;
        final module = node.transactionModule?.name;
        final type = node.contents?.type?.repr;
        if (packageId == null || module == null || type == null) {
          throw StateError(
            'Transaction response is missing expected event fields',
          );
        }
        events.add(
          Event(
            packageId: normalizeSuiAddress(packageId),
            module: module,
            // system transactions have no sender
            sender: normalizeSuiAddress(node.sender?.address ?? '0x0'),
            eventType: normalizeStructTagString(type),
            bcs: _decodeBcs(node.contents?.bcs),
            json: node.contents?.json,
          ),
        );
      }
      if (!page.pageInfo.hasNextPage) break;
      final data = await _client.executeData(
        _getTransactionEventsOperation,
        generated.Variables$Query$GetTransactionEvents(
          digest: digest,
          after: page.pageInfo.endCursor,
        ),
      );
      page = data.transaction?.effects?.events;
    }
    return events;
  }

  Future<List<BalanceChange>> _allBalanceChanges(
    String digest,
    generated.Fragment$CoreBalanceChangePage? page,
  ) async {
    final changes = <BalanceChange>[];
    while (page != null) {
      for (final node in page.nodes) {
        changes.add(
          BalanceChange(
            address: node.owner?.address ?? '',
            coinType: node.coinType?.repr ?? '',
            amount: node.amount ?? '0',
          ),
        );
      }
      if (!page.pageInfo.hasNextPage) break;
      final data = await _client.executeData(
        _getTransactionBalanceChangesOperation,
        generated.Variables$Query$GetTransactionBalanceChanges(
          digest: digest,
          after: page.pageInfo.endCursor,
        ),
      );
      page = data.transaction?.effects?.balanceChanges;
    }
    return changes;
  }

  @override
  Future<TransactionResponse> executeTransaction(
    Uint8List transactionBytes,
    List<String> signatures, {
    TransactionIncludeOptions? include,
  }) => _unsupported('executeTransaction');

  @override
  Future<TransactionResponse> simulateTransaction(
    Transaction transactionBlock, {
    TransactionIncludeOptions? include,
    bool? doGasSelection,
    bool? checksEnabled,
  }) async {
    // gRPC conversion is synchronous, so intents must resolve before it.
    await transactionBlock.prepareForSerialization(
      SerializeTransactionOptions(client: this),
    );
    final txJson =
        transactionBlock.toGrpcSimulationTransaction().toProto3Json()
            as Map<String, dynamic>;
    final payment = transactionBlock.getData().gasData.payment;
    final data = await _client.executeData(
      _simulateTransactionOperation,
      generated.Variables$Query$SimulateTransaction(
        tx: txJson,
        includeCommandResults: include?.commandResults,
        checksEnabled: checksEnabled,
        doGasSelection: doGasSelection ?? (payment != null && payment.isEmpty),
        includeEffects: include?.effects,
        includeEvents: include?.events,
        includeBalanceChanges: include?.balanceChanges,
        includeEffectsJson:
            include?.effects == true || include?.objectTypes == true
            ? true
            : null,
        includeBcs: include?.bcs == true || include?.transaction == true
            ? true
            : null,
        includeTransaction: include?.transaction,
      ),
    );
    final result = data.simulateTransaction;
    final tx = result.effects?.transaction;
    final gasObjectId = tx?.effects?.gasEffects?.gasObject?.address;
    if (tx == null) throw StateError('Missing response data');
    final mapped = await _mapTransaction(tx, include);
    return mapped.copyWith(
      commandResults: include?.commandResults == true
          ? result.outputs?.map(_mapSimCommand).toList()
          : null,
      gasPaymentMocked:
          gasObjectId != null &&
          normalizeSuiAddress(gasObjectId) == MOCKED_GAS_OBJECT_ID,
    );
  }

  ExecutionError _parseExecutionError({
    required String message,
    String? abortCode,
    int? sourceLineNumber,
    int? instructionOffset,
    String? identifier,
    String? constant,
    String? package,
    String? module,
    String? functionName,
  }) {
    // the failing command is only in the message ("in 3rd command")
    final match = RegExp(r'in (\d+)\w* command').firstMatch(message);
    final command = match == null ? null : int.parse(match.group(1)!) - 1;
    if (abortCode == null) {
      return ExecutionError(
        message: message,
        kind: 'Unknown',
        command: command,
      );
    }
    final location = package == null || module == null
        ? null
        : MoveAbortLocation(
            package: package,
            module: module,
            functionName: functionName,
            instruction: instructionOffset,
          );
    // The server sends a source line only for a clever error. For one that
    // declares a code, the abort code is that u8; otherwise it is the bitset.
    final code = BigInt.parse(abortCode);
    final clever = sourceLineNumber == null
        ? null
        : CleverError(
            errorCode: code <= BigInt.from(255) ? code.toInt() : null,
            lineNumber: sourceLineNumber,
            constantName: identifier,
            value: constant,
          );
    return ExecutionError(
      message: formatMoveAbortMessage(
        command: command,
        location: location,
        abortCode: abortCode,
        cleverLineNumber: clever?.lineNumber,
        cleverConstantName: clever?.constantName,
        cleverValue: clever?.value,
      ),
      kind: 'MoveAbort',
      command: command,
      detail: AbortDetail(
        MoveAbort(
          abortCode: abortCode,
          location: location,
          cleverError: clever,
        ),
      ),
    );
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

    final data = await _client.executeData(
      _listTransactionsOperation,
      generated.Variables$Query$ListTransactions(
        filter: schema.Input$TransactionFilter(
          sentAddress: resolved?.sender,
          affectedAddress: resolved?.affectedAddress,
          affectedObject: resolved?.affectedObject,
          function: resolved?.function,
          afterCheckpoint: _afterCheckpoint(startCheckpoint),
          beforeCheckpoint: endCheckpoint,
        ),
        first: pagination.descending ? null : pagination.limit,
        after: pagination.after,
        last: pagination.descending ? pagination.limit : null,
        before: pagination.before,
        includeEffects: include?.effects,
        includeEvents: include?.events,
        includeBalanceChanges: include?.balanceChanges,
        includeEffectsJson:
            include?.effects == true || include?.objectTypes == true
            ? true
            : null,
        includeBcs: include?.bcs == true || include?.transaction == true
            ? true
            : null,
        includeTransaction: include?.transaction,
      ),
    );

    final connection = data.transactions;
    if (connection == null) throw StateError('Missing response data');
    // Reading back returns nodes ascending, so flip them for a descending page.
    final nodes = pagination.descending
        ? connection.nodes.reversed.toList()
        : connection.nodes;

    return _pageOf(
      // one at a time: each may read nested pages of its own
      [for (final tx in nodes) await _mapTransaction(tx, include)],
      descending: pagination.descending,
      hasNextPage: connection.pageInfo.hasNextPage,
      hasPreviousPage: connection.pageInfo.hasPreviousPage,
      startCursor: connection.pageInfo.startCursor,
      endCursor: connection.pageInfo.endCursor,
      cursors: [for (final edge in connection.edges) edge.cursor],
    );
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

    final data = await _client.executeData(
      _listEventsOperation,
      generated.Variables$Query$ListEvents(
        filter: schema.Input$EventFilter(
          sender: resolved?.sender,
          module: resolved?.emitModule,
          type: resolved?.wireEventType,
          afterCheckpoint: _afterCheckpoint(startCheckpoint),
          beforeCheckpoint: endCheckpoint,
        ),
        first: pagination.descending ? null : pagination.limit,
        after: pagination.after,
        last: pagination.descending ? pagination.limit : null,
        before: pagination.before,
      ),
    );

    final connection = data.events;
    if (connection == null) throw StateError('Missing response data');
    final nodes = pagination.descending
        ? connection.nodes.reversed.toList()
        : connection.nodes;

    return _pageOf(
      nodes.map(_mapListedEvent).toList(),
      descending: pagination.descending,
      hasNextPage: connection.pageInfo.hasNextPage,
      hasPreviousPage: connection.pageInfo.hasPreviousPage,
      startCursor: connection.pageInfo.startCursor,
      endCursor: connection.pageInfo.endCursor,
      cursors: [for (final edge in connection.edges) edge.cursor],
    );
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

    final data = await _client.executeData(
      _listCheckpointsOperation,
      generated.Variables$Query$ListCheckpoints(
        filter: schema.Input$CheckpointFilter(
          afterCheckpoint: _afterCheckpoint(startCheckpoint),
          beforeCheckpoint: endCheckpoint,
        ),
        first: pagination.descending ? null : pagination.limit,
        after: pagination.after,
        last: pagination.descending ? pagination.limit : null,
        before: pagination.before,
      ),
    );

    final connection = data.checkpoints;
    if (connection == null) throw StateError('Missing response data');
    final edges = pagination.descending
        ? connection.edges.reversed
        : connection.edges;

    return _pageOf(
      [for (final edge in edges) _checkpoint(edge.node, 'ListCheckpoints')],
      descending: pagination.descending,
      hasNextPage: connection.pageInfo.hasNextPage,
      hasPreviousPage: connection.pageInfo.hasPreviousPage,
      startCursor: connection.pageInfo.startCursor,
      endCursor: connection.pageInfo.endCursor,
      cursors: [for (final edge in connection.edges) edge.cursor],
    );
  }

  static CheckpointResponse _checkpoint(
    generated.Fragment$CoreCheckpointFields cp,
    String source,
  ) {
    final timestamp = DateTime.tryParse(cp.timestamp ?? '');
    final epoch = cp.epoch?.epochId;
    if (cp.digest == null || timestamp == null || epoch == null) {
      throw GraphQLResponseDecodingException(
        source,
        'checkpoint is missing required fields',
      );
    }
    return CheckpointResponse(
      sequenceNumber: '${cp.sequenceNumber}',
      digest: cp.digest,
      epoch: '$epoch',
      timestampMs: '${timestamp.millisecondsSinceEpoch}',
    );
  }

  /// GraphQL's bound is exclusive; [startCheckpoint] is inclusive.
  static int? _afterCheckpoint(int? startCheckpoint) =>
      startCheckpoint == null || startCheckpoint == 0
      ? null
      : startCheckpoint - 1;

  /// Cursors as on gRPC: a page that can continue resumes from the server's
  /// cursor, a final page ends at its last item, and an empty final page has
  /// none. Reading back reverses the connection, so the ends swap.
  static Page<T> _pageOf<T>(
    List<T> data, {
    required bool descending,
    required bool hasNextPage,
    required bool hasPreviousPage,
    required String? startCursor,
    required String? endCursor,
    required List<String> cursors,
  }) {
    final edges = descending ? cursors.reversed.toList() : cursors;
    final resumeFrom = descending ? startCursor : endCursor;
    final hasNext =
        resumeFrom != null && (descending ? hasPreviousPage : hasNextPage);
    return Page(
      data: data,
      hasNextPage: hasNext,
      nextCursor: hasNext ? resumeFrom : edges.lastOrNull,
      startCursor: edges.firstOrNull,
    );
  }

  static Event _mapListedEvent(_ListedEvent event) {
    final packageId = event.transactionModule?.package?.address;
    final module = event.transactionModule?.name;
    // system transactions have no sender
    final sender = event.sender?.address ?? '0x0';
    final eventType = event.contents?.type?.repr;
    final digest = event.transaction?.digest;
    final checkpoint = event.transaction?.effects?.checkpoint?.sequenceNumber;

    if (packageId == null ||
        module == null ||
        eventType == null ||
        digest == null ||
        checkpoint == null) {
      throw StateError('listEvents response is missing expected event fields');
    }

    return Event(
      packageId: normalizeSuiAddress(packageId),
      module: module,
      sender: normalizeSuiAddress(sender),
      eventType: normalizeStructTagString(eventType),
      bcs: _decodeBcs(event.contents?.bcs),
      json: event.contents?.json,
      checkpoint: '$checkpoint',
      transactionDigest: digest,
      eventIndex: event.sequenceNumber,
    );
  }

  @override
  Stream<StreamFrame<CheckpointResponse>> streamCheckpoints({
    LedgerStreamOptions options = const LedgerStreamOptions(),
    TransactionIncludeOptions? transactions,
  }) => ledgerStream(
    options,
    () => _GraphQLStreamAdapter<CheckpointResponse>(
      this,
      StreamFamily.checkpoints,
      filter: null,
      page: (scan) async {
        final data = await _streamData(
          _scanCheckpointsOperation,
          generated.Variables$Query$ScanCheckpoints(
            filter: schema.Input$CheckpointFilter(
              afterCheckpoint: _afterBound(scan.start),
              beforeCheckpoint: scan.end?.toInt(),
            ),
            first: scan.first,
            last: scan.last,
            after: scan.after,
            before: scan.before,
          ),
        );
        final page = data.checkpoints;
        return _scanPage(
          'checkpoints',
          data.checkpoint?.sequenceNumber,
          page?.pageInfo,
          [
            for (final edge
                in page?.edges ??
                    const <generated.Query$ScanCheckpoints$checkpoints$edges>[])
              await _checkpointEdge(
                edge.cursor,
                edge.node,
                transactions,
                options,
              ),
          ],
          present: page != null,
        );
      },
      live: (after, start, onOpen) => _client
          .subscribeOperation(
            _subscribeCheckpointsOperation,
            generated.Variables$Subscription$SubscribeCheckpoints(
              after: after,
              afterCheckpoint: _afterBound(start),
            ),
            onOpen: onOpen,
          )
          .asyncMap((response) async {
            final edge = _unwrap(response).checkpoints;
            return _checkpointEdge(
              edge.cursor,
              edge.node,
              transactions,
              options,
            );
          }),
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
    schema.Input$TransactionFilter graphqlFilter(BigInt? start, BigInt? end) =>
        schema.Input$TransactionFilter(
          sentAddress: resolved?.sender,
          affectedAddress: resolved?.affectedAddress,
          affectedObject: resolved?.affectedObject,
          function: resolved?.function,
          afterCheckpoint: _afterBound(start),
          beforeCheckpoint: end?.toInt(),
        );
    return _GraphQLStreamAdapter<TransactionResponse>(
      this,
      StreamFamily.transactions,
      filter: resolved?.toJson(),
      page: (scan) async {
        final data = await _streamData(
          _scanTransactionsOperation,
          _scanTransactionsVariables(
            graphqlFilter(scan.start, scan.end),
            include,
            first: scan.first,
            last: scan.last,
            after: scan.after,
            before: scan.before,
          ),
        );
        final page = data.transactions;
        // one at a time: each may read nested pages of its own
        final edges = <_StreamEdge<TransactionResponse>>[];
        for (final edge
            in page?.edges ??
                const <generated.Query$ScanTransactions$transactions$edges>[]) {
          edges.add(await _transactionEdge(edge.cursor, edge.node, include));
        }
        return _scanPage(
          'transactions',
          data.checkpoint?.sequenceNumber,
          page?.pageInfo,
          edges,
          present: page != null,
        );
      },
      live: (after, start, onOpen) => _client
          .subscribeOperation(
            _subscribeTransactionsOperation,
            generated.Variables$Subscription$SubscribeTransactions(
              filter: graphqlFilter(start, null),
              after: after,
              includeEffects: include?.effects,
              includeEvents: include?.events,
              includeBalanceChanges: include?.balanceChanges,
              includeEffectsJson:
                  include?.effects == true || include?.objectTypes == true
                  ? true
                  : null,
              includeBcs: include?.bcs == true || include?.transaction == true
                  ? true
                  : null,
              includeTransaction: include?.transaction,
            ),
            onOpen: onOpen,
          )
          .asyncMap((response) async {
            final edge = _unwrap(response).transactions;
            return edge.node == null
                ? _StreamEdge<TransactionResponse>.progress(edge.cursor)
                : await _transactionEdge(edge.cursor, edge.node!, include);
          }),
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
    schema.Input$EventFilter graphqlFilter(BigInt? start, BigInt? end) =>
        schema.Input$EventFilter(
          sender: resolved?.sender,
          module: resolved?.emitModule,
          type: resolved?.wireEventType,
          afterCheckpoint: _afterBound(start),
          beforeCheckpoint: end?.toInt(),
        );
    return _GraphQLStreamAdapter<Event>(
      this,
      StreamFamily.events,
      filter: resolved?.toJson(),
      page: (scan) async {
        final data = await _streamData(
          _scanEventsOperation,
          generated.Variables$Query$ScanEvents(
            filter: graphqlFilter(scan.start, scan.end),
            first: scan.first,
            last: scan.last,
            after: scan.after,
            before: scan.before,
          ),
        );
        final page = data.events;
        return _scanPage(
          'events',
          data.checkpoint?.sequenceNumber,
          page?.pageInfo,
          [
            for (final edge
                in page?.edges ??
                    const <generated.Query$ScanEvents$events$edges>[])
              _eventEdge(edge.cursor, edge.node),
          ],
          present: page != null,
        );
      },
      live: (after, start, onOpen) => _client
          .subscribeOperation(
            _subscribeEventsOperation,
            generated.Variables$Subscription$SubscribeEvents(
              filter: graphqlFilter(start, null),
              after: after,
            ),
            onOpen: onOpen,
          )
          .map((response) {
            final edge = _unwrap(response).events;
            return edge.node == null
                ? _StreamEdge<Event>.progress(edge.cursor)
                : _eventEdge(edge.cursor, edge.node!);
          }),
    );
  });

  static int? _afterBound(BigInt? start) =>
      start == null || start == BigInt.zero
      ? null
      : (start - BigInt.one).toInt();

  Future<T> _streamData<T, V>(
    GraphQLOperation<T, V> operation,
    V variables,
  ) async => _unwrap(await _client.execute(operation, variables));

  generated.Variables$Query$ScanTransactions _scanTransactionsVariables(
    schema.Input$TransactionFilter filter,
    TransactionIncludeOptions? include, {
    int? first,
    int? last,
    String? after,
    String? before,
  }) => generated.Variables$Query$ScanTransactions(
    filter: filter,
    first: first,
    last: last,
    after: after,
    before: before,
    includeEffects: include?.effects,
    includeEvents: include?.events,
    includeBalanceChanges: include?.balanceChanges,
    includeEffectsJson: include?.effects == true || include?.objectTypes == true
        ? true
        : null,
    includeBcs: include?.bcs == true || include?.transaction == true
        ? true
        : null,
    includeTransaction: include?.transaction,
  );

  Future<_StreamEdge<TransactionResponse>> _transactionEdge(
    String cursor,
    generated.Fragment$CoreTransactionFields node,
    TransactionIncludeOptions? include,
  ) async {
    if (node.effects?.status == null) {
      throw SuiStreamError(
        SuiStreamErrorCode.protocol,
        'Transaction ${node.digest} has no effects',
      );
    }
    final checkpoint = node.effects?.checkpoint?.sequenceNumber;
    return _StreamEdge(
      cursor,
      await _mapTransaction(node, include),
      checkpoint == null ? null : BigInt.from(checkpoint),
      node.digest,
    );
  }

  _StreamEdge<Event> _eventEdge(
    String cursor,
    generated.Fragment$CoreListedEvent node,
  ) {
    final checkpoint = node.transaction?.effects?.checkpoint?.sequenceNumber;
    final digest = node.transaction?.digest;
    if (digest == null) {
      throw const SuiStreamError(
        SuiStreamErrorCode.protocol,
        'Event has no transaction digest',
      );
    }
    return _StreamEdge(
      cursor,
      checkpoint == null ? null : _mapListedEvent(node),
      checkpoint == null ? null : BigInt.from(checkpoint),
      '$digest:${node.sequenceNumber}',
    );
  }

  /// A live checkpoint can arrive before the replica indexed its
  /// transactions: wait for the index, then read the same page again.
  Future<_StreamEdge<CheckpointResponse>> _checkpointEdge(
    String cursor,
    generated.Fragment$CoreCheckpointFields node,
    TransactionIncludeOptions? include,
    LedgerStreamOptions options,
  ) async {
    final checkpoint = _checkpoint(node, 'Checkpoint stream');
    final sequence = BigInt.from(node.sequenceNumber);
    if (include == null) return _StreamEdge(cursor, checkpoint, sequence);
    final transactions = <TransactionResponse>[];
    String? after;
    while (true) {
      final data = await _streamData(
        _scanTransactionsOperation,
        _scanTransactionsVariables(
          schema.Input$TransactionFilter(atCheckpoint: node.sequenceNumber),
          include,
          first: 50,
          after: after,
        ),
      );
      if ((data.checkpoint?.sequenceNumber ?? -1) < node.sequenceNumber) {
        await Future<void>.delayed(options.pollInterval);
        continue;
      }
      final page = data.transactions;
      if (page == null) {
        throw const SuiStreamError(
          SuiStreamErrorCode.protocol,
          'GraphQL transactions page is missing',
        );
      }
      for (final edge in page.edges) {
        transactions.add(await _mapTransaction(edge.node, include));
      }
      final more = page.pageInfo.hasNextPage && page.edges.isNotEmpty;
      if (!more) break;
      final next = page.pageInfo.endCursor;
      if (next == null || next == after) {
        throw const SuiStreamError(
          SuiStreamErrorCode.protocol,
          'GraphQL transactions pagination did not advance',
        );
      }
      after = next;
    }
    return _StreamEdge(
      cursor,
      CheckpointResponse(
        sequenceNumber: checkpoint.sequenceNumber,
        digest: checkpoint.digest,
        epoch: checkpoint.epoch,
        timestampMs: checkpoint.timestampMs,
        transactions: transactions,
      ),
      sequence,
    );
  }

  static _ScanPage<T> _scanPage<T>(
    String name,
    int? viewedAt,
    generated.Fragment$StreamPageInfo? pageInfo,
    List<_StreamEdge<T>> edges, {
    required bool present,
  }) {
    if (!present || pageInfo == null) {
      throw SuiStreamError(
        SuiStreamErrorCode.protocol,
        'GraphQL $name connection is missing',
      );
    }
    if (viewedAt == null) throw _notIndexedYet();
    return _ScanPage(BigInt.from(viewedAt), pageInfo, edges);
  }

  @override
  Future<String> getReferenceGasPrice() async {
    final data = await _client.executeData(
      _getEpochOperation,
      const GraphQLNoVariables(),
    );
    return data.epoch?.referenceGasPrice ?? '0';
  }

  @override
  Future<SystemState> getCurrentSystemState() async {
    final data = await _client.executeData(
      _getEpochOperation,
      const GraphQLNoVariables(),
    );
    final epoch = data.epoch;
    final start = epoch?.startTimestamp;
    return SystemState(
      epoch: epoch?.epochId.toString() ?? '0',
      referenceGasPrice: epoch?.referenceGasPrice ?? '0',
      epochStartTimestampMs: start == null
          ? null
          : DateTime.tryParse(start)?.millisecondsSinceEpoch.toString(),
    );
  }

  @override
  Future<ProtocolConfig> getProtocolConfig() async {
    final data = await _client.executeData(
      _getProtocolConfigOperation,
      const GraphQLNoVariables(),
    );
    final configs = data.protocolConfigs;
    return ProtocolConfig(
      protocolVersion: configs?.protocolVersion.toString() ?? '0',
      featureFlags: {
        for (final flag in configs?.featureFlags ?? []) flag.key: flag.value,
      },
      attributes: {
        for (final config in configs?.configs ?? []) config.key: config.value,
      },
    );
  }

  @override
  Future<Page<DynamicFieldEntry>> getDynamicFields(
    String parentId, {
    String? cursor,
    int? limit,
    bool includeValue = false,
  }) async {
    final data = await _client.executeData(
      _getDynamicFieldsOperation,
      generated.Variables$Query$GetDynamicFields(
        parentId: parentId,
        first: limit,
        after: cursor,
        includeValue: includeValue,
      ),
    );
    final connection = data.address?.dynamicFields;
    if (connection == null) throw StateError('Missing response data');
    return Page(
      data: [
        for (final node in connection.nodes)
          _mapDynamicField(node, includeValue),
      ],
      hasNextPage: connection.pageInfo.hasNextPage,
      nextCursor: connection.pageInfo.endCursor,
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

    final response = await _client.execute(
      _verifySignatureOperation,
      generated.Variables$Query$VerifySignature(
        message: base64Encode(resolved.message),
        signature: base64Encode(signatureBytes),
        intentScope: resolved.personal
            ? schema.Enum$IntentScope.PERSONAL_MESSAGE
            : schema.Enum$IntentScope.TRANSACTION_DATA,
        author: resolved.address,
        checkAddressAliases: checkAddressAliases,
      ),
    );

    // An invalid signature, a signer outside the alias set and undecodable
    // transaction bytes are bad user input on the field.
    final failure = response.errors
        .where(
          (error) =>
              error.path?.firstOrNull == 'verifySignature' &&
              error.extensions?['code'] == 'BAD_USER_INPUT',
        )
        .firstOrNull;
    if (failure != null) {
      return VerifySignatureResult(isValid: false, reason: failure.message);
    }
    if (response.errors.isNotEmpty) throw GraphQLException(response.errors);

    final success = response.data?.verifySignature?.success;
    if (success == null) {
      throw StateError('The node returned no signature verification verdict');
    }
    return success
        ? const VerifySignatureResult(isValid: true)
        : const VerifySignatureResult(
            isValid: false,
            reason: 'Signature is not valid',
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
    final data = await _client.executeData(
      _defaultNameServiceNameOperation,
      generated.Variables$Query$GetDefaultNameServiceName(address: address),
    );
    return data.address?.defaultNameRecord?.domain;
  }

  @override
  Future<String?> resolveNameServiceAddress(String name) async {
    final data = await _client.executeData(
      _resolveNameServiceAddressOperation,
      generated.Variables$Query$ResolveNameServiceAddress(name: name),
    );
    return data.address?.address;
  }

  @override
  Future<MoveFunction> getMoveFunction(
    String packageId,
    String moduleName,
    String functionName,
  ) async {
    final data = await _client.executeData(
      _getMoveFunctionOperation,
      generated.Variables$Query$GetMoveFunction(
        package: packageId,
        module: moduleName,
        function: functionName,
      ),
    );
    final fn = data.package?.module?.function;
    if (fn == null) {
      throw Exception(
        'Move function not found: $packageId::$moduleName::$functionName',
      );
    }
    return MoveFunction(
      name: fn.name,
      visibility: _mapVisibility(fn.visibility),
      isEntry: fn.isEntry ?? false,
      typeParameters:
          fn.typeParameters
              ?.map(
                (tp) => TypeParameter(
                  abilities: tp.constraints.map(_mapAbility).toList(),
                ),
              )
              .toList() ??
          const [],
      parameters: [
        for (final p in fn.parameters ?? const []) _parseSignature(p.signature),
      ],
      returnTypes: [
        for (final r in fn.$return ?? const []) _parseSignature(r.signature),
      ],
    );
  }

  /// `{ref: '&' | '&mut' | null, body: ...}`
  static NormalizedMoveType _parseSignature(Map<String, dynamic> signature) {
    final body = _parseSignatureBody(signature['body']);
    return switch (signature['ref']) {
      '&' => MoveTypeReference(body),
      '&mut' => MoveTypeMutableReference(body),
      _ => body,
    };
  }

  static NormalizedMoveType _parseSignatureBody(dynamic body) {
    if (body is String) {
      return MoveTypePrimitive(body[0].toUpperCase() + body.substring(1));
    }
    if (body is Map) {
      if (body.containsKey('vector')) {
        return MoveTypeVector(_parseSignatureBody(body['vector']));
      }
      if (body['datatype'] case final Map datatype) {
        return MoveTypeStruct(
          address: normalizeSuiAddress(datatype['package']),
          module: datatype['module'],
          name: datatype['type'],
          typeArguments: [
            for (final arg in datatype['typeParameters'] ?? const [])
              _parseSignatureBody(arg),
          ],
        );
      }
      if (body.containsKey('typeParameter')) {
        return MoveTypeParameter(body['typeParameter']);
      }
    }
    return const MoveTypePrimitive('Unknown');
  }

  @override
  Future<String> getChainIdentifier() => _client.getChainIdentifier();
}

const _retryReasons = {
  'INTERNAL_SERVER_ERROR': RetryReason.serverError,
  'REQUEST_TIMEOUT': RetryReason.serverError,
  // a reconnect gets a fresh server meter
  'RESOURCE_EXHAUSTED': RetryReason.rateLimited,
};

/// A stream response's data, or its errors thrown. They may clear on retry
/// only if each of them may.
T _unwrap<T>(TypedGraphQLResponse<T> response) {
  final errors = response.errors;
  if (errors.isNotEmpty) {
    final reasons = [
      for (final GraphQLError error in errors)
        _retryReasons['${error.extensions?['code']}'],
    ];
    throw GraphQLRequestException(
      errors.map((error) => error.message).join('\n'),
      reason: reasons.every((reason) => reason != null) ? reasons.first : null,
      cause: errors,
    );
  }
  return response.data ??
      (throw const SuiStreamError(
        SuiStreamErrorCode.protocol,
        'GraphQL response has no data',
      ));
}

GraphQLRequestException _notIndexedYet() => const GraphQLRequestException(
  'No checkpoint has been indexed yet',
  reason: RetryReason.unavailable,
);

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

/// An edge: an item at [checkpoint], or progress (a cursor, no item).
class _StreamEdge<T> {
  const _StreamEdge(this.cursor, [this.item, this.checkpoint, this.itemId])
    : progress = false;
  const _StreamEdge.progress(this.cursor)
    : progress = true,
      item = null,
      checkpoint = null,
      itemId = null;
  final bool progress;
  final String cursor;
  final T? item;
  final BigInt? checkpoint;
  final String? itemId;
}

class _ScanPage<T> {
  const _ScanPage(this.viewedAt, this.pageInfo, this.edges);

  /// The tip of the replica that answered.
  final BigInt viewedAt;
  final generated.Fragment$StreamPageInfo pageInfo;
  final List<_StreamEdge<T>> edges;
}

typedef _Scan = ({
  BigInt? start,
  BigInt? end,
  int? first,
  int? last,
  String? after,
  String? before,
});

/// A ledger stream over GraphQL: scan queries for pages, SSE subscriptions
/// that backfill from the resume point, then go live.
class _GraphQLStreamAdapter<T> extends LedgerStreamAdapter<T, T> {
  _GraphQLStreamAdapter(
    this._core,
    this.family, {
    required Object? filter,
    required this.page,
    required this.live,
  }) : _filter = filter;

  final GraphQLCoreClient _core;
  @override
  final StreamFamily family;
  final Object? _filter;
  final Future<_ScanPage<T>> Function(_Scan scan) page;
  final Stream<_StreamEdge<T>> Function(
    String? after,
    BigInt? start,
    void Function() onOpen,
  )
  live;

  /// The largest page the service returns.
  static const _pageSize = 50;

  @override
  String get transport => 'graphql';

  @override
  bool get liveFromTip => false;

  /// The service backfills only after a cursor or a checkpoint, so a
  /// subscription cannot start at genesis.
  @override
  bool canResume(StreamBound from) {
    final (:after, :start) = _resumePoint(from);
    return after != null || (start != null && start > BigInt.zero);
  }

  @override
  Future<({String chain, Object? filter, BigInt? indexedTip})>
  initialize() async {
    final state = await _chainTip();
    return (chain: state.chain, filter: _filter, indexedTip: state.tip);
  }

  @override
  Future<BigInt> indexedTip() async => (await _chainTip()).tip;

  Future<({String chain, BigInt tip})> _chainTip() async {
    final data = await _core._streamData(
      GraphQLCoreClient._ledgerStreamStateOperation,
      const GraphQLNoVariables(),
    );
    final checkpoint = data.checkpoint;
    if (checkpoint == null) throw _notIndexedYet();
    return (
      chain: data.chainIdentifier,
      tip: BigInt.from(checkpoint.sequenceNumber),
    );
  }

  @override
  Stream<StreamPageEvent<T>> fetchPage(StreamPageRequest request) async* {
    final descending = request.order == QueryOrder.descending;
    final result = await page((
      start: request.start,
      end: request.end,
      first: descending ? null : _pageSize,
      last: descending ? _pageSize : null,
      after: request.after == null ? null : utf8.decode(request.after!),
      before: request.before == null ? null : utf8.decode(request.before!),
    ));
    // a replica behind the high end of a descending read would skip what it
    // has not indexed yet
    if (descending &&
        request.end != null &&
        result.viewedAt < request.end! - BigInt.one) {
      yield const StreamPageEnd(more: false, notIndexed: true);
      return;
    }
    final edges = descending ? result.edges.reversed : result.edges;
    for (final edge in edges) {
      if (edge.item == null || edge.checkpoint == null) {
        throw SuiStreamError(
          SuiStreamErrorCode.protocol,
          '${family.name} page item has no checkpoint',
        );
      }
      yield StreamPageItem(_position(edge), edge.item);
    }
    final info = result.pageInfo;
    final more = descending ? info.hasPreviousPage : info.hasNextPage;
    final cursor = descending ? info.startCursor : info.endCursor;
    yield StreamPageEnd(
      more: more,
      cursor: cursor == null ? null : utf8.encode(cursor),
      covered: descending ? null : result.viewedAt,
    );
  }

  @override
  Stream<StreamLiveEvent<T>> subscribe(
    StreamBound? from,
    void Function() onOpen,
  ) {
    final (:after, :start) = _resumePoint(from);
    return live(after, start, onOpen).map((edge) {
      if (edge.progress) {
        return StreamLiveEvent<T>(
          StreamPosition.progress(utf8.encode(edge.cursor)),
        );
      }
      if (edge.item == null || edge.checkpoint == null) {
        throw SuiStreamError(
          SuiStreamErrorCode.protocol,
          'Live ${family.name} item has no checkpoint',
        );
      }
      return StreamLiveEvent(_position(edge), edge.item);
    });
  }

  StreamPosition _position(_StreamEdge<T> edge) =>
      family == StreamFamily.checkpoints
      ? StreamPosition.item(edge.checkpoint!)
      // its place in the checkpoint is not reported
      : StreamPosition.item(
          edge.checkpoint!,
          cursor: utf8.encode(edge.cursor),
          itemId: edge.itemId,
        );

  @override
  T mapItem(T item) => item;

  @override
  RetryReason? retryReason(Object error) =>
      error is GraphQLRequestException ? error.reason : null;
}

/// A position with a cursor resumes after it; one without, from the
/// checkpoint after it.
({String? after, BigInt? start}) _resumePoint(StreamBound? from) =>
    switch (from) {
      null => (after: null, start: null),
      CheckpointBound(:final checkpoint) => (after: null, start: checkpoint),
      PositionBound(:final position) when position.cursor != null => (
        after: utf8.decode(position.cursor!),
        start: null,
      ),
      PositionBound(:final position) => (
        after: null,
        start: position.kind == PositionKind.item
            ? position.checkpoint! + BigInt.one
            : position.checkpoint,
      ),
    };
