// This is a generated file - do not edit.
//
// Generated from sui/rpc/v2/epoch.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports
// ignore_for_file: unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use epochDescriptor instead')
const Epoch$json = {
  '1': 'Epoch',
  '2': [
    {'1': 'epoch', '3': 1, '4': 1, '5': 4, '9': 0, '10': 'epoch', '17': true},
    {
      '1': 'committee',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.sui.rpc.v2.ValidatorCommittee',
      '9': 1,
      '10': 'committee',
      '17': true
    },
    {
      '1': 'system_state',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.sui.rpc.v2.SystemState',
      '9': 2,
      '10': 'systemState',
      '17': true
    },
    {
      '1': 'first_checkpoint',
      '3': 4,
      '4': 1,
      '5': 4,
      '9': 3,
      '10': 'firstCheckpoint',
      '17': true
    },
    {
      '1': 'last_checkpoint',
      '3': 5,
      '4': 1,
      '5': 4,
      '9': 4,
      '10': 'lastCheckpoint',
      '17': true
    },
    {
      '1': 'start',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '9': 5,
      '10': 'start',
      '17': true
    },
    {
      '1': 'end',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '9': 6,
      '10': 'end',
      '17': true
    },
    {
      '1': 'reference_gas_price',
      '3': 8,
      '4': 1,
      '5': 4,
      '9': 7,
      '10': 'referenceGasPrice',
      '17': true
    },
    {
      '1': 'protocol_config',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.sui.rpc.v2.ProtocolConfig',
      '9': 8,
      '10': 'protocolConfig',
      '17': true
    },
    {
      '1': 'transaction_start_inclusive',
      '3': 10,
      '4': 1,
      '5': 4,
      '9': 9,
      '10': 'transactionStartInclusive',
      '17': true
    },
    {
      '1': 'transaction_end_exclusive',
      '3': 11,
      '4': 1,
      '5': 4,
      '9': 10,
      '10': 'transactionEndExclusive',
      '17': true
    },
    {
      '1': 'ended_in_safe_mode',
      '3': 12,
      '4': 1,
      '5': 8,
      '9': 11,
      '10': 'endedInSafeMode',
      '17': true
    },
    {
      '1': 'system_epoch_info',
      '3': 13,
      '4': 1,
      '5': 11,
      '6': '.sui.rpc.v2.SystemEpochInfo',
      '9': 12,
      '10': 'systemEpochInfo',
      '17': true
    },
    {
      '1': 'epoch_commitments',
      '3': 14,
      '4': 3,
      '5': 11,
      '6': '.sui.rpc.v2.CheckpointCommitment',
      '10': 'epochCommitments'
    },
  ],
  '8': [
    {'1': '_epoch'},
    {'1': '_committee'},
    {'1': '_system_state'},
    {'1': '_first_checkpoint'},
    {'1': '_last_checkpoint'},
    {'1': '_start'},
    {'1': '_end'},
    {'1': '_reference_gas_price'},
    {'1': '_protocol_config'},
    {'1': '_transaction_start_inclusive'},
    {'1': '_transaction_end_exclusive'},
    {'1': '_ended_in_safe_mode'},
    {'1': '_system_epoch_info'},
  ],
};

/// Descriptor for `Epoch`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List epochDescriptor = $convert.base64Decode(
    'CgVFcG9jaBIZCgVlcG9jaBgBIAEoBEgAUgVlcG9jaIgBARJBCgljb21taXR0ZWUYAiABKAsyHi'
    '5zdWkucnBjLnYyLlZhbGlkYXRvckNvbW1pdHRlZUgBUgljb21taXR0ZWWIAQESPwoMc3lzdGVt'
    'X3N0YXRlGAMgASgLMhcuc3VpLnJwYy52Mi5TeXN0ZW1TdGF0ZUgCUgtzeXN0ZW1TdGF0ZYgBAR'
    'IuChBmaXJzdF9jaGVja3BvaW50GAQgASgESANSD2ZpcnN0Q2hlY2twb2ludIgBARIsCg9sYXN0'
    'X2NoZWNrcG9pbnQYBSABKARIBFIObGFzdENoZWNrcG9pbnSIAQESNQoFc3RhcnQYBiABKAsyGi'
    '5nb29nbGUucHJvdG9idWYuVGltZXN0YW1wSAVSBXN0YXJ0iAEBEjEKA2VuZBgHIAEoCzIaLmdv'
    'b2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBIBlIDZW5kiAEBEjMKE3JlZmVyZW5jZV9nYXNfcHJpY2'
    'UYCCABKARIB1IRcmVmZXJlbmNlR2FzUHJpY2WIAQESSAoPcHJvdG9jb2xfY29uZmlnGAkgASgL'
    'Mhouc3VpLnJwYy52Mi5Qcm90b2NvbENvbmZpZ0gIUg5wcm90b2NvbENvbmZpZ4gBARJDCht0cm'
    'Fuc2FjdGlvbl9zdGFydF9pbmNsdXNpdmUYCiABKARICVIZdHJhbnNhY3Rpb25TdGFydEluY2x1'
    'c2l2ZYgBARI/Chl0cmFuc2FjdGlvbl9lbmRfZXhjbHVzaXZlGAsgASgESApSF3RyYW5zYWN0aW'
    '9uRW5kRXhjbHVzaXZliAEBEjAKEmVuZGVkX2luX3NhZmVfbW9kZRgMIAEoCEgLUg9lbmRlZElu'
    'U2FmZU1vZGWIAQESTAoRc3lzdGVtX2Vwb2NoX2luZm8YDSABKAsyGy5zdWkucnBjLnYyLlN5c3'
    'RlbUVwb2NoSW5mb0gMUg9zeXN0ZW1FcG9jaEluZm+IAQESTQoRZXBvY2hfY29tbWl0bWVudHMY'
    'DiADKAsyIC5zdWkucnBjLnYyLkNoZWNrcG9pbnRDb21taXRtZW50UhBlcG9jaENvbW1pdG1lbn'
    'RzQggKBl9lcG9jaEIMCgpfY29tbWl0dGVlQg8KDV9zeXN0ZW1fc3RhdGVCEwoRX2ZpcnN0X2No'
    'ZWNrcG9pbnRCEgoQX2xhc3RfY2hlY2twb2ludEIICgZfc3RhcnRCBgoEX2VuZEIWChRfcmVmZX'
    'JlbmNlX2dhc19wcmljZUISChBfcHJvdG9jb2xfY29uZmlnQh4KHF90cmFuc2FjdGlvbl9zdGFy'
    'dF9pbmNsdXNpdmVCHAoaX3RyYW5zYWN0aW9uX2VuZF9leGNsdXNpdmVCFQoTX2VuZGVkX2luX3'
    'NhZmVfbW9kZUIUChJfc3lzdGVtX2Vwb2NoX2luZm8=');

@$core.Deprecated('Use systemEpochInfoDescriptor instead')
const SystemEpochInfo$json = {
  '1': 'SystemEpochInfo',
  '2': [
    {
      '1': 'total_stake',
      '3': 1,
      '4': 1,
      '5': 4,
      '9': 0,
      '10': 'totalStake',
      '17': true
    },
    {
      '1': 'storage_fund_reinvestment',
      '3': 2,
      '4': 1,
      '5': 4,
      '9': 1,
      '10': 'storageFundReinvestment',
      '17': true
    },
    {
      '1': 'storage_charge',
      '3': 3,
      '4': 1,
      '5': 4,
      '9': 2,
      '10': 'storageCharge',
      '17': true
    },
    {
      '1': 'storage_rebate',
      '3': 4,
      '4': 1,
      '5': 4,
      '9': 3,
      '10': 'storageRebate',
      '17': true
    },
    {
      '1': 'storage_fund_balance',
      '3': 5,
      '4': 1,
      '5': 4,
      '9': 4,
      '10': 'storageFundBalance',
      '17': true
    },
    {
      '1': 'stake_subsidy_amount',
      '3': 6,
      '4': 1,
      '5': 4,
      '9': 5,
      '10': 'stakeSubsidyAmount',
      '17': true
    },
    {
      '1': 'total_gas_fees',
      '3': 7,
      '4': 1,
      '5': 4,
      '9': 6,
      '10': 'totalGasFees',
      '17': true
    },
    {
      '1': 'total_stake_rewards_distributed',
      '3': 8,
      '4': 1,
      '5': 4,
      '9': 7,
      '10': 'totalStakeRewardsDistributed',
      '17': true
    },
    {
      '1': 'leftover_storage_fund_inflow',
      '3': 9,
      '4': 1,
      '5': 4,
      '9': 8,
      '10': 'leftoverStorageFundInflow',
      '17': true
    },
  ],
  '8': [
    {'1': '_total_stake'},
    {'1': '_storage_fund_reinvestment'},
    {'1': '_storage_charge'},
    {'1': '_storage_rebate'},
    {'1': '_storage_fund_balance'},
    {'1': '_stake_subsidy_amount'},
    {'1': '_total_gas_fees'},
    {'1': '_total_stake_rewards_distributed'},
    {'1': '_leftover_storage_fund_inflow'},
  ],
};

/// Descriptor for `SystemEpochInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List systemEpochInfoDescriptor = $convert.base64Decode(
    'Cg9TeXN0ZW1FcG9jaEluZm8SJAoLdG90YWxfc3Rha2UYASABKARIAFIKdG90YWxTdGFrZYgBAR'
    'I/ChlzdG9yYWdlX2Z1bmRfcmVpbnZlc3RtZW50GAIgASgESAFSF3N0b3JhZ2VGdW5kUmVpbnZl'
    'c3RtZW50iAEBEioKDnN0b3JhZ2VfY2hhcmdlGAMgASgESAJSDXN0b3JhZ2VDaGFyZ2WIAQESKg'
    'oOc3RvcmFnZV9yZWJhdGUYBCABKARIA1INc3RvcmFnZVJlYmF0ZYgBARI1ChRzdG9yYWdlX2Z1'
    'bmRfYmFsYW5jZRgFIAEoBEgEUhJzdG9yYWdlRnVuZEJhbGFuY2WIAQESNQoUc3Rha2Vfc3Vic2'
    'lkeV9hbW91bnQYBiABKARIBVISc3Rha2VTdWJzaWR5QW1vdW50iAEBEikKDnRvdGFsX2dhc19m'
    'ZWVzGAcgASgESAZSDHRvdGFsR2FzRmVlc4gBARJKCh90b3RhbF9zdGFrZV9yZXdhcmRzX2Rpc3'
    'RyaWJ1dGVkGAggASgESAdSHHRvdGFsU3Rha2VSZXdhcmRzRGlzdHJpYnV0ZWSIAQESRAocbGVm'
    'dG92ZXJfc3RvcmFnZV9mdW5kX2luZmxvdxgJIAEoBEgIUhlsZWZ0b3ZlclN0b3JhZ2VGdW5kSW'
    '5mbG93iAEBQg4KDF90b3RhbF9zdGFrZUIcChpfc3RvcmFnZV9mdW5kX3JlaW52ZXN0bWVudEIR'
    'Cg9fc3RvcmFnZV9jaGFyZ2VCEQoPX3N0b3JhZ2VfcmViYXRlQhcKFV9zdG9yYWdlX2Z1bmRfYm'
    'FsYW5jZUIXChVfc3Rha2Vfc3Vic2lkeV9hbW91bnRCEQoPX3RvdGFsX2dhc19mZWVzQiIKIF90'
    'b3RhbF9zdGFrZV9yZXdhcmRzX2Rpc3RyaWJ1dGVkQh8KHV9sZWZ0b3Zlcl9zdG9yYWdlX2Z1bm'
    'RfaW5mbG93');
