import 'dart:convert';
import 'dart:typed_data';

import 'package:bcs_dart/bcs.dart';
import 'package:grpc/grpc.dart';

import 'package:sui_dart/cryptography/intent.dart' show IntentScope;
import 'package:sui_dart/grpc/generated/sui/rpc/v2/ledger_service.pbgrpc.dart';
import 'package:sui_dart/grpc/generated/sui/rpc/v2/move_package_service.pbgrpc.dart';
import 'package:sui_dart/grpc/generated/sui/rpc/v2/name_service.pbgrpc.dart';
import 'package:sui_dart/grpc/generated/sui/rpc/v2/signature_verification_service.pbgrpc.dart';
import 'package:sui_dart/grpc/generated/sui/rpc/v2/state_service.pbgrpc.dart'
    hide Balance, CoinMetadata, DynamicField;
import 'package:sui_dart/grpc/generated/sui/rpc/v2/subscription_service.pbgrpc.dart';
import 'package:sui_dart/grpc/generated/sui/rpc/v2/transaction_execution_service.pbgrpc.dart';
import 'package:sui_dart/grpc/generated/sui/forking/v1alpha/forking_service.pbgrpc.dart';

import 'package:sui_dart/sui.dart' as sui_dart;

import 'grpc_core_client.dart';
import 'types.dart';

export 'grpc_core_client.dart' show GrpcCoreClient;
export 'types.dart';

class SuiGrpcClientOptions {
  final String baseUrl;
  final int port;
  final ClientChannel? customChannel;

  /// Call paths a transaction built with this client can't call. Defaults to
  /// [sui_dart.DEFAULT_RESTRICTED_MOVE_CALLS]; `[]` allows all.
  final List<String>? restrictedMoveCalls;

  SuiGrpcClientOptions({
    required this.baseUrl,
    this.customChannel,
    required this.port,
    this.restrictedMoveCalls,
  });
}

class SuiGrpcClient {
  late final ClientChannel _channel;
  late final GrpcCoreClient core;

  late final TransactionExecutionServiceClient transactionExecutionService;
  late final LedgerServiceClient ledgerService;
  late final StateServiceClient stateService;
  late final SubscriptionServiceClient subscriptionService;
  late final MovePackageServiceClient movePackageService;
  late final SignatureVerificationServiceClient signatureVerificationService;
  late final NameServiceClient nameService;

  /// Admin-only service on `sui-fork` instances.
  late final ForkingServiceClient forkingService;

  late final List<String> restrictedMoveCalls;

  SuiGrpcClient(SuiGrpcClientOptions options) {
    restrictedMoveCalls = List.unmodifiable(
      options.restrictedMoveCalls ?? sui_dart.DEFAULT_RESTRICTED_MOVE_CALLS,
    );
    sui_dart.validateRestrictedMoveCalls(restrictedMoveCalls);
    _channel =
        options.customChannel ??
        ClientChannel(
          options.baseUrl,
          port: options.port,
          options: ChannelOptions(credentials: ChannelCredentials.secure()),
        );

    // Per-call metadata still overrides it.
    final callOptions = CallOptions(
      metadata: {
        sui_dart.CLIENT_PROTOCOL_VERSION_HEADER:
            '${sui_dart.MAX_PROTOCOL_VERSION}',
      },
    );

    transactionExecutionService = TransactionExecutionServiceClient(
      _channel,
      options: callOptions,
    );
    ledgerService = LedgerServiceClient(_channel, options: callOptions);
    stateService = StateServiceClient(_channel, options: callOptions);
    subscriptionService = SubscriptionServiceClient(
      _channel,
      options: callOptions,
    );
    movePackageService = MovePackageServiceClient(
      _channel,
      options: callOptions,
    );
    signatureVerificationService = SignatureVerificationServiceClient(
      _channel,
      options: callOptions,
    );
    nameService = NameServiceClient(_channel, options: callOptions);
    forkingService = ForkingServiceClient(_channel, options: callOptions);

    core = GrpcCoreClient(this);
  }

  Future<List<ObjectResult>> getObjects(
    List<String> ids, {
    ObjectIncludeOptions? include,
  }) {
    return core.getObjects(ids, include: include);
  }

  /// Derives the field UID from [parentId] + the encoded name and fetches it
  /// (`null` if absent).
  Future<ObjectData?> getDynamicFieldObject(
    String parentId,
    String nameType,
    dynamic nameValue, {
    ObjectIncludeOptions? include,
  }) async {
    final keyBcs = _encodeDynamicFieldName(nameType, nameValue);
    if (keyBcs == null) return null;

    final fieldId = sui_dart.deriveDynamicFieldId(
      parentObjectId: parentId,
      keyTypeTag: nameType,
      keyBcs: keyBcs,
    );

    final objects = await getObjects([
      fieldId,
    ], include: include ?? const ObjectIncludeOptions(json: true));
    if (objects.isNotEmpty && objects.first is ObjectSuccess) {
      return (objects.first as ObjectSuccess).data;
    }
    return null;
  }

  Future<Page<ObjectData>> getOwnedObjects(
    String owner, {
    String? objectType,
    String? cursor,
    int? limit,
    ObjectIncludeOptions? include,
  }) {
    return core.getOwnedObjects(
      owner,
      type: objectType,
      cursor: cursor,
      limit: limit,
      include: include,
    );
  }

  Future<Page<CoinData>> getCoins(
    String owner, {
    String coinType = '0x2::sui::SUI',
    String? cursor,
    int? limit,
  }) {
    return core.getCoins(
      owner,
      coinType: coinType,
      cursor: cursor,
      limit: limit,
    );
  }

  Future<Balance> getBalance(
    String owner, {
    String coinType = '0x2::sui::SUI',
  }) {
    return core.getBalance(owner, coinType: coinType);
  }

  Future<List<Balance>> getAllBalances(String owner) {
    return core.getAllBalances(owner);
  }

  Future<CoinMetadata?> getCoinMetadata(String coinType) {
    return core.getCoinMetadata(coinType);
  }

  Future<TransactionResponse> getTransaction(
    String digest, {
    TransactionIncludeOptions? include,
  }) {
    return core.getTransaction(digest, include: include);
  }

  Future<TransactionResponse> executeTransaction(
    Uint8List transactionBytes,
    List<String> signatures, {
    TransactionIncludeOptions? include,
  }) {
    return core.executeTransaction(
      transactionBytes,
      signatures,
      include: include,
    );
  }

  Future<TransactionResponse> simulateTransaction(
    sui_dart.Transaction transactionBlock, {
    TransactionIncludeOptions? include,
    bool? doGasSelection,
    bool? checksEnabled,
  }) {
    return core.simulateTransaction(
      transactionBlock,
      include: include,
      doGasSelection: doGasSelection,
      checksEnabled: checksEnabled,
    );
  }

  Future<Page<TransactionResponse>> listTransactions({
    TransactionFilter? filter,
    String? after,
    String? before,
    QueryOrder? order,
    int? limit,
    int? startCheckpoint,
    int? endCheckpoint,
    TransactionIncludeOptions? include,
  }) {
    return core.listTransactions(
      filter: filter,
      after: after,
      before: before,
      order: order,
      limit: limit,
      startCheckpoint: startCheckpoint,
      endCheckpoint: endCheckpoint,
      include: include,
    );
  }

  Stream<TransactionResponse> subscribeTransactions({
    TransactionFilter? filter,
    TransactionIncludeOptions? include,
  }) => core.subscribeTransactions(filter: filter, include: include);

  Stream<CheckpointResponse> subscribeCheckpoints({
    TransactionFilter? filter,
    TransactionIncludeOptions? transactions,
  }) => core.subscribeCheckpoints(filter: filter, transactions: transactions);

  Stream<Event> subscribeEvents({EventFilter? filter}) =>
      core.subscribeEvents(filter: filter);

  Future<Page<Event>> listEvents({
    EventFilter? filter,
    String? after,
    String? before,
    QueryOrder? order,
    int? limit,
    int? startCheckpoint,
    int? endCheckpoint,
  }) {
    return core.listEvents(
      filter: filter,
      after: after,
      before: before,
      order: order,
      limit: limit,
      startCheckpoint: startCheckpoint,
      endCheckpoint: endCheckpoint,
    );
  }

  Future<Page<CheckpointResponse>> listCheckpoints({
    String? after,
    String? before,
    QueryOrder? order,
    int? limit,
    int? startCheckpoint,
    int? endCheckpoint,
  }) {
    return core.listCheckpoints(
      after: after,
      before: before,
      order: order,
      limit: limit,
      startCheckpoint: startCheckpoint,
      endCheckpoint: endCheckpoint,
    );
  }

  Stream<sui_dart.StreamFrame<CheckpointResponse>> streamCheckpoints({
    sui_dart.LedgerStreamOptions options = const sui_dart.LedgerStreamOptions(),
    TransactionIncludeOptions? transactions,
  }) => core.streamCheckpoints(options: options, transactions: transactions);

  Stream<sui_dart.StreamFrame<TransactionResponse>> streamTransactions({
    sui_dart.LedgerStreamOptions options = const sui_dart.LedgerStreamOptions(),
    TransactionFilter? filter,
    TransactionIncludeOptions? include,
  }) => core.streamTransactions(
    options: options,
    filter: filter,
    include: include,
  );

  Stream<sui_dart.StreamFrame<Event>> streamEvents({
    sui_dart.LedgerStreamOptions options = const sui_dart.LedgerStreamOptions(),
    EventFilter? filter,
  }) => core.streamEvents(options: options, filter: filter);

  Future<DynamicField> getDynamicField(
    String parentId,
    DynamicFieldName name,
  ) => core.getDynamicField(parentId, name);

  Future<String> getReferenceGasPrice() {
    return core.getReferenceGasPrice();
  }

  Future<SystemState> getCurrentSystemState() {
    return core.getCurrentSystemState();
  }

  Future<ProtocolConfig> getProtocolConfig() {
    return core.getProtocolConfig();
  }

  Future<Page<DynamicFieldEntry>> getDynamicFields(
    String parentId, {
    String? cursor,
    int? limit,
    bool includeValue = false,
  }) {
    return core.getDynamicFields(
      parentId,
      cursor: cursor,
      limit: limit,
      includeValue: includeValue,
    );
  }

  Future<VerifySignatureResult> verifySignature(
    String signature, {
    required String address,
    Object? personalMessage,
    Uint8List? transaction,
    bool checkAddressAliases = true,
  }) {
    return core.verifySignature(
      signature,
      address: address,
      personalMessage: personalMessage,
      transaction: transaction,
      checkAddressAliases: checkAddressAliases,
    );
  }

  Future<sui_dart.AddressAliases> getAddressAliases(String address) {
    return core.getAddressAliases(address);
  }

  @Deprecated('Use verifySignature')
  Future<VerifySignatureResult> verifyZkLoginSignature(
    Uint8List bytes,
    String signature, {
    required String address,
    IntentScope intentScope = IntentScope.transactionData,
  }) {
    // ignore: deprecated_member_use_from_same_package
    return core.verifyZkLoginSignature(
      bytes,
      signature,
      address: address,
      intentScope: intentScope,
    );
  }

  Future<String?> defaultNameServiceName(String address) {
    return core.defaultNameServiceName(address);
  }

  Future<String?> resolveNameServiceAddress(String name) {
    return core.resolveNameServiceAddress(name);
  }

  Future<MoveFunction> getMoveFunction(
    String packageId,
    String moduleName,
    String functionName,
  ) {
    return core.getMoveFunction(packageId, moduleName, functionName);
  }

  Future<String> getChainIdentifier() {
    return core.getChainIdentifier();
  }

  Future<void> shutdown() async {
    await _channel.shutdown();
  }
}

/// BCS-encodes a dynamic-field name (address/ID, integers, `vector<u8>`,
/// or a single-field wrapper struct). Null if it can't be encoded.
Uint8List? _encodeDynamicFieldName(String nameType, dynamic nameValue) {
  if (nameValue == null) return null;
  try {
    final t = nameType.trim();
    final tl = t.toLowerCase();

    // 32-byte address keys, incl. TypedID<T>.
    if (tl == 'address' ||
        tl.endsWith('::object::id') ||
        tl.contains('::typed_id::typedid')) {
      if (nameValue is! String) return null;
      return Bcs.bytes(sui_dart.SUI_ADDRESS_LENGTH)
          .serialize(
            Uint8List.fromList(
              fromHEX(sui_dart.normalizeSuiAddress(nameValue)),
            ),
          )
          .toBytes();
    }

    if (t == 'u8') return Bcs.u8().serialize(nameValue as int).toBytes();
    if (t == 'u16') return Bcs.u16().serialize(nameValue as int).toBytes();
    if (t == 'u32') return Bcs.u32().serialize(nameValue as int).toBytes();
    if (t == 'u64') return Bcs.u64().serialize(nameValue).toBytes();
    if (t == 'u128') return Bcs.u128().serialize(nameValue).toBytes();
    if (t == 'u256') return Bcs.u256().serialize(nameValue).toBytes();

    if (t == 'vector<u8>') {
      List<int> bytes;
      if (nameValue is String) {
        bytes = utf8.encode(nameValue);
      } else if (nameValue is List<int>) {
        bytes = nameValue;
      } else if (nameValue is List) {
        bytes = nameValue.cast<int>();
      } else {
        return null;
      }
      return Bcs.vector(Bcs.u8()).serialize(bytes).toBytes();
    }

    // Single-bool wrapper struct.
    if (nameValue is Map && nameValue['dummy_field'] is bool) {
      return Bcs.boolean()
          .serialize(nameValue['dummy_field'] as bool)
          .toBytes();
    }

    // Single-bytes wrapper struct.
    if (nameValue is Map && nameValue['bytes'] is List) {
      return Bcs.vector(
        Bcs.u8(),
      ).serialize((nameValue['bytes'] as List).cast<int>()).toBytes();
    }

    // String fallback: ascii/string::String, TypeName, or similar.
    final s = nameValue is String
        ? nameValue
        : (nameValue is Map ? (nameValue['name'] ?? nameValue['bytes']) : null);
    if (s is String) {
      return Bcs.vector(Bcs.u8()).serialize(utf8.encode(s)).toBytes();
    }
  } catch (_) {
    return null;
  }
  return null;
}
