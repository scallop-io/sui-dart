// This is a generated file - do not edit.
//
// Generated from sui/rpc/v2/ledger_service.proto.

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

@$core.Deprecated('Use getServiceInfoRequestDescriptor instead')
const GetServiceInfoRequest$json = {
  '1': 'GetServiceInfoRequest',
};

/// Descriptor for `GetServiceInfoRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getServiceInfoRequestDescriptor =
    $convert.base64Decode('ChVHZXRTZXJ2aWNlSW5mb1JlcXVlc3Q=');

@$core.Deprecated('Use getServiceInfoResponseDescriptor instead')
const GetServiceInfoResponse$json = {
  '1': 'GetServiceInfoResponse',
  '2': [
    {
      '1': 'chain_id',
      '3': 1,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'chainId',
      '17': true
    },
    {'1': 'chain', '3': 2, '4': 1, '5': 9, '9': 1, '10': 'chain', '17': true},
    {'1': 'epoch', '3': 3, '4': 1, '5': 4, '9': 2, '10': 'epoch', '17': true},
    {
      '1': 'checkpoint_height',
      '3': 4,
      '4': 1,
      '5': 4,
      '9': 3,
      '10': 'checkpointHeight',
      '17': true
    },
    {
      '1': 'timestamp',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '9': 4,
      '10': 'timestamp',
      '17': true
    },
    {
      '1': 'lowest_available_checkpoint',
      '3': 6,
      '4': 1,
      '5': 4,
      '9': 5,
      '10': 'lowestAvailableCheckpoint',
      '17': true
    },
    {
      '1': 'lowest_available_checkpoint_objects',
      '3': 7,
      '4': 1,
      '5': 4,
      '9': 6,
      '10': 'lowestAvailableCheckpointObjects',
      '17': true
    },
    {'1': 'server', '3': 8, '4': 1, '5': 9, '9': 7, '10': 'server', '17': true},
  ],
  '8': [
    {'1': '_chain_id'},
    {'1': '_chain'},
    {'1': '_epoch'},
    {'1': '_checkpoint_height'},
    {'1': '_timestamp'},
    {'1': '_lowest_available_checkpoint'},
    {'1': '_lowest_available_checkpoint_objects'},
    {'1': '_server'},
  ],
};

/// Descriptor for `GetServiceInfoResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getServiceInfoResponseDescriptor = $convert.base64Decode(
    'ChZHZXRTZXJ2aWNlSW5mb1Jlc3BvbnNlEh4KCGNoYWluX2lkGAEgASgJSABSB2NoYWluSWSIAQ'
    'ESGQoFY2hhaW4YAiABKAlIAVIFY2hhaW6IAQESGQoFZXBvY2gYAyABKARIAlIFZXBvY2iIAQES'
    'MAoRY2hlY2twb2ludF9oZWlnaHQYBCABKARIA1IQY2hlY2twb2ludEhlaWdodIgBARI9Cgl0aW'
    '1lc3RhbXAYBSABKAsyGi5nb29nbGUucHJvdG9idWYuVGltZXN0YW1wSARSCXRpbWVzdGFtcIgB'
    'ARJDChtsb3dlc3RfYXZhaWxhYmxlX2NoZWNrcG9pbnQYBiABKARIBVIZbG93ZXN0QXZhaWxhYm'
    'xlQ2hlY2twb2ludIgBARJSCiNsb3dlc3RfYXZhaWxhYmxlX2NoZWNrcG9pbnRfb2JqZWN0cxgH'
    'IAEoBEgGUiBsb3dlc3RBdmFpbGFibGVDaGVja3BvaW50T2JqZWN0c4gBARIbCgZzZXJ2ZXIYCC'
    'ABKAlIB1IGc2VydmVyiAEBQgsKCV9jaGFpbl9pZEIICgZfY2hhaW5CCAoGX2Vwb2NoQhQKEl9j'
    'aGVja3BvaW50X2hlaWdodEIMCgpfdGltZXN0YW1wQh4KHF9sb3dlc3RfYXZhaWxhYmxlX2NoZW'
    'NrcG9pbnRCJgokX2xvd2VzdF9hdmFpbGFibGVfY2hlY2twb2ludF9vYmplY3RzQgkKB19zZXJ2'
    'ZXI=');

@$core.Deprecated('Use getObjectRequestDescriptor instead')
const GetObjectRequest$json = {
  '1': 'GetObjectRequest',
  '2': [
    {
      '1': 'object_id',
      '3': 1,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'objectId',
      '17': true
    },
    {
      '1': 'version',
      '3': 2,
      '4': 1,
      '5': 4,
      '9': 1,
      '10': 'version',
      '17': true
    },
    {
      '1': 'read_mask',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.FieldMask',
      '9': 2,
      '10': 'readMask',
      '17': true
    },
    {
      '1': 'at_checkpoint',
      '3': 4,
      '4': 1,
      '5': 4,
      '9': 3,
      '10': 'atCheckpoint',
      '17': true
    },
    {
      '1': 'max_version',
      '3': 5,
      '4': 1,
      '5': 4,
      '9': 4,
      '10': 'maxVersion',
      '17': true
    },
  ],
  '8': [
    {'1': '_object_id'},
    {'1': '_version'},
    {'1': '_read_mask'},
    {'1': '_at_checkpoint'},
    {'1': '_max_version'},
  ],
};

/// Descriptor for `GetObjectRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getObjectRequestDescriptor = $convert.base64Decode(
    'ChBHZXRPYmplY3RSZXF1ZXN0EiAKCW9iamVjdF9pZBgBIAEoCUgAUghvYmplY3RJZIgBARIdCg'
    'd2ZXJzaW9uGAIgASgESAFSB3ZlcnNpb26IAQESPAoJcmVhZF9tYXNrGAMgASgLMhouZ29vZ2xl'
    'LnByb3RvYnVmLkZpZWxkTWFza0gCUghyZWFkTWFza4gBARIoCg1hdF9jaGVja3BvaW50GAQgAS'
    'gESANSDGF0Q2hlY2twb2ludIgBARIkCgttYXhfdmVyc2lvbhgFIAEoBEgEUgptYXhWZXJzaW9u'
    'iAEBQgwKCl9vYmplY3RfaWRCCgoIX3ZlcnNpb25CDAoKX3JlYWRfbWFza0IQCg5fYXRfY2hlY2'
    'twb2ludEIOCgxfbWF4X3ZlcnNpb24=');

@$core.Deprecated('Use getObjectResponseDescriptor instead')
const GetObjectResponse$json = {
  '1': 'GetObjectResponse',
  '2': [
    {
      '1': 'object',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.sui.rpc.v2.Object',
      '9': 0,
      '10': 'object',
      '17': true
    },
  ],
  '8': [
    {'1': '_object'},
  ],
};

/// Descriptor for `GetObjectResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getObjectResponseDescriptor = $convert.base64Decode(
    'ChFHZXRPYmplY3RSZXNwb25zZRIvCgZvYmplY3QYASABKAsyEi5zdWkucnBjLnYyLk9iamVjdE'
    'gAUgZvYmplY3SIAQFCCQoHX29iamVjdA==');

@$core.Deprecated('Use batchGetObjectsRequestDescriptor instead')
const BatchGetObjectsRequest$json = {
  '1': 'BatchGetObjectsRequest',
  '2': [
    {
      '1': 'requests',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.sui.rpc.v2.GetObjectRequest',
      '10': 'requests'
    },
    {
      '1': 'read_mask',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.FieldMask',
      '9': 0,
      '10': 'readMask',
      '17': true
    },
  ],
  '8': [
    {'1': '_read_mask'},
  ],
};

/// Descriptor for `BatchGetObjectsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List batchGetObjectsRequestDescriptor = $convert.base64Decode(
    'ChZCYXRjaEdldE9iamVjdHNSZXF1ZXN0EjgKCHJlcXVlc3RzGAEgAygLMhwuc3VpLnJwYy52Mi'
    '5HZXRPYmplY3RSZXF1ZXN0UghyZXF1ZXN0cxI8CglyZWFkX21hc2sYAiABKAsyGi5nb29nbGUu'
    'cHJvdG9idWYuRmllbGRNYXNrSABSCHJlYWRNYXNriAEBQgwKCl9yZWFkX21hc2s=');

@$core.Deprecated('Use batchGetObjectsResponseDescriptor instead')
const BatchGetObjectsResponse$json = {
  '1': 'BatchGetObjectsResponse',
  '2': [
    {
      '1': 'objects',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.sui.rpc.v2.GetObjectResult',
      '10': 'objects'
    },
  ],
};

/// Descriptor for `BatchGetObjectsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List batchGetObjectsResponseDescriptor =
    $convert.base64Decode(
        'ChdCYXRjaEdldE9iamVjdHNSZXNwb25zZRI1CgdvYmplY3RzGAEgAygLMhsuc3VpLnJwYy52Mi'
        '5HZXRPYmplY3RSZXN1bHRSB29iamVjdHM=');

@$core.Deprecated('Use getObjectResultDescriptor instead')
const GetObjectResult$json = {
  '1': 'GetObjectResult',
  '2': [
    {
      '1': 'object',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.sui.rpc.v2.Object',
      '9': 0,
      '10': 'object'
    },
    {
      '1': 'error',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.google.rpc.Status',
      '9': 0,
      '10': 'error'
    },
  ],
  '8': [
    {'1': 'result'},
  ],
};

/// Descriptor for `GetObjectResult`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getObjectResultDescriptor = $convert.base64Decode(
    'Cg9HZXRPYmplY3RSZXN1bHQSLAoGb2JqZWN0GAEgASgLMhIuc3VpLnJwYy52Mi5PYmplY3RIAF'
    'IGb2JqZWN0EioKBWVycm9yGAIgASgLMhIuZ29vZ2xlLnJwYy5TdGF0dXNIAFIFZXJyb3JCCAoG'
    'cmVzdWx0');

@$core.Deprecated('Use listObjectVersionsRequestDescriptor instead')
const ListObjectVersionsRequest$json = {
  '1': 'ListObjectVersionsRequest',
  '2': [
    {
      '1': 'object_id',
      '3': 1,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'objectId',
      '17': true
    },
    {
      '1': 'read_mask',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.FieldMask',
      '9': 1,
      '10': 'readMask',
      '17': true
    },
    {
      '1': 'options',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.sui.rpc.v2.QueryOptions',
      '9': 2,
      '10': 'options',
      '17': true
    },
    {
      '1': 'start_version',
      '3': 4,
      '4': 1,
      '5': 4,
      '9': 3,
      '10': 'startVersion',
      '17': true
    },
    {
      '1': 'end_version',
      '3': 5,
      '4': 1,
      '5': 4,
      '9': 4,
      '10': 'endVersion',
      '17': true
    },
    {
      '1': 'removal_read_mask',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.FieldMask',
      '9': 5,
      '10': 'removalReadMask',
      '17': true
    },
    {
      '1': 'start_checkpoint',
      '3': 8,
      '4': 1,
      '5': 4,
      '9': 6,
      '10': 'startCheckpoint',
      '17': true
    },
    {
      '1': 'end_checkpoint',
      '3': 9,
      '4': 1,
      '5': 4,
      '9': 7,
      '10': 'endCheckpoint',
      '17': true
    },
  ],
  '8': [
    {'1': '_object_id'},
    {'1': '_read_mask'},
    {'1': '_options'},
    {'1': '_start_version'},
    {'1': '_end_version'},
    {'1': '_removal_read_mask'},
    {'1': '_start_checkpoint'},
    {'1': '_end_checkpoint'},
  ],
  '9': [
    {'1': 6, '2': 7},
  ],
};

/// Descriptor for `ListObjectVersionsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listObjectVersionsRequestDescriptor = $convert.base64Decode(
    'ChlMaXN0T2JqZWN0VmVyc2lvbnNSZXF1ZXN0EiAKCW9iamVjdF9pZBgBIAEoCUgAUghvYmplY3'
    'RJZIgBARI8CglyZWFkX21hc2sYAiABKAsyGi5nb29nbGUucHJvdG9idWYuRmllbGRNYXNrSAFS'
    'CHJlYWRNYXNriAEBEjcKB29wdGlvbnMYAyABKAsyGC5zdWkucnBjLnYyLlF1ZXJ5T3B0aW9uc0'
    'gCUgdvcHRpb25ziAEBEigKDXN0YXJ0X3ZlcnNpb24YBCABKARIA1IMc3RhcnRWZXJzaW9uiAEB'
    'EiQKC2VuZF92ZXJzaW9uGAUgASgESARSCmVuZFZlcnNpb26IAQESSwoRcmVtb3ZhbF9yZWFkX2'
    '1hc2sYByABKAsyGi5nb29nbGUucHJvdG9idWYuRmllbGRNYXNrSAVSD3JlbW92YWxSZWFkTWFz'
    'a4gBARIuChBzdGFydF9jaGVja3BvaW50GAggASgESAZSD3N0YXJ0Q2hlY2twb2ludIgBARIqCg'
    '5lbmRfY2hlY2twb2ludBgJIAEoBEgHUg1lbmRDaGVja3BvaW50iAEBQgwKCl9vYmplY3RfaWRC'
    'DAoKX3JlYWRfbWFza0IKCghfb3B0aW9uc0IQCg5fc3RhcnRfdmVyc2lvbkIOCgxfZW5kX3Zlcn'
    'Npb25CFAoSX3JlbW92YWxfcmVhZF9tYXNrQhMKEV9zdGFydF9jaGVja3BvaW50QhEKD19lbmRf'
    'Y2hlY2twb2ludEoECAYQBw==');

@$core.Deprecated('Use listObjectVersionsResponseDescriptor instead')
const ListObjectVersionsResponse$json = {
  '1': 'ListObjectVersionsResponse',
  '2': [
    {
      '1': 'object',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.sui.rpc.v2.Object',
      '9': 0,
      '10': 'object'
    },
    {
      '1': 'removal',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.sui.rpc.v2.ObjectRemoval',
      '9': 0,
      '10': 'removal'
    },
    {
      '1': 'cursor',
      '3': 2,
      '4': 1,
      '5': 12,
      '9': 1,
      '10': 'cursor',
      '17': true
    },
    {
      '1': 'end',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.sui.rpc.v2.QueryEnd',
      '9': 2,
      '10': 'end',
      '17': true
    },
  ],
  '8': [
    {'1': 'item'},
    {'1': '_cursor'},
    {'1': '_end'},
  ],
};

/// Descriptor for `ListObjectVersionsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listObjectVersionsResponseDescriptor = $convert.base64Decode(
    'ChpMaXN0T2JqZWN0VmVyc2lvbnNSZXNwb25zZRIsCgZvYmplY3QYASABKAsyEi5zdWkucnBjLn'
    'YyLk9iamVjdEgAUgZvYmplY3QSNQoHcmVtb3ZhbBgEIAEoCzIZLnN1aS5ycGMudjIuT2JqZWN0'
    'UmVtb3ZhbEgAUgdyZW1vdmFsEhsKBmN1cnNvchgCIAEoDEgBUgZjdXJzb3KIAQESKwoDZW5kGA'
    'MgASgLMhQuc3VpLnJwYy52Mi5RdWVyeUVuZEgCUgNlbmSIAQFCBgoEaXRlbUIJCgdfY3Vyc29y'
    'QgYKBF9lbmQ=');

@$core.Deprecated('Use objectRemovalDescriptor instead')
const ObjectRemoval$json = {
  '1': 'ObjectRemoval',
  '2': [
    {
      '1': 'version',
      '3': 1,
      '4': 1,
      '5': 4,
      '9': 0,
      '10': 'version',
      '17': true
    },
    {
      '1': 'kind',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.sui.rpc.v2.ObjectRemoval.Kind',
      '9': 1,
      '10': 'kind',
      '17': true
    },
    {
      '1': 'transaction',
      '3': 3,
      '4': 1,
      '5': 9,
      '9': 2,
      '10': 'transaction',
      '17': true
    },
  ],
  '4': [ObjectRemoval_Kind$json],
  '8': [
    {'1': '_version'},
    {'1': '_kind'},
    {'1': '_transaction'},
  ],
};

@$core.Deprecated('Use objectRemovalDescriptor instead')
const ObjectRemoval_Kind$json = {
  '1': 'Kind',
  '2': [
    {'1': 'KIND_UNKNOWN', '2': 0},
    {'1': 'DELETED', '2': 1},
    {'1': 'WRAPPED', '2': 2},
  ],
};

/// Descriptor for `ObjectRemoval`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List objectRemovalDescriptor = $convert.base64Decode(
    'Cg1PYmplY3RSZW1vdmFsEh0KB3ZlcnNpb24YASABKARIAFIHdmVyc2lvbogBARI3CgRraW5kGA'
    'IgASgOMh4uc3VpLnJwYy52Mi5PYmplY3RSZW1vdmFsLktpbmRIAVIEa2luZIgBARIlCgt0cmFu'
    'c2FjdGlvbhgDIAEoCUgCUgt0cmFuc2FjdGlvbogBASIyCgRLaW5kEhAKDEtJTkRfVU5LTk9XTh'
    'AAEgsKB0RFTEVURUQQARILCgdXUkFQUEVEEAJCCgoIX3ZlcnNpb25CBwoFX2tpbmRCDgoMX3Ry'
    'YW5zYWN0aW9u');

@$core.Deprecated('Use getTransactionRequestDescriptor instead')
const GetTransactionRequest$json = {
  '1': 'GetTransactionRequest',
  '2': [
    {'1': 'digest', '3': 1, '4': 1, '5': 9, '9': 0, '10': 'digest', '17': true},
    {
      '1': 'read_mask',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.FieldMask',
      '9': 1,
      '10': 'readMask',
      '17': true
    },
  ],
  '8': [
    {'1': '_digest'},
    {'1': '_read_mask'},
  ],
};

/// Descriptor for `GetTransactionRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getTransactionRequestDescriptor = $convert.base64Decode(
    'ChVHZXRUcmFuc2FjdGlvblJlcXVlc3QSGwoGZGlnZXN0GAEgASgJSABSBmRpZ2VzdIgBARI8Cg'
    'lyZWFkX21hc2sYAiABKAsyGi5nb29nbGUucHJvdG9idWYuRmllbGRNYXNrSAFSCHJlYWRNYXNr'
    'iAEBQgkKB19kaWdlc3RCDAoKX3JlYWRfbWFzaw==');

@$core.Deprecated('Use getTransactionResponseDescriptor instead')
const GetTransactionResponse$json = {
  '1': 'GetTransactionResponse',
  '2': [
    {
      '1': 'transaction',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.sui.rpc.v2.ExecutedTransaction',
      '9': 0,
      '10': 'transaction',
      '17': true
    },
  ],
  '8': [
    {'1': '_transaction'},
  ],
};

/// Descriptor for `GetTransactionResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getTransactionResponseDescriptor = $convert.base64Decode(
    'ChZHZXRUcmFuc2FjdGlvblJlc3BvbnNlEkYKC3RyYW5zYWN0aW9uGAEgASgLMh8uc3VpLnJwYy'
    '52Mi5FeGVjdXRlZFRyYW5zYWN0aW9uSABSC3RyYW5zYWN0aW9uiAEBQg4KDF90cmFuc2FjdGlv'
    'bg==');

@$core.Deprecated('Use batchGetTransactionsRequestDescriptor instead')
const BatchGetTransactionsRequest$json = {
  '1': 'BatchGetTransactionsRequest',
  '2': [
    {'1': 'digests', '3': 1, '4': 3, '5': 9, '10': 'digests'},
    {
      '1': 'read_mask',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.FieldMask',
      '9': 0,
      '10': 'readMask',
      '17': true
    },
  ],
  '8': [
    {'1': '_read_mask'},
  ],
};

/// Descriptor for `BatchGetTransactionsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List batchGetTransactionsRequestDescriptor =
    $convert.base64Decode(
        'ChtCYXRjaEdldFRyYW5zYWN0aW9uc1JlcXVlc3QSGAoHZGlnZXN0cxgBIAMoCVIHZGlnZXN0cx'
        'I8CglyZWFkX21hc2sYAiABKAsyGi5nb29nbGUucHJvdG9idWYuRmllbGRNYXNrSABSCHJlYWRN'
        'YXNriAEBQgwKCl9yZWFkX21hc2s=');

@$core.Deprecated('Use batchGetTransactionsResponseDescriptor instead')
const BatchGetTransactionsResponse$json = {
  '1': 'BatchGetTransactionsResponse',
  '2': [
    {
      '1': 'transactions',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.sui.rpc.v2.GetTransactionResult',
      '10': 'transactions'
    },
  ],
};

/// Descriptor for `BatchGetTransactionsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List batchGetTransactionsResponseDescriptor =
    $convert.base64Decode(
        'ChxCYXRjaEdldFRyYW5zYWN0aW9uc1Jlc3BvbnNlEkQKDHRyYW5zYWN0aW9ucxgBIAMoCzIgLn'
        'N1aS5ycGMudjIuR2V0VHJhbnNhY3Rpb25SZXN1bHRSDHRyYW5zYWN0aW9ucw==');

@$core.Deprecated('Use getTransactionResultDescriptor instead')
const GetTransactionResult$json = {
  '1': 'GetTransactionResult',
  '2': [
    {
      '1': 'transaction',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.sui.rpc.v2.ExecutedTransaction',
      '9': 0,
      '10': 'transaction'
    },
    {
      '1': 'error',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.google.rpc.Status',
      '9': 0,
      '10': 'error'
    },
  ],
  '8': [
    {'1': 'result'},
  ],
};

/// Descriptor for `GetTransactionResult`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getTransactionResultDescriptor = $convert.base64Decode(
    'ChRHZXRUcmFuc2FjdGlvblJlc3VsdBJDCgt0cmFuc2FjdGlvbhgBIAEoCzIfLnN1aS5ycGMudj'
    'IuRXhlY3V0ZWRUcmFuc2FjdGlvbkgAUgt0cmFuc2FjdGlvbhIqCgVlcnJvchgCIAEoCzISLmdv'
    'b2dsZS5ycGMuU3RhdHVzSABSBWVycm9yQggKBnJlc3VsdA==');

@$core.Deprecated('Use getCheckpointRequestDescriptor instead')
const GetCheckpointRequest$json = {
  '1': 'GetCheckpointRequest',
  '2': [
    {
      '1': 'sequence_number',
      '3': 1,
      '4': 1,
      '5': 4,
      '9': 0,
      '10': 'sequenceNumber'
    },
    {'1': 'digest', '3': 2, '4': 1, '5': 9, '9': 0, '10': 'digest'},
    {
      '1': 'read_mask',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.FieldMask',
      '9': 1,
      '10': 'readMask',
      '17': true
    },
  ],
  '8': [
    {'1': 'checkpoint_id'},
    {'1': '_read_mask'},
  ],
};

/// Descriptor for `GetCheckpointRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getCheckpointRequestDescriptor = $convert.base64Decode(
    'ChRHZXRDaGVja3BvaW50UmVxdWVzdBIpCg9zZXF1ZW5jZV9udW1iZXIYASABKARIAFIOc2VxdW'
    'VuY2VOdW1iZXISGAoGZGlnZXN0GAIgASgJSABSBmRpZ2VzdBI8CglyZWFkX21hc2sYAyABKAsy'
    'Gi5nb29nbGUucHJvdG9idWYuRmllbGRNYXNrSAFSCHJlYWRNYXNriAEBQg8KDWNoZWNrcG9pbn'
    'RfaWRCDAoKX3JlYWRfbWFzaw==');

@$core.Deprecated('Use getCheckpointResponseDescriptor instead')
const GetCheckpointResponse$json = {
  '1': 'GetCheckpointResponse',
  '2': [
    {
      '1': 'checkpoint',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.sui.rpc.v2.Checkpoint',
      '9': 0,
      '10': 'checkpoint',
      '17': true
    },
  ],
  '8': [
    {'1': '_checkpoint'},
  ],
};

/// Descriptor for `GetCheckpointResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getCheckpointResponseDescriptor = $convert.base64Decode(
    'ChVHZXRDaGVja3BvaW50UmVzcG9uc2USOwoKY2hlY2twb2ludBgBIAEoCzIWLnN1aS5ycGMudj'
    'IuQ2hlY2twb2ludEgAUgpjaGVja3BvaW50iAEBQg0KC19jaGVja3BvaW50');

@$core.Deprecated('Use getEpochRequestDescriptor instead')
const GetEpochRequest$json = {
  '1': 'GetEpochRequest',
  '2': [
    {'1': 'epoch', '3': 1, '4': 1, '5': 4, '9': 0, '10': 'epoch', '17': true},
    {
      '1': 'read_mask',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.FieldMask',
      '9': 1,
      '10': 'readMask',
      '17': true
    },
  ],
  '8': [
    {'1': '_epoch'},
    {'1': '_read_mask'},
  ],
};

/// Descriptor for `GetEpochRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getEpochRequestDescriptor = $convert.base64Decode(
    'Cg9HZXRFcG9jaFJlcXVlc3QSGQoFZXBvY2gYASABKARIAFIFZXBvY2iIAQESPAoJcmVhZF9tYX'
    'NrGAIgASgLMhouZ29vZ2xlLnByb3RvYnVmLkZpZWxkTWFza0gBUghyZWFkTWFza4gBAUIICgZf'
    'ZXBvY2hCDAoKX3JlYWRfbWFzaw==');

@$core.Deprecated('Use getEpochResponseDescriptor instead')
const GetEpochResponse$json = {
  '1': 'GetEpochResponse',
  '2': [
    {
      '1': 'epoch',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.sui.rpc.v2.Epoch',
      '9': 0,
      '10': 'epoch',
      '17': true
    },
  ],
  '8': [
    {'1': '_epoch'},
  ],
};

/// Descriptor for `GetEpochResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getEpochResponseDescriptor = $convert.base64Decode(
    'ChBHZXRFcG9jaFJlc3BvbnNlEiwKBWVwb2NoGAEgASgLMhEuc3VpLnJwYy52Mi5FcG9jaEgAUg'
    'VlcG9jaIgBAUIICgZfZXBvY2g=');

@$core.Deprecated('Use getProtocolConfigRequestDescriptor instead')
const GetProtocolConfigRequest$json = {
  '1': 'GetProtocolConfigRequest',
  '2': [
    {
      '1': 'version',
      '3': 1,
      '4': 1,
      '5': 4,
      '9': 0,
      '10': 'version',
      '17': true
    },
    {
      '1': 'read_mask',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.FieldMask',
      '9': 1,
      '10': 'readMask',
      '17': true
    },
  ],
  '8': [
    {'1': '_version'},
    {'1': '_read_mask'},
  ],
};

/// Descriptor for `GetProtocolConfigRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getProtocolConfigRequestDescriptor = $convert.base64Decode(
    'ChhHZXRQcm90b2NvbENvbmZpZ1JlcXVlc3QSHQoHdmVyc2lvbhgBIAEoBEgAUgd2ZXJzaW9uiA'
    'EBEjwKCXJlYWRfbWFzaxgCIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5GaWVsZE1hc2tIAVIIcmVh'
    'ZE1hc2uIAQFCCgoIX3ZlcnNpb25CDAoKX3JlYWRfbWFzaw==');

@$core.Deprecated('Use getProtocolConfigResponseDescriptor instead')
const GetProtocolConfigResponse$json = {
  '1': 'GetProtocolConfigResponse',
  '2': [
    {
      '1': 'protocol_config',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.sui.rpc.v2.ProtocolConfig',
      '9': 0,
      '10': 'protocolConfig',
      '17': true
    },
  ],
  '8': [
    {'1': '_protocol_config'},
  ],
};

/// Descriptor for `GetProtocolConfigResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getProtocolConfigResponseDescriptor = $convert.base64Decode(
    'ChlHZXRQcm90b2NvbENvbmZpZ1Jlc3BvbnNlEkgKD3Byb3RvY29sX2NvbmZpZxgBIAEoCzIaLn'
    'N1aS5ycGMudjIuUHJvdG9jb2xDb25maWdIAFIOcHJvdG9jb2xDb25maWeIAQFCEgoQX3Byb3Rv'
    'Y29sX2NvbmZpZw==');

@$core.Deprecated('Use listCheckpointsRequestDescriptor instead')
const ListCheckpointsRequest$json = {
  '1': 'ListCheckpointsRequest',
  '2': [
    {
      '1': 'read_mask',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.FieldMask',
      '9': 0,
      '10': 'readMask',
      '17': true
    },
    {
      '1': 'start_checkpoint',
      '3': 2,
      '4': 1,
      '5': 4,
      '9': 1,
      '10': 'startCheckpoint',
      '17': true
    },
    {
      '1': 'end_checkpoint',
      '3': 3,
      '4': 1,
      '5': 4,
      '9': 2,
      '10': 'endCheckpoint',
      '17': true
    },
    {
      '1': 'filter',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.sui.rpc.v2.TransactionFilter',
      '9': 3,
      '10': 'filter',
      '17': true
    },
    {
      '1': 'options',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.sui.rpc.v2.QueryOptions',
      '9': 4,
      '10': 'options',
      '17': true
    },
  ],
  '8': [
    {'1': '_read_mask'},
    {'1': '_start_checkpoint'},
    {'1': '_end_checkpoint'},
    {'1': '_filter'},
    {'1': '_options'},
  ],
};

/// Descriptor for `ListCheckpointsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listCheckpointsRequestDescriptor = $convert.base64Decode(
    'ChZMaXN0Q2hlY2twb2ludHNSZXF1ZXN0EjwKCXJlYWRfbWFzaxgBIAEoCzIaLmdvb2dsZS5wcm'
    '90b2J1Zi5GaWVsZE1hc2tIAFIIcmVhZE1hc2uIAQESLgoQc3RhcnRfY2hlY2twb2ludBgCIAEo'
    'BEgBUg9zdGFydENoZWNrcG9pbnSIAQESKgoOZW5kX2NoZWNrcG9pbnQYAyABKARIAlINZW5kQ2'
    'hlY2twb2ludIgBARI6CgZmaWx0ZXIYBCABKAsyHS5zdWkucnBjLnYyLlRyYW5zYWN0aW9uRmls'
    'dGVySANSBmZpbHRlcogBARI3CgdvcHRpb25zGAUgASgLMhguc3VpLnJwYy52Mi5RdWVyeU9wdG'
    'lvbnNIBFIHb3B0aW9uc4gBAUIMCgpfcmVhZF9tYXNrQhMKEV9zdGFydF9jaGVja3BvaW50QhEK'
    'D19lbmRfY2hlY2twb2ludEIJCgdfZmlsdGVyQgoKCF9vcHRpb25z');

@$core.Deprecated('Use listCheckpointsResponseDescriptor instead')
const ListCheckpointsResponse$json = {
  '1': 'ListCheckpointsResponse',
  '2': [
    {
      '1': 'checkpoint',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.sui.rpc.v2.Checkpoint',
      '9': 0,
      '10': 'checkpoint',
      '17': true
    },
    {
      '1': 'watermark',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.sui.rpc.v2.Watermark',
      '9': 1,
      '10': 'watermark',
      '17': true
    },
    {
      '1': 'end',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.sui.rpc.v2.QueryEnd',
      '9': 2,
      '10': 'end',
      '17': true
    },
  ],
  '8': [
    {'1': '_checkpoint'},
    {'1': '_watermark'},
    {'1': '_end'},
  ],
};

/// Descriptor for `ListCheckpointsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listCheckpointsResponseDescriptor = $convert.base64Decode(
    'ChdMaXN0Q2hlY2twb2ludHNSZXNwb25zZRI7CgpjaGVja3BvaW50GAEgASgLMhYuc3VpLnJwYy'
    '52Mi5DaGVja3BvaW50SABSCmNoZWNrcG9pbnSIAQESOAoJd2F0ZXJtYXJrGAIgASgLMhUuc3Vp'
    'LnJwYy52Mi5XYXRlcm1hcmtIAVIJd2F0ZXJtYXJriAEBEisKA2VuZBgDIAEoCzIULnN1aS5ycG'
    'MudjIuUXVlcnlFbmRIAlIDZW5kiAEBQg0KC19jaGVja3BvaW50QgwKCl93YXRlcm1hcmtCBgoE'
    'X2VuZA==');

@$core.Deprecated('Use listTransactionsRequestDescriptor instead')
const ListTransactionsRequest$json = {
  '1': 'ListTransactionsRequest',
  '2': [
    {
      '1': 'read_mask',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.FieldMask',
      '9': 0,
      '10': 'readMask',
      '17': true
    },
    {
      '1': 'start_checkpoint',
      '3': 2,
      '4': 1,
      '5': 4,
      '9': 1,
      '10': 'startCheckpoint',
      '17': true
    },
    {
      '1': 'end_checkpoint',
      '3': 3,
      '4': 1,
      '5': 4,
      '9': 2,
      '10': 'endCheckpoint',
      '17': true
    },
    {
      '1': 'filter',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.sui.rpc.v2.TransactionFilter',
      '9': 3,
      '10': 'filter',
      '17': true
    },
    {
      '1': 'options',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.sui.rpc.v2.QueryOptions',
      '9': 4,
      '10': 'options',
      '17': true
    },
    {
      '1': 'start_transaction_index',
      '3': 6,
      '4': 1,
      '5': 4,
      '9': 5,
      '10': 'startTransactionIndex',
      '17': true
    },
    {
      '1': 'end_transaction_index',
      '3': 7,
      '4': 1,
      '5': 4,
      '9': 6,
      '10': 'endTransactionIndex',
      '17': true
    },
  ],
  '8': [
    {'1': '_read_mask'},
    {'1': '_start_checkpoint'},
    {'1': '_end_checkpoint'},
    {'1': '_filter'},
    {'1': '_options'},
    {'1': '_start_transaction_index'},
    {'1': '_end_transaction_index'},
  ],
};

/// Descriptor for `ListTransactionsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listTransactionsRequestDescriptor = $convert.base64Decode(
    'ChdMaXN0VHJhbnNhY3Rpb25zUmVxdWVzdBI8CglyZWFkX21hc2sYASABKAsyGi5nb29nbGUucH'
    'JvdG9idWYuRmllbGRNYXNrSABSCHJlYWRNYXNriAEBEi4KEHN0YXJ0X2NoZWNrcG9pbnQYAiAB'
    'KARIAVIPc3RhcnRDaGVja3BvaW50iAEBEioKDmVuZF9jaGVja3BvaW50GAMgASgESAJSDWVuZE'
    'NoZWNrcG9pbnSIAQESOgoGZmlsdGVyGAQgASgLMh0uc3VpLnJwYy52Mi5UcmFuc2FjdGlvbkZp'
    'bHRlckgDUgZmaWx0ZXKIAQESNwoHb3B0aW9ucxgFIAEoCzIYLnN1aS5ycGMudjIuUXVlcnlPcH'
    'Rpb25zSARSB29wdGlvbnOIAQESOwoXc3RhcnRfdHJhbnNhY3Rpb25faW5kZXgYBiABKARIBVIV'
    'c3RhcnRUcmFuc2FjdGlvbkluZGV4iAEBEjcKFWVuZF90cmFuc2FjdGlvbl9pbmRleBgHIAEoBE'
    'gGUhNlbmRUcmFuc2FjdGlvbkluZGV4iAEBQgwKCl9yZWFkX21hc2tCEwoRX3N0YXJ0X2NoZWNr'
    'cG9pbnRCEQoPX2VuZF9jaGVja3BvaW50QgkKB19maWx0ZXJCCgoIX29wdGlvbnNCGgoYX3N0YX'
    'J0X3RyYW5zYWN0aW9uX2luZGV4QhgKFl9lbmRfdHJhbnNhY3Rpb25faW5kZXg=');

@$core.Deprecated('Use listTransactionsResponseDescriptor instead')
const ListTransactionsResponse$json = {
  '1': 'ListTransactionsResponse',
  '2': [
    {
      '1': 'transaction',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.sui.rpc.v2.ExecutedTransaction',
      '9': 0,
      '10': 'transaction',
      '17': true
    },
    {
      '1': 'watermark',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.sui.rpc.v2.Watermark',
      '9': 1,
      '10': 'watermark',
      '17': true
    },
    {
      '1': 'end',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.sui.rpc.v2.QueryEnd',
      '9': 2,
      '10': 'end',
      '17': true
    },
  ],
  '8': [
    {'1': '_transaction'},
    {'1': '_watermark'},
    {'1': '_end'},
  ],
};

/// Descriptor for `ListTransactionsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listTransactionsResponseDescriptor = $convert.base64Decode(
    'ChhMaXN0VHJhbnNhY3Rpb25zUmVzcG9uc2USRgoLdHJhbnNhY3Rpb24YASABKAsyHy5zdWkucn'
    'BjLnYyLkV4ZWN1dGVkVHJhbnNhY3Rpb25IAFILdHJhbnNhY3Rpb26IAQESOAoJd2F0ZXJtYXJr'
    'GAIgASgLMhUuc3VpLnJwYy52Mi5XYXRlcm1hcmtIAVIJd2F0ZXJtYXJriAEBEisKA2VuZBgDIA'
    'EoCzIULnN1aS5ycGMudjIuUXVlcnlFbmRIAlIDZW5kiAEBQg4KDF90cmFuc2FjdGlvbkIMCgpf'
    'd2F0ZXJtYXJrQgYKBF9lbmQ=');

@$core.Deprecated('Use listEventsRequestDescriptor instead')
const ListEventsRequest$json = {
  '1': 'ListEventsRequest',
  '2': [
    {
      '1': 'read_mask',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.FieldMask',
      '9': 0,
      '10': 'readMask',
      '17': true
    },
    {
      '1': 'start_checkpoint',
      '3': 2,
      '4': 1,
      '5': 4,
      '9': 1,
      '10': 'startCheckpoint',
      '17': true
    },
    {
      '1': 'end_checkpoint',
      '3': 3,
      '4': 1,
      '5': 4,
      '9': 2,
      '10': 'endCheckpoint',
      '17': true
    },
    {
      '1': 'filter',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.sui.rpc.v2.EventFilter',
      '9': 3,
      '10': 'filter',
      '17': true
    },
    {
      '1': 'options',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.sui.rpc.v2.QueryOptions',
      '9': 4,
      '10': 'options',
      '17': true
    },
    {
      '1': 'start_transaction_index',
      '3': 6,
      '4': 1,
      '5': 4,
      '9': 5,
      '10': 'startTransactionIndex',
      '17': true
    },
    {
      '1': 'start_event_index',
      '3': 7,
      '4': 1,
      '5': 13,
      '9': 6,
      '10': 'startEventIndex',
      '17': true
    },
    {
      '1': 'end_transaction_index',
      '3': 8,
      '4': 1,
      '5': 4,
      '9': 7,
      '10': 'endTransactionIndex',
      '17': true
    },
    {
      '1': 'end_event_index',
      '3': 9,
      '4': 1,
      '5': 13,
      '9': 8,
      '10': 'endEventIndex',
      '17': true
    },
  ],
  '8': [
    {'1': '_read_mask'},
    {'1': '_start_checkpoint'},
    {'1': '_end_checkpoint'},
    {'1': '_filter'},
    {'1': '_options'},
    {'1': '_start_transaction_index'},
    {'1': '_start_event_index'},
    {'1': '_end_transaction_index'},
    {'1': '_end_event_index'},
  ],
};

/// Descriptor for `ListEventsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listEventsRequestDescriptor = $convert.base64Decode(
    'ChFMaXN0RXZlbnRzUmVxdWVzdBI8CglyZWFkX21hc2sYASABKAsyGi5nb29nbGUucHJvdG9idW'
    'YuRmllbGRNYXNrSABSCHJlYWRNYXNriAEBEi4KEHN0YXJ0X2NoZWNrcG9pbnQYAiABKARIAVIP'
    'c3RhcnRDaGVja3BvaW50iAEBEioKDmVuZF9jaGVja3BvaW50GAMgASgESAJSDWVuZENoZWNrcG'
    '9pbnSIAQESNAoGZmlsdGVyGAQgASgLMhcuc3VpLnJwYy52Mi5FdmVudEZpbHRlckgDUgZmaWx0'
    'ZXKIAQESNwoHb3B0aW9ucxgFIAEoCzIYLnN1aS5ycGMudjIuUXVlcnlPcHRpb25zSARSB29wdG'
    'lvbnOIAQESOwoXc3RhcnRfdHJhbnNhY3Rpb25faW5kZXgYBiABKARIBVIVc3RhcnRUcmFuc2Fj'
    'dGlvbkluZGV4iAEBEi8KEXN0YXJ0X2V2ZW50X2luZGV4GAcgASgNSAZSD3N0YXJ0RXZlbnRJbm'
    'RleIgBARI3ChVlbmRfdHJhbnNhY3Rpb25faW5kZXgYCCABKARIB1ITZW5kVHJhbnNhY3Rpb25J'
    'bmRleIgBARIrCg9lbmRfZXZlbnRfaW5kZXgYCSABKA1ICFINZW5kRXZlbnRJbmRleIgBAUIMCg'
    'pfcmVhZF9tYXNrQhMKEV9zdGFydF9jaGVja3BvaW50QhEKD19lbmRfY2hlY2twb2ludEIJCgdf'
    'ZmlsdGVyQgoKCF9vcHRpb25zQhoKGF9zdGFydF90cmFuc2FjdGlvbl9pbmRleEIUChJfc3Rhcn'
    'RfZXZlbnRfaW5kZXhCGAoWX2VuZF90cmFuc2FjdGlvbl9pbmRleEISChBfZW5kX2V2ZW50X2lu'
    'ZGV4');

@$core.Deprecated('Use listEventsResponseDescriptor instead')
const ListEventsResponse$json = {
  '1': 'ListEventsResponse',
  '2': [
    {
      '1': 'event',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.sui.rpc.v2.Event',
      '9': 0,
      '10': 'event',
      '17': true
    },
    {
      '1': 'watermark',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.sui.rpc.v2.Watermark',
      '9': 1,
      '10': 'watermark',
      '17': true
    },
    {
      '1': 'end',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.sui.rpc.v2.QueryEnd',
      '9': 2,
      '10': 'end',
      '17': true
    },
  ],
  '8': [
    {'1': '_event'},
    {'1': '_watermark'},
    {'1': '_end'},
  ],
};

/// Descriptor for `ListEventsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listEventsResponseDescriptor = $convert.base64Decode(
    'ChJMaXN0RXZlbnRzUmVzcG9uc2USLAoFZXZlbnQYASABKAsyES5zdWkucnBjLnYyLkV2ZW50SA'
    'BSBWV2ZW50iAEBEjgKCXdhdGVybWFyaxgCIAEoCzIVLnN1aS5ycGMudjIuV2F0ZXJtYXJrSAFS'
    'CXdhdGVybWFya4gBARIrCgNlbmQYAyABKAsyFC5zdWkucnBjLnYyLlF1ZXJ5RW5kSAJSA2VuZI'
    'gBAUIICgZfZXZlbnRCDAoKX3dhdGVybWFya0IGCgRfZW5k');
