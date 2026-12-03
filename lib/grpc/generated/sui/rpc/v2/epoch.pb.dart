// This is a generated file - do not edit.
//
// Generated from sui/rpc/v2/epoch.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;
import 'package:protobuf/well_known_types/google/protobuf/timestamp.pb.dart'
    as $2;

import 'checkpoint_summary.pb.dart' as $4;
import 'protocol_config.pb.dart' as $3;
import 'signature.pb.dart' as $0;
import 'system_state.pb.dart' as $1;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class Epoch extends $pb.GeneratedMessage {
  factory Epoch({
    $fixnum.Int64? epoch,
    $0.ValidatorCommittee? committee,
    $1.SystemState? systemState,
    $fixnum.Int64? firstCheckpoint,
    $fixnum.Int64? lastCheckpoint,
    $2.Timestamp? start,
    $2.Timestamp? end,
    $fixnum.Int64? referenceGasPrice,
    $3.ProtocolConfig? protocolConfig,
    $fixnum.Int64? transactionStartInclusive,
    $fixnum.Int64? transactionEndExclusive,
    $core.bool? endedInSafeMode,
    SystemEpochInfo? systemEpochInfo,
    $core.Iterable<$4.CheckpointCommitment>? epochCommitments,
  }) {
    final result = create();
    if (epoch != null) result.epoch = epoch;
    if (committee != null) result.committee = committee;
    if (systemState != null) result.systemState = systemState;
    if (firstCheckpoint != null) result.firstCheckpoint = firstCheckpoint;
    if (lastCheckpoint != null) result.lastCheckpoint = lastCheckpoint;
    if (start != null) result.start = start;
    if (end != null) result.end = end;
    if (referenceGasPrice != null) result.referenceGasPrice = referenceGasPrice;
    if (protocolConfig != null) result.protocolConfig = protocolConfig;
    if (transactionStartInclusive != null)
      result.transactionStartInclusive = transactionStartInclusive;
    if (transactionEndExclusive != null)
      result.transactionEndExclusive = transactionEndExclusive;
    if (endedInSafeMode != null) result.endedInSafeMode = endedInSafeMode;
    if (systemEpochInfo != null) result.systemEpochInfo = systemEpochInfo;
    if (epochCommitments != null)
      result.epochCommitments.addAll(epochCommitments);
    return result;
  }

  Epoch._();

  factory Epoch.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Epoch.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Epoch',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'epoch', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOM<$0.ValidatorCommittee>(2, _omitFieldNames ? '' : 'committee',
        subBuilder: $0.ValidatorCommittee.create)
    ..aOM<$1.SystemState>(3, _omitFieldNames ? '' : 'systemState',
        subBuilder: $1.SystemState.create)
    ..a<$fixnum.Int64>(
        4, _omitFieldNames ? '' : 'firstCheckpoint', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        5, _omitFieldNames ? '' : 'lastCheckpoint', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOM<$2.Timestamp>(6, _omitFieldNames ? '' : 'start',
        subBuilder: $2.Timestamp.create)
    ..aOM<$2.Timestamp>(7, _omitFieldNames ? '' : 'end',
        subBuilder: $2.Timestamp.create)
    ..a<$fixnum.Int64>(
        8, _omitFieldNames ? '' : 'referenceGasPrice', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOM<$3.ProtocolConfig>(9, _omitFieldNames ? '' : 'protocolConfig',
        subBuilder: $3.ProtocolConfig.create)
    ..a<$fixnum.Int64>(10, _omitFieldNames ? '' : 'transactionStartInclusive',
        $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(11, _omitFieldNames ? '' : 'transactionEndExclusive',
        $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOB(12, _omitFieldNames ? '' : 'endedInSafeMode')
    ..aOM<SystemEpochInfo>(13, _omitFieldNames ? '' : 'systemEpochInfo',
        subBuilder: SystemEpochInfo.create)
    ..pPM<$4.CheckpointCommitment>(
        14, _omitFieldNames ? '' : 'epochCommitments',
        subBuilder: $4.CheckpointCommitment.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Epoch clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Epoch copyWith(void Function(Epoch) updates) =>
      super.copyWith((message) => updates(message as Epoch)) as Epoch;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Epoch create() => Epoch._();
  @$core.override
  Epoch createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static Epoch getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Epoch>(create);
  static Epoch? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get epoch => $_getI64(0);
  @$pb.TagNumber(1)
  set epoch($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasEpoch() => $_has(0);
  @$pb.TagNumber(1)
  void clearEpoch() => $_clearField(1);

  /// The committee governing this epoch.
  @$pb.TagNumber(2)
  $0.ValidatorCommittee get committee => $_getN(1);
  @$pb.TagNumber(2)
  set committee($0.ValidatorCommittee value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasCommittee() => $_has(1);
  @$pb.TagNumber(2)
  void clearCommittee() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.ValidatorCommittee ensureCommittee() => $_ensure(1);

  /// Snapshot of Sui's SystemState (`0x3::sui_system::SystemState`) at the
  /// beginning of the epoch, except for the current epoch (see
  /// `GetEpochRequest.epoch`). For the current epoch, fullnodes return their
  /// live state; kv-rpc returns the state at the highest checkpoint it has
  /// indexed, or at the checkpoint before it when that is the epoch's last
  /// checkpoint, even though `last_checkpoint` is then set. kv-rpc instances
  /// that are not set up for reads at a checkpoint fail with `UNIMPLEMENTED`
  /// and reason `NOT_SERVED_HERE` when `read_mask` selects it for the current
  /// epoch.
  ///
  /// The state at an epoch's start, including the running epoch's, can be read
  /// with `GetObject` of `0x5` at `at_checkpoint` = `first_checkpoint` - 1
  /// (checkpoint 0 for epoch 0), and then its inner dynamic field at the same
  /// checkpoint.
  @$pb.TagNumber(3)
  $1.SystemState get systemState => $_getN(2);
  @$pb.TagNumber(3)
  set systemState($1.SystemState value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasSystemState() => $_has(2);
  @$pb.TagNumber(3)
  void clearSystemState() => $_clearField(3);
  @$pb.TagNumber(3)
  $1.SystemState ensureSystemState() => $_ensure(2);

  /// The epoch's first checkpoint. For the running epoch, servers without RPC
  /// indexes leave it unset, and fullnodes leave it unset until their RPC
  /// index records the epoch's start, shortly after the epoch begins.
  @$pb.TagNumber(4)
  $fixnum.Int64 get firstCheckpoint => $_getI64(3);
  @$pb.TagNumber(4)
  set firstCheckpoint($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasFirstCheckpoint() => $_has(3);
  @$pb.TagNumber(4)
  void clearFirstCheckpoint() => $_clearField(4);

  /// The epoch's last checkpoint, unset while the epoch is running. Fullnodes
  /// set it as soon as their RPC index records the epoch's end; kv-rpc sets it
  /// only when the epoch ended at or before the highest checkpoint it has
  /// indexed.
  @$pb.TagNumber(5)
  $fixnum.Int64 get lastCheckpoint => $_getI64(4);
  @$pb.TagNumber(5)
  set lastCheckpoint($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasLastCheckpoint() => $_has(4);
  @$pb.TagNumber(5)
  void clearLastCheckpoint() => $_clearField(5);

  @$pb.TagNumber(6)
  $2.Timestamp get start => $_getN(5);
  @$pb.TagNumber(6)
  set start($2.Timestamp value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasStart() => $_has(5);
  @$pb.TagNumber(6)
  void clearStart() => $_clearField(6);
  @$pb.TagNumber(6)
  $2.Timestamp ensureStart() => $_ensure(5);

  @$pb.TagNumber(7)
  $2.Timestamp get end => $_getN(6);
  @$pb.TagNumber(7)
  set end($2.Timestamp value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasEnd() => $_has(6);
  @$pb.TagNumber(7)
  void clearEnd() => $_clearField(7);
  @$pb.TagNumber(7)
  $2.Timestamp ensureEnd() => $_ensure(6);

  /// Reference gas price denominated in MIST
  @$pb.TagNumber(8)
  $fixnum.Int64 get referenceGasPrice => $_getI64(7);
  @$pb.TagNumber(8)
  set referenceGasPrice($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasReferenceGasPrice() => $_has(7);
  @$pb.TagNumber(8)
  void clearReferenceGasPrice() => $_clearField(8);

  @$pb.TagNumber(9)
  $3.ProtocolConfig get protocolConfig => $_getN(8);
  @$pb.TagNumber(9)
  set protocolConfig($3.ProtocolConfig value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasProtocolConfig() => $_has(8);
  @$pb.TagNumber(9)
  void clearProtocolConfig() => $_clearField(9);
  @$pb.TagNumber(9)
  $3.ProtocolConfig ensureProtocolConfig() => $_ensure(8);

  /// Sequence number of the first transaction in this epoch (inclusive). Unset
  /// for the running epoch in the same cases as `first_checkpoint`.
  @$pb.TagNumber(10)
  $fixnum.Int64 get transactionStartInclusive => $_getI64(9);
  @$pb.TagNumber(10)
  set transactionStartInclusive($fixnum.Int64 value) => $_setInt64(9, value);
  @$pb.TagNumber(10)
  $core.bool hasTransactionStartInclusive() => $_has(9);
  @$pb.TagNumber(10)
  void clearTransactionStartInclusive() => $_clearField(10);

  /// One past the sequence number of the epoch's last transaction (exclusive):
  /// the `total_network_transactions` of `last_checkpoint`. Set only when
  /// `last_checkpoint` is.
  @$pb.TagNumber(11)
  $fixnum.Int64 get transactionEndExclusive => $_getI64(10);
  @$pb.TagNumber(11)
  set transactionEndExclusive($fixnum.Int64 value) => $_setInt64(10, value);
  @$pb.TagNumber(11)
  $core.bool hasTransactionEndExclusive() => $_has(10);
  @$pb.TagNumber(11)
  void clearTransactionEndExclusive() => $_clearField(11);

  /// Whether the epoch ended in safe mode: `advance_epoch` failed and
  /// `advance_epoch_safe_mode` ran instead, so no `SystemEpochInfoEvent` was
  /// emitted and `system_epoch_info` is unset. Set only when `last_checkpoint`
  /// is.
  @$pb.TagNumber(12)
  $core.bool get endedInSafeMode => $_getBF(11);
  @$pb.TagNumber(12)
  set endedInSafeMode($core.bool value) => $_setBool(11, value);
  @$pb.TagNumber(12)
  $core.bool hasEndedInSafeMode() => $_has(11);
  @$pb.TagNumber(12)
  void clearEndedInSafeMode() => $_clearField(12);

  /// Totals from the `0x3::sui_system_state_inner::SystemEpochInfoEvent`
  /// emitted when this epoch ended. Set only when `last_checkpoint` is, and
  /// unset if the epoch ended in safe mode.
  @$pb.TagNumber(13)
  SystemEpochInfo get systemEpochInfo => $_getN(12);
  @$pb.TagNumber(13)
  set systemEpochInfo(SystemEpochInfo value) => $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasSystemEpochInfo() => $_has(12);
  @$pb.TagNumber(13)
  void clearSystemEpochInfo() => $_clearField(13);
  @$pb.TagNumber(13)
  SystemEpochInfo ensureSystemEpochInfo() => $_ensure(12);

  /// Commitments to epoch-specific state (the live object set), from the
  /// `EndOfEpochData` of `last_checkpoint`. Empty while `last_checkpoint` is
  /// unset, and for epochs that ended before the protocol added epoch
  /// commitments.
  @$pb.TagNumber(14)
  $pb.PbList<$4.CheckpointCommitment> get epochCommitments => $_getList(13);
}

/// Totals reported by `SystemEpochInfoEvent` at the end of an epoch. Amounts
/// are denominated in MIST.
class SystemEpochInfo extends $pb.GeneratedMessage {
  factory SystemEpochInfo({
    $fixnum.Int64? totalStake,
    $fixnum.Int64? storageFundReinvestment,
    $fixnum.Int64? storageCharge,
    $fixnum.Int64? storageRebate,
    $fixnum.Int64? storageFundBalance,
    $fixnum.Int64? stakeSubsidyAmount,
    $fixnum.Int64? totalGasFees,
    $fixnum.Int64? totalStakeRewardsDistributed,
    $fixnum.Int64? leftoverStorageFundInflow,
  }) {
    final result = create();
    if (totalStake != null) result.totalStake = totalStake;
    if (storageFundReinvestment != null)
      result.storageFundReinvestment = storageFundReinvestment;
    if (storageCharge != null) result.storageCharge = storageCharge;
    if (storageRebate != null) result.storageRebate = storageRebate;
    if (storageFundBalance != null)
      result.storageFundBalance = storageFundBalance;
    if (stakeSubsidyAmount != null)
      result.stakeSubsidyAmount = stakeSubsidyAmount;
    if (totalGasFees != null) result.totalGasFees = totalGasFees;
    if (totalStakeRewardsDistributed != null)
      result.totalStakeRewardsDistributed = totalStakeRewardsDistributed;
    if (leftoverStorageFundInflow != null)
      result.leftoverStorageFundInflow = leftoverStorageFundInflow;
    return result;
  }

  SystemEpochInfo._();

  factory SystemEpochInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SystemEpochInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SystemEpochInfo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..a<$fixnum.Int64>(
        1, _omitFieldNames ? '' : 'totalStake', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(2, _omitFieldNames ? '' : 'storageFundReinvestment',
        $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'storageCharge', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        4, _omitFieldNames ? '' : 'storageRebate', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        5, _omitFieldNames ? '' : 'storageFundBalance', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        6, _omitFieldNames ? '' : 'stakeSubsidyAmount', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        7, _omitFieldNames ? '' : 'totalGasFees', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(8, _omitFieldNames ? '' : 'totalStakeRewardsDistributed',
        $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(9, _omitFieldNames ? '' : 'leftoverStorageFundInflow',
        $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SystemEpochInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SystemEpochInfo copyWith(void Function(SystemEpochInfo) updates) =>
      super.copyWith((message) => updates(message as SystemEpochInfo))
          as SystemEpochInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SystemEpochInfo create() => SystemEpochInfo._();
  @$core.override
  SystemEpochInfo createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static SystemEpochInfo getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SystemEpochInfo>(create);
  static SystemEpochInfo? _defaultInstance;

  /// Total stake of the validator set for the next epoch.
  @$pb.TagNumber(1)
  $fixnum.Int64 get totalStake => $_getI64(0);
  @$pb.TagNumber(1)
  set totalStake($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTotalStake() => $_has(0);
  @$pb.TagNumber(1)
  void clearTotalStake() => $_clearField(1);

  /// Portion of the epoch's computation rewards reinvested into the storage
  /// fund.
  @$pb.TagNumber(2)
  $fixnum.Int64 get storageFundReinvestment => $_getI64(1);
  @$pb.TagNumber(2)
  set storageFundReinvestment($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasStorageFundReinvestment() => $_has(1);
  @$pb.TagNumber(2)
  void clearStorageFundReinvestment() => $_clearField(2);

  /// Storage fees charged during the epoch, plus those deferred from any
  /// preceding epochs that ended in safe mode.
  @$pb.TagNumber(3)
  $fixnum.Int64 get storageCharge => $_getI64(2);
  @$pb.TagNumber(3)
  set storageCharge($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasStorageCharge() => $_has(2);
  @$pb.TagNumber(3)
  void clearStorageCharge() => $_clearField(3);

  /// Storage rebates paid out during the epoch, plus those deferred from any
  /// preceding epochs that ended in safe mode.
  @$pb.TagNumber(4)
  $fixnum.Int64 get storageRebate => $_getI64(3);
  @$pb.TagNumber(4)
  set storageRebate($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasStorageRebate() => $_has(3);
  @$pb.TagNumber(4)
  void clearStorageRebate() => $_clearField(4);

  /// Balance of the storage fund after the epoch change.
  @$pb.TagNumber(5)
  $fixnum.Int64 get storageFundBalance => $_getI64(4);
  @$pb.TagNumber(5)
  set storageFundBalance($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasStorageFundBalance() => $_has(4);
  @$pb.TagNumber(5)
  void clearStorageFundBalance() => $_clearField(5);

  /// Stake subsidy paid out at the end of the epoch.
  @$pb.TagNumber(6)
  $fixnum.Int64 get stakeSubsidyAmount => $_getI64(5);
  @$pb.TagNumber(6)
  set stakeSubsidyAmount($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasStakeSubsidyAmount() => $_has(5);
  @$pb.TagNumber(6)
  void clearStakeSubsidyAmount() => $_clearField(6);

  /// Computation gas fees collected during the epoch, plus those deferred from
  /// any preceding epochs that ended in safe mode.
  @$pb.TagNumber(7)
  $fixnum.Int64 get totalGasFees => $_getI64(6);
  @$pb.TagNumber(7)
  set totalGasFees($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasTotalGasFees() => $_has(6);
  @$pb.TagNumber(7)
  void clearTotalGasFees() => $_clearField(7);

  /// Stake rewards distributed to validators and their stakers.
  @$pb.TagNumber(8)
  $fixnum.Int64 get totalStakeRewardsDistributed => $_getI64(7);
  @$pb.TagNumber(8)
  set totalStakeRewardsDistributed($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasTotalStakeRewardsDistributed() => $_has(7);
  @$pb.TagNumber(8)
  void clearTotalStakeRewardsDistributed() => $_clearField(8);

  /// Rewards left over after distribution, added to the storage fund.
  @$pb.TagNumber(9)
  $fixnum.Int64 get leftoverStorageFundInflow => $_getI64(8);
  @$pb.TagNumber(9)
  set leftoverStorageFundInflow($fixnum.Int64 value) => $_setInt64(8, value);
  @$pb.TagNumber(9)
  $core.bool hasLeftoverStorageFundInflow() => $_has(8);
  @$pb.TagNumber(9)
  void clearLeftoverStorageFundInflow() => $_clearField(9);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
