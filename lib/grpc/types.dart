import 'dart:typed_data';

import 'package:sui_dart/builder/transaction_block_data.dart'
    show LedgerTransactionData;
import 'package:sui_dart/types/common.dart' show normalizeStructTagString;
import 'package:sui_dart/utils/error.dart' show SuiClientError;

class ObjectIncludeOptions {
  final bool content;
  final bool previousTransaction;
  final bool objectBcs;
  final bool json;
  final bool display;

  const ObjectIncludeOptions({
    this.content = false,
    this.previousTransaction = false,
    this.objectBcs = false,
    this.json = false,
    this.display = false,
  });
}

class TransactionIncludeOptions {
  final bool transaction;
  final bool effects;
  final bool events;
  final bool balanceChanges;
  final bool objectTypes;
  final bool bcs;
  final bool commandResults;

  const TransactionIncludeOptions({
    this.transaction = false,
    this.effects = false,
    this.events = false,
    this.balanceChanges = false,
    this.objectTypes = false,
    this.bcs = false,
    this.commandResults = false,
  });
}

class Page<T> {
  final List<T> data;
  final bool hasNextPage;
  final String? nextCursor;

  /// For reading back from this page. Only the ledger queries report one.
  final String? startCursor;

  const Page({
    required this.data,
    required this.hasNextPage,
    this.nextCursor,
    this.startCursor,
  });
}

enum QueryOrder { ascending, descending }

/// Narrows [SuiCoreClient.listTransactions]. Predicates are ANDed: [sender]
/// combines with at most one of [affectedAddress], [affectedObject] and
/// [function]. An empty filter matches every transaction.
class TransactionFilter {
  final String? sender;

  /// Sent or paid gas by this address, or changed objects it owned before or
  /// owns after, or its address balance.
  final String? affectedAddress;

  final String? affectedObject;

  /// `package`, `package::module`, or `package::module::function`.
  final String? function;

  const TransactionFilter({
    this.sender,
    this.affectedAddress,
    this.affectedObject,
    this.function,
  });
}

/// Narrows [SuiCoreClient.listEvents]. Predicates are ANDed: [sender]
/// combines with at most one of [emitModule] and [eventType].
class EventFilter {
  /// The sender of the emitting transaction.
  final String? sender;

  /// `package` or `package::module`.
  final String? emitModule;

  /// `package`, `package::module` or a type name. A generic type without type
  /// arguments matches every instantiation.
  final String? eventType;

  const EventFilter({this.sender, this.emitModule, this.eventType});
}

sealed class Owner {
  const Owner();
}

class AddressOwner extends Owner {
  final String address;
  const AddressOwner(this.address);
}

class ObjectOwner extends Owner {
  final String address;
  const ObjectOwner(this.address);
}

class SharedOwner extends Owner {
  final String initialSharedVersion;
  const SharedOwner(this.initialSharedVersion);
}

class ImmutableOwner extends Owner {
  const ImmutableOwner();
}

class ConsensusAddressOwner extends Owner {
  final String address;
  final String startVersion;
  const ConsensusAddressOwner({
    required this.address,
    required this.startVersion,
  });
}

class UnknownOwner extends Owner {
  const UnknownOwner();
}

sealed class ObjectResult {
  const ObjectResult();
}

class ObjectSuccess extends ObjectResult {
  final ObjectData data;
  const ObjectSuccess(this.data);
}

/// Switch on this rather than [ObjectError.code]: it is transport-neutral.
enum ObjectErrorReason { notFound, deleted, unknown }

class ObjectError extends ObjectResult {
  final String error;

  /// The transport's own code. A missing object reports `notExists` on every
  /// transport; other gRPC statuses use the status name, e.g. `INTERNAL`.
  final String code;
  final ObjectErrorReason reason;

  /// The requested object id, when the lookup identifies one.
  final String? objectId;

  final Object? cause;

  const ObjectError(
    this.error, {
    this.code = 'unknown',
    this.reason = ObjectErrorReason.unknown,
    this.objectId,
    this.cause,
  });

  @override
  String toString() => 'ObjectError($code): $error';
}

enum TransactionErrorReason { notFound }

/// Thrown by `getTransaction` when the digest is unknown.
class TransactionError extends SuiClientError {
  final TransactionErrorReason reason;
  final String digest;

  TransactionError(this.reason, this.digest, {super.cause})
    : super(switch (reason) {
        TransactionErrorReason.notFound => 'Transaction $digest not found',
      });
}

class ObjectData {
  final String objectId;
  final String version;
  final String digest;
  final Owner owner;
  final String type;
  final Uint8List? content;
  final String? previousTransaction;
  final Uint8List? objectBcs;
  final Map<String, dynamic>? json;

  /// Rendered Sui Display (`name`, `image_url`, …). Null unless the object's
  /// type has a Display template and [ObjectIncludeOptions.display] was set.
  final Map<String, dynamic>? display;

  const ObjectData({
    required this.objectId,
    required this.version,
    required this.digest,
    required this.owner,
    required this.type,
    this.content,
    this.previousTransaction,
    this.objectBcs,
    this.json,
    this.display,
  });
}

class CoinData {
  final String objectId;
  final String version;
  final String digest;
  final Owner owner;
  final String type;
  final String balance;

  const CoinData({
    required this.objectId,
    required this.version,
    required this.digest,
    required this.owner,
    required this.type,
    required this.balance,
  });
}

class Balance {
  final String coinType;

  /// [addressBalance] plus [coinBalance].
  final String balance;

  /// Held as `Coin<T>` objects.
  final String coinBalance;

  /// Held in the address's own `Balance<T>`, spendable only through a
  /// funds-withdrawal input.
  final String addressBalance;

  const Balance({
    required this.coinType,
    required this.balance,
    required this.coinBalance,
    required this.addressBalance,
  });
}

class CoinMetadata {
  final String id;
  final int decimals;
  final String name;
  final String symbol;
  final String description;
  final String? iconUrl;

  const CoinMetadata({
    required this.id,
    required this.decimals,
    required this.name,
    required this.symbol,
    required this.description,
    this.iconUrl,
  });
}

class TransactionResponse {
  final String digest;

  /// `0x0` for system transactions.
  final String sender;
  final List<String> signatures;
  final String? epoch;
  final ExecutionStatus status;

  /// Set when asked for.
  final LedgerTransactionData? transaction;
  final TransactionEffects? effects;
  final List<Event>? events;
  final List<BalanceChange>? balanceChanges;
  final Map<String, String>? objectTypes;
  final Uint8List? bcs;
  final String? checkpoint;
  final String? timestampMs;
  final List<CommandResult>? commandResults;

  /// Simulate only: the node mocked the gas coin (no gas payment given).
  final bool? gasPaymentMocked;

  const TransactionResponse({
    required this.digest,
    this.sender =
        '0x0000000000000000000000000000000000000000000000000000000000000000',
    this.signatures = const [],
    this.epoch,
    this.status = const ExecutionStatus(success: true),
    this.transaction,
    this.effects,
    this.events,
    this.balanceChanges,
    this.objectTypes,
    this.bcs,
    this.checkpoint,
    this.timestampMs,
    this.commandResults,
    this.gasPaymentMocked,
  });

  TransactionResponse copyWith({
    String? digest,
    String? sender,
    List<String>? signatures,
    String? epoch,
    ExecutionStatus? status,
    LedgerTransactionData? transaction,
    TransactionEffects? effects,
    List<Event>? events,
    List<BalanceChange>? balanceChanges,
    Map<String, String>? objectTypes,
    Uint8List? bcs,
    String? checkpoint,
    String? timestampMs,
    List<CommandResult>? commandResults,
    bool? gasPaymentMocked,
  }) {
    return TransactionResponse(
      digest: digest ?? this.digest,
      sender: sender ?? this.sender,
      signatures: signatures ?? this.signatures,
      epoch: epoch ?? this.epoch,
      status: status ?? this.status,
      transaction: transaction ?? this.transaction,
      effects: effects ?? this.effects,
      events: events ?? this.events,
      balanceChanges: balanceChanges ?? this.balanceChanges,
      objectTypes: objectTypes ?? this.objectTypes,
      bcs: bcs ?? this.bcs,
      checkpoint: checkpoint ?? this.checkpoint,
      timestampMs: timestampMs ?? this.timestampMs,
      commandResults: commandResults ?? this.commandResults,
      gasPaymentMocked: gasPaymentMocked ?? this.gasPaymentMocked,
    );
  }
}

class TransactionEffects {
  final Uint8List? bcs;
  final int? version;
  final String? transactionDigest;
  final String? lamportVersion;
  final ExecutionStatus? status;
  final GasUsed? gasUsed;
  final GasObject? gasObject;
  final List<String>? dependencies;
  final List<ChangedObject>? changedObjects;
  final List<UnchangedConsensusObject>? unchangedConsensusObjects;
  final String? eventsDigest;
  final String? auxiliaryDataDigest;

  const TransactionEffects({
    this.bcs,
    this.version,
    this.transactionDigest,
    this.lamportVersion,
    this.status,
    this.gasUsed,
    this.gasObject,
    this.dependencies,
    this.changedObjects,
    this.unchangedConsensusObjects,
    this.eventsDigest,
    this.auxiliaryDataDigest,
  });
}

class ExecutionStatus {
  final bool success;
  final ExecutionError? error;

  const ExecutionStatus({required this.success, this.error});

  /// A failure without a reported error reads as [transactionFailed].
  const ExecutionStatus.of(bool success, ExecutionError? error)
    : this(
        success: success,
        error: success ? null : error ?? transactionFailed,
      );

  static const transactionFailed = ExecutionError(
    message: 'Transaction failed',
    kind: 'Unknown',
  );
}

class GasUsed {
  final String computationCost;
  final String storageCost;
  final String storageRebate;
  final String nonRefundableStorageFee;

  const GasUsed({
    required this.computationCost,
    required this.storageCost,
    required this.storageRebate,
    required this.nonRefundableStorageFee,
  });
}

class GasObject {
  final String objectId;
  final String? inputState;
  final String? outputState;

  const GasObject({required this.objectId, this.inputState, this.outputState});
}

class ExecutionError {
  final String message;
  final String kind;
  final int? command;
  final ExecutionErrorDetail? detail;

  const ExecutionError({
    required this.message,
    required this.kind,
    this.command,
    this.detail,
  });
}

sealed class ExecutionErrorDetail {
  const ExecutionErrorDetail();
}

class AbortDetail extends ExecutionErrorDetail {
  final MoveAbort abort;
  const AbortDetail(this.abort);
}

class SizeErrorDetail extends ExecutionErrorDetail {
  final String size;
  final String maxSize;
  const SizeErrorDetail({required this.size, required this.maxSize});
}

class CommandArgumentErrorDetail extends ExecutionErrorDetail {
  final int argument;
  final String kind;
  const CommandArgumentErrorDetail({
    required this.argument,
    required this.kind,
  });
}

class TypeArgumentErrorDetail extends ExecutionErrorDetail {
  final int typeArgument;
  final String kind;
  const TypeArgumentErrorDetail({
    required this.typeArgument,
    required this.kind,
  });
}

class PackageUpgradeErrorDetail extends ExecutionErrorDetail {
  final String kind;
  final String packageId;
  final String? digest;
  const PackageUpgradeErrorDetail({
    required this.kind,
    required this.packageId,
    this.digest,
  });
}

class IndexErrorDetail extends ExecutionErrorDetail {
  final int index;
  final int subresult;
  const IndexErrorDetail({required this.index, required this.subresult});
}

class ObjectIdErrorDetail extends ExecutionErrorDetail {
  final String objectId;
  const ObjectIdErrorDetail(this.objectId);
}

class CoinDenyListErrorDetail extends ExecutionErrorDetail {
  final String address;
  final String coinType;
  const CoinDenyListErrorDetail({
    required this.address,
    required this.coinType,
  });
}

class CongestedObjectsDetail extends ExecutionErrorDetail {
  final List<String> objects;
  const CongestedObjectsDetail(this.objects);
}

class MoveAbort {
  final String abortCode;
  final MoveAbortLocation? location;
  final CleverError? cleverError;

  const MoveAbort({required this.abortCode, this.location, this.cleverError});
}

class MoveAbortLocation {
  final String package;
  final String module;
  final int? instruction;
  final String? functionName;

  const MoveAbortLocation({
    required this.package,
    required this.module,
    this.instruction,
    this.functionName,
  });
}

class CleverError {
  final int? errorCode;
  final int? lineNumber;
  final String? constantName;
  final String? constantType;

  /// The rendered constant, or its base64 bytes when it can't be rendered.
  final String? value;

  const CleverError({
    this.errorCode,
    this.lineNumber,
    this.constantName,
    this.constantType,
    this.value,
  });
}

class ChangedObject {
  final String objectId;
  final String? idOperation;
  final String? inputState;
  final String? outputState;
  final String? inputVersion;
  final String? inputDigest;
  final Owner? inputOwner;
  final String? outputVersion;
  final String? outputDigest;
  final Owner? outputOwner;
  final String? objectType;

  const ChangedObject({
    required this.objectId,
    this.idOperation,
    this.inputState,
    this.outputState,
    this.inputVersion,
    this.inputDigest,
    this.inputOwner,
    this.outputVersion,
    this.outputDigest,
    this.outputOwner,
    this.objectType,
  });
}

class UnchangedConsensusObject {
  final String? kind;
  final String objectId;

  /// Null for kinds without a version, such as `PerEpochConfig`.
  final String? version;
  final String? digest;
  final String? objectType;

  const UnchangedConsensusObject({
    this.kind,
    required this.objectId,
    this.version,
    this.digest,
    this.objectType,
  });
}

class Event {
  final String packageId;
  final String module;
  final String sender;
  final String eventType;
  final Uint8List bcs;
  final Map<String, dynamic>? json;

  // Set by the ledger queries only; null for events read off a transaction.
  final String? checkpoint;
  final String? transactionDigest;
  final int? eventIndex;

  const Event({
    required this.packageId,
    required this.module,
    required this.sender,
    required this.eventType,
    required this.bcs,
    this.json,
    this.checkpoint,
    this.transactionDigest,
    this.eventIndex,
  });
}

class BalanceChange {
  final String address;
  final String coinType;
  final String amount;

  const BalanceChange({
    required this.address,
    required this.coinType,
    required this.amount,
  });
}

class DynamicFieldEntry {
  /// `DynamicField` or `DynamicObject`.
  final String kind;

  /// ID of the `0x2::dynamic_field::Field` object.
  final String fieldId;

  /// Type of the `0x2::dynamic_field::Field` object.
  final String type;
  final DynamicFieldName name;

  /// For a dynamic object field, the child object's type.
  final String valueType;

  /// Set when asked for. For a dynamic object field, the child object's type
  /// and BCS content.
  final DynamicFieldValue? value;

  /// The child object of a dynamic object field.
  final String? childId;

  const DynamicFieldEntry({
    required this.kind,
    required this.fieldId,
    required this.type,
    required this.name,
    required this.valueType,
    this.value,
    this.childId,
  });

  @Deprecated('Use valueType')
  String get objectType => valueType;

  @Deprecated('Use childId or fieldId')
  String get objectId => childId ?? fieldId;
}

class DynamicFieldValue {
  final String type;
  final Uint8List bcs;

  const DynamicFieldValue({required this.type, required this.bcs});
}

/// A field read by `getDynamicField`. Its value is always set; for a dynamic
/// object field it is the child's ID, typed `0x2::object::ID`.
class DynamicField extends DynamicFieldEntry {
  final String version;
  final String digest;
  final String? previousTransaction;

  const DynamicField({
    required super.kind,
    required super.fieldId,
    required super.type,
    required super.name,
    required super.valueType,
    required DynamicFieldValue super.value,
    super.childId,
    required this.version,
    required this.digest,
    this.previousTransaction,
  });
}

String dynamicFieldType(
  String kind,
  String nameType,
  String valueType,
) => normalizeStructTagString(
  kind == 'DynamicObject'
      ? '0x2::dynamic_field::Field<0x2::dynamic_object_field::Wrapper<$nameType>,0x2::object::ID>'
      : '0x2::dynamic_field::Field<$nameType,$valueType>',
);

class DynamicFieldName {
  final String? type;
  final Uint8List? bcs;

  const DynamicFieldName({this.type, this.bcs});
}

class SystemState {
  final String epoch;
  final String referenceGasPrice;
  final Map<String, dynamic>? systemState;
  final String? epochStartTimestampMs;

  const SystemState({
    required this.epoch,
    required this.referenceGasPrice,
    this.systemState,
    this.epochStartTimestampMs,
  });
}

class ProtocolConfig {
  final String protocolVersion;
  final Map<String, bool> featureFlags;
  final Map<String, String?> attributes;

  const ProtocolConfig({
    required this.protocolVersion,
    required this.featureFlags,
    required this.attributes,
  });
}

class VerifySignatureResult {
  final bool isValid;
  final String? reason;

  const VerifySignatureResult({required this.isValid, this.reason});
}

class MoveFunction {
  final String name;
  final String visibility;
  final bool isEntry;
  final List<TypeParameter> typeParameters;
  final List<NormalizedMoveType> parameters;
  final List<NormalizedMoveType> returnTypes;

  const MoveFunction({
    required this.name,
    required this.visibility,
    required this.isEntry,
    required this.typeParameters,
    required this.parameters,
    required this.returnTypes,
  });
}

class TypeParameter {
  final List<String> abilities;
  const TypeParameter({required this.abilities});
}

sealed class NormalizedMoveType {
  const NormalizedMoveType();
}

class MoveTypePrimitive extends NormalizedMoveType {
  final String typeName;
  const MoveTypePrimitive(this.typeName);
}

class MoveTypeVector extends NormalizedMoveType {
  final NormalizedMoveType? element;
  const MoveTypeVector(this.element);
}

class MoveTypeStruct extends NormalizedMoveType {
  final String address;
  final String module;
  final String name;
  final List<NormalizedMoveType> typeArguments;

  const MoveTypeStruct({
    required this.address,
    required this.module,
    required this.name,
    required this.typeArguments,
  });
}

class MoveTypeParameter extends NormalizedMoveType {
  final int index;
  const MoveTypeParameter(this.index);
}

class MoveTypeReference extends NormalizedMoveType {
  final NormalizedMoveType body;
  const MoveTypeReference(this.body);
}

class MoveTypeMutableReference extends NormalizedMoveType {
  final NormalizedMoveType body;
  const MoveTypeMutableReference(this.body);
}

class CommandResult {
  final List<CommandOutput> returnValues;
  final List<CommandOutput> mutatedReferences;

  const CommandResult({
    required this.returnValues,
    required this.mutatedReferences,
  });
}

class CommandOutput {
  /// Null when the node reports no value.
  final Uint8List? bcs;

  const CommandOutput({required this.bcs});
}

/// e.g. `MoveAbort in 2nd command, 'EBadInput': 7, in '0x2::m::f' (line 12)`
String formatMoveAbortMessage({
  int? command,
  MoveAbortLocation? location,
  required String abortCode,
  int? cleverLineNumber,
  String? cleverConstantName,
  String? cleverValue,
}) {
  final parts = [
    command == null
        ? 'MoveAbort'
        : 'MoveAbort in ${_ordinal(command + 1)} command',
    if (cleverConstantName != null && cleverConstantName.isNotEmpty)
      cleverValue != null && cleverValue.isNotEmpty
          ? "'$cleverConstantName': $cleverValue"
          : "'$cleverConstantName'"
    else
      'abort code: $abortCode',
  ];

  if (location != null &&
      location.package.isNotEmpty &&
      location.module.isNotEmpty) {
    final package = location.package.startsWith('0x')
        ? location.package
        : '0x${location.package}';
    final path = [
      package,
      location.module,
      if (location.functionName != null && location.functionName!.isNotEmpty)
        location.functionName!,
    ].join('::');
    parts.add(
      [
        "in '$path'",
        if (cleverLineNumber != null)
          '(line $cleverLineNumber)'
        else if (location.instruction != null)
          '(instruction ${location.instruction})',
      ].join(' '),
    );
  }

  return parts.join(', ');
}

String _ordinal(int n) {
  final suffix = n % 100 >= 11 && n % 100 <= 13
      ? 'th'
      : switch (n % 10) {
          1 => 'st',
          2 => 'nd',
          3 => 'rd',
          _ => 'th',
        };
  return '$n$suffix';
}

class CheckpointResponse {
  final String sequenceNumber;
  final String? digest;
  final String? epoch;
  final String? timestampMs;
  final String? previousDigest;
  final String? totalNetworkTransactions;

  /// Set only when transactions were asked for.
  final List<TransactionResponse>? transactions;

  const CheckpointResponse({
    required this.sequenceNumber,
    this.digest,
    this.epoch,
    this.timestampMs,
    this.previousDigest,
    this.totalNetworkTransactions,
    this.transactions,
  });
}
