import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:bcs_dart/bcs.dart' show Bcs;
import 'package:sui_dart/bcs/sui_bcs.dart' show SuiBcs;
import 'package:sui_dart/core/ledger_stream.dart'
    show LedgerStreamOptions, StreamFrame;
import 'package:sui_dart/cryptography/intent.dart' show IntentScope;
import 'package:sui_dart/builder/transaction.dart'
    show Transaction, TransactionPlugin;
import 'package:sui_dart/grpc/types.dart';
import 'package:sui_dart/types/common.dart'
    show
        isValidSuiAddress,
        normalizeStructTag,
        normalizeStructTagString,
        normalizeSuiAddress,
        parseStructTag;
import 'package:sui_dart/types/sui_bcs.dart' show StructTag;
import 'package:sui_dart/utils/dynamic_field.dart'
    show deriveDynamicFieldId, deriveObjectId;

/// Transport-agnostic Sui client contract
///
/// gRPC is the default; only it supports [executeTransaction] (GraphQL throws
/// `UnsupportedError`). Use GraphQL for read-only workloads against an indexer.
abstract interface class SuiCoreClient {
  TransactionPlugin resolveTransactionPlugin();

  /// Move calls a transaction built with this client can't make. A build
  /// call's own `restrictedMoveCalls` takes precedence.
  List<String> get restrictedMoveCalls;

  /// Batched object reads: one entry per input id, in the same order.
  Future<List<ObjectResult>> getObjects(
    List<String> objectIds, {
    ObjectIncludeOptions? include,
  });

  /// Objects owned by [address], optionally filtered by move [type].
  Future<Page<ObjectData>> getOwnedObjects(
    String address, {
    String? type,
    String? cursor,
    int? limit,
    ObjectIncludeOptions? include,
  });

  /// Coin objects of [coinType] owned by [address].
  Future<Page<CoinData>> getCoins(
    String address, {
    String coinType = '0x2::sui::SUI',
    String? cursor,
    int? limit,
  });

  /// Aggregate balance of [coinType] for [address].
  Future<Balance> getBalance(
    String address, {
    String coinType = '0x2::sui::SUI',
  });

  /// Coin metadata for [coinType], or null when unregistered. Throws when the
  /// read fails.
  Future<CoinMetadata?> getCoinMetadata(String coinType);

  /// Aggregate balances for every coin type [address] holds, paged through to
  /// the full set.
  Future<List<Balance>> getAllBalances(String address);

  Future<TransactionResponse> getTransaction(
    String digest, {
    TransactionIncludeOptions? include,
  });

  Future<TransactionResponse> executeTransaction(
    Uint8List transactionBytes,
    List<String> signatures, {
    TransactionIncludeOptions? include,
  });

  /// Simulates [transactionBlock] without signing; results surface via
  /// effects, events, and command outputs.
  Future<TransactionResponse> simulateTransaction(
    Transaction transactionBlock, {
    TransactionIncludeOptions? include,
    bool? doGasSelection,
    bool? checksEnabled,
  });

  /// Ledger-ordered transactions, newest first when [order] is descending.
  /// [after] pages forward, [before] back; give only one, matching the order.
  Future<Page<TransactionResponse>> listTransactions({
    TransactionFilter? filter,
    String? after,
    String? before,
    QueryOrder? order,
    int? limit,
    int? startCheckpoint,
    int? endCheckpoint,
    TransactionIncludeOptions? include,
  });

  /// Paged like [listTransactions].
  Future<Page<Event>> listEvents({
    EventFilter? filter,
    String? after,
    String? before,
    QueryOrder? order,
    int? limit,
    int? startCheckpoint,
    int? endCheckpoint,
  });

  Future<Page<CheckpointResponse>> listCheckpoints({
    String? after,
    String? before,
    QueryOrder? order,
    int? limit,
    int? startCheckpoint,
    int? endCheckpoint,
  });

  /// Checkpoints in ledger order, resumable from any frame's `resumeToken`.
  /// Follows new checkpoints by default; see [LedgerStreamOptions].
  /// [transactions] also delivers each checkpoint's transactions.
  Stream<StreamFrame<CheckpointResponse>> streamCheckpoints({
    LedgerStreamOptions options = const LedgerStreamOptions(),
    TransactionIncludeOptions? transactions,
  });

  Stream<StreamFrame<TransactionResponse>> streamTransactions({
    LedgerStreamOptions options = const LedgerStreamOptions(),
    TransactionFilter? filter,
    TransactionIncludeOptions? include,
  });

  Stream<StreamFrame<Event>> streamEvents({
    LedgerStreamOptions options = const LedgerStreamOptions(),
    EventFilter? filter,
  });

  Future<String> getReferenceGasPrice();

  Future<SystemState> getCurrentSystemState();

  Future<ProtocolConfig> getProtocolConfig();

  /// [includeValue] also fetches each field's value BCS.
  Future<Page<DynamicFieldEntry>> getDynamicFields(
    String parentId, {
    String? cursor,
    int? limit,
    bool includeValue = false,
  });

  /// Verifies [signature] on the node for [address]. [personalMessage] is a
  /// `Uint8List` or a UTF-8 `String`. With [checkAddressAliases], throws when
  /// the node can't check aliases. Network errors throw.
  Future<VerifySignatureResult> verifySignature(
    String signature, {
    required String address,
    Object? personalMessage,
    Uint8List? transaction,
    bool checkAddressAliases = true,
  });

  /// [bytes] is the raw message for [IntentScope.personalMessage]. Accepts
  /// signatures from [address]'s aliases, as [verifySignature] does.
  @Deprecated('Use verifySignature')
  Future<VerifySignatureResult> verifyZkLoginSignature(
    Uint8List bytes,
    String signature, {
    required String address,
    IntentScope intentScope = IntentScope.transactionData,
  });

  Future<String?> defaultNameServiceName(String address);

  /// Null when the SuiNS name is unregistered or expired.
  Future<String?> resolveNameServiceAddress(String name);

  Future<MoveFunction> getMoveFunction(
    String packageId,
    String moduleName,
    String functionName,
  );

  Future<String> getChainIdentifier();
}

/// Used when a query gives no limit, so both transports ask for the same page.
const defaultQueryPageSize = 50;

class ResolvedPagination {
  final bool descending;
  final String? after;
  final String? before;
  final int limit;

  const ResolvedPagination({
    required this.descending,
    required this.limit,
    this.after,
    this.before,
  });
}

/// [end] is exclusive, so it may equal [start].
void validateCheckpointRange(int? start, int? end) {
  const maxSafe = 9007199254740991;
  for (final (name, value) in [
    ('startCheckpoint', start),
    ('endCheckpoint', end),
  ]) {
    if (value != null && (value < 0 || value > maxSafe)) {
      throw ArgumentError(
        'Invalid $name "$value": expected a non-negative integer',
      );
    }
  }
  if (start != null && end != null && end < start) {
    throw ArgumentError(
      '`endCheckpoint` must be greater than or equal to `startCheckpoint`',
    );
  }
}

/// [after] and [before] are exclusive bounds, whatever the order, and can be
/// combined. With only [before] the query reads descending.
ResolvedPagination resolvePagination({
  String? after,
  String? before,
  QueryOrder? order,
  int? limit,
}) {
  final descending = order != null
      ? order == QueryOrder.descending
      : before != null && after == null;

  return ResolvedPagination(
    descending: descending,
    after: after,
    before: before,
    limit: limit ?? defaultQueryPageSize,
  );
}

class ResolvedTransactionFilter {
  final String? sender;
  final String? affectedAddress;
  final String? affectedObject;

  /// `0x…`, `0x…::module`, or `0x…::module::function`.
  final String? function;

  const ResolvedTransactionFilter({
    this.sender,
    this.affectedAddress,
    this.affectedObject,
    this.function,
  });

  /// Set fields only; hashed into stream resume tokens.
  Map<String, String> toJson() => {
    'sender': ?sender,
    'affectedAddress': ?affectedAddress,
    'affectedObject': ?affectedObject,
    'function': ?function,
  };
}

ResolvedTransactionFilter resolveTransactionFilter(TransactionFilter filter) {
  _assertAtMostOne('A transaction', {
    'affectedAddress': filter.affectedAddress,
    'affectedObject': filter.affectedObject,
    'function': filter.function,
  });

  final function = filter.function;
  if (function != null) {
    final parts = function.split('::');
    if (parts.length > 3 || parts.any((part) => part.isEmpty)) {
      throw ArgumentError(
        'Invalid function filter "$function": expected "package", '
        '"package::module", or "package::module::function"',
      );
    }
  }

  return ResolvedTransactionFilter(
    sender: _address(filter.sender),
    affectedAddress: _address(filter.affectedAddress),
    affectedObject: _address(filter.affectedObject),
    function: function == null ? null : _packagePath(function),
  );
}

class ResolvedEventFilter {
  final String? sender;

  /// `0x…` or `0x…::module`.
  final String? emitModule;

  /// `0x…`, `0x…::module`, or a full type name.
  final String? eventType;

  const ResolvedEventFilter({this.sender, this.emitModule, this.eventType});

  /// [eventType] as sent: nodes reject a short address in a full type.
  String? get wireEventType {
    final type = eventType;
    return type == null || type.split('::').length <= 2
        ? type
        : normalizeStructTagString(type);
  }

  /// Set fields only; hashed into stream resume tokens.
  Map<String, String> toJson() => {
    'sender': ?sender,
    'emitModule': ?emitModule,
    'eventType': ?eventType,
  };
}

ResolvedEventFilter resolveEventFilter(EventFilter filter) {
  _assertAtMostOne('An event', {
    'emitModule': filter.emitModule,
    'eventType': filter.eventType,
  });

  final emitModule = filter.emitModule;
  if (emitModule != null) {
    final parts = emitModule.split('::');
    if (parts.length > 2 || parts.any((part) => part.isEmpty)) {
      throw ArgumentError(
        'Invalid emitModule filter "$emitModule": expected "package" or '
        '"package::module"',
      );
    }
  }

  final eventType = filter.eventType;
  if (eventType != null && eventType.split('::').any((part) => part.isEmpty)) {
    throw ArgumentError(
      'Invalid eventType filter "$eventType": expected "package", '
      '"package::module", or a fully qualified type name',
    );
  }

  return ResolvedEventFilter(
    sender: _address(filter.sender),
    emitModule: emitModule == null ? null : _packagePath(emitModule),
    // a full type goes unchanged: it is hashed into resume tokens
    eventType: eventType == null || eventType.split('::').length > 2
        ? eventType
        : _packagePath(eventType),
  );
}

String? _address(String? address) =>
    address == null ? null : normalizeSuiAddress(address);

String _packagePath(String path) {
  final [package, ...rest] = path.split('::');
  return [normalizeSuiAddress(package), ...rest].join('::');
}

void _assertAtMostOne(String subject, Map<String, String?> predicates) {
  final present = [
    for (final MapEntry(:key, :value) in predicates.entries)
      if (value != null) key,
  ];
  if (present.length > 1) {
    throw ArgumentError(
      '$subject filter may specify at most one of '
      '${predicates.keys.join(', ')} (got ${present.join(', ')})',
    );
  }
}

({bool personal, Uint8List message, String address}) resolveVerifySignature({
  required String address,
  Object? personalMessage,
  Uint8List? transaction,
}) {
  final normalized = normalizeSuiAddress(address);
  if (!isValidSuiAddress(normalized)) {
    throw ArgumentError('Invalid Sui address: $address');
  }
  if (transaction != null) {
    return (personal: false, message: transaction, address: normalized);
  }
  final message = switch (personalMessage) {
    final Uint8List bytes => bytes,
    final String text => utf8.encode(text),
    _ => throw ArgumentError(
      'Pass the signed `personalMessage` or `transaction` to verify a '
      'signature',
    ),
  };
  return (personal: true, message: message, address: normalized);
}

/// The bytes of a base64 signature, or null when it isn't valid base64.
/// Accepts what `atob` accepts: whitespace and missing padding.
Uint8List? decodeSignature(String signature) {
  final compact = signature.replaceAll(RegExp(r'[\t\n\f\r ]'), '');
  if (compact.length % 4 == 1 ||
      !RegExp(r'^[A-Za-z0-9+/]*={0,2}$').hasMatch(compact)) {
    return null;
  }
  try {
    return base64Decode(compact.padRight((compact.length + 3) ~/ 4 * 4, '='));
  } on FormatException {
    return null;
  }
}

class AddressAliases {
  final String address;

  /// False when the address never enabled aliases: then [aliases] is only
  /// [address].
  final bool enabled;
  final List<String> aliases;

  /// The `0x2::address_alias::AddressAliases` object id.
  final String objectId;

  const AddressAliases({
    required this.address,
    required this.enabled,
    required this.aliases,
    required this.objectId,
  });
}

final _addressAliasesBcs = Bcs.struct('AddressAliases', {
  'id': SuiBcs.Address,
  'aliases': Bcs.struct('VecSet<address>', {
    'contents': Bcs.vector(SuiBcs.Address),
  }),
});

extension AddressAliasLookup on SuiCoreClient {
  Future<AddressAliases> getAddressAliases(String address) async {
    final normalized = normalizeSuiAddress(address);
    final objectId = deriveObjectId(
      parentObjectId: '0xa',
      typeTag: '0x2::address_alias::AliasKey',
      key: SuiBcs.Address.serialize(normalized).toBytes(),
    );
    final [object] = await getObjects([
      objectId,
    ], include: const ObjectIncludeOptions(content: true));

    return switch (object) {
      ObjectError(reason: ObjectErrorReason.notFound) => AddressAliases(
        address: normalized,
        enabled: false,
        aliases: [normalized],
        objectId: objectId,
      ),
      ObjectError() => throw object,
      ObjectSuccess(:final data) => AddressAliases(
        address: normalized,
        enabled: true,
        aliases: List<String>.from(
          _addressAliasesBcs.parse(data.content!)['aliases']['contents'],
        ),
        objectId: objectId,
      ),
    };
  }
}

extension DynamicFieldLookup on SuiCoreClient {
  /// Throws the lookup's [ObjectError] when the field does not exist. For a
  /// dynamic object field, wrap the name type in
  /// `0x2::dynamic_object_field::Wrapper<…>`.
  Future<DynamicField> getDynamicField(
    String parentId,
    DynamicFieldName name,
  ) async {
    final nameBcs = name.bcs ?? (throw ArgumentError('name.bcs is required'));
    final fieldId = deriveDynamicFieldId(
      parentObjectId: parentId,
      keyTypeTag: name.type ?? (throw ArgumentError('name.type is required')),
      keyBcs: nameBcs,
    );
    final [object] = await getObjects(
      [fieldId],
      include: const ObjectIncludeOptions(
        content: true,
        previousTransaction: true,
      ),
    );
    final data = switch (object) {
      ObjectSuccess(:final data) => data,
      ObjectError() => throw object,
    };

    final fieldType = parseStructTag(data.type);
    final nameParam = fieldType.typeParams[0];
    final isObject =
        nameParam is StructTag &&
        nameParam.module == 'dynamic_object_field' &&
        nameParam.name == 'Wrapper';
    String typeString(dynamic tag) =>
        tag is String ? tag : normalizeStructTag(tag as StructTag);
    final valueType = typeString(fieldType.typeParams[1]);
    final content =
        data.content ?? (throw StateError('Field content is missing'));
    final valueBcs = Uint8List.sublistView(content, 32 + nameBcs.length);
    return DynamicField(
      kind: isObject ? 'DynamicObject' : 'DynamicField',
      fieldId: data.objectId,
      type: data.type,
      name: DynamicFieldName(type: typeString(nameParam), bcs: nameBcs),
      valueType: valueType,
      value: DynamicFieldValue(type: valueType, bcs: valueBcs),
      childId: isObject ? SuiBcs.Address.parse(valueBcs) : null,
      version: data.version,
      digest: data.digest,
      previousTransaction: data.previousTransaction,
    );
  }
}

extension WaitForTransaction on SuiCoreClient {
  /// Throws [TimeoutException] after [timeout]. [pollSchedule] is offsets from
  /// the start, then repeats its last gap.
  Future<TransactionResponse> waitForTransaction(
    String digest, {
    Duration timeout = const Duration(seconds: 60),
    List<Duration> pollSchedule = const [
      Duration.zero,
      Duration(milliseconds: 300),
      Duration(milliseconds: 600),
      Duration(milliseconds: 1500),
      Duration(milliseconds: 3500),
    ],
    TransactionIncludeOptions? include,
  }) async {
    final started = DateTime.now();
    final deadline = started.add(timeout);
    final gap = pollSchedule.isEmpty
        ? Duration.zero
        : pollSchedule.last -
              (pollSchedule.length > 1
                  ? pollSchedule[pollSchedule.length - 2]
                  : Duration.zero);
    final lastGap = gap > Duration.zero ? gap : const Duration(seconds: 2);

    for (var i = 0; ; i++) {
      final now = DateTime.now();
      final next = i < pollSchedule.length
          ? started.add(pollSchedule[i])
          : now.add(lastGap);
      if (!next.isBefore(deadline)) {
        await Future<void>.delayed(deadline.difference(now));
        break;
      }
      if (next.isAfter(now)) await Future<void>.delayed(next.difference(now));
      try {
        // a hung call must not outlive the deadline
        return await getTransaction(
          digest,
          include: include,
        ).timeout(deadline.difference(DateTime.now()));
      } catch (_) {
        // not indexed yet or transient: retry
      }
    }
    throw TimeoutException('Transaction $digest not found', timeout);
  }
}
