// This is a generated file - do not edit.
//
// Generated from sui/rpc/v2/error_reason.proto.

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

@$core.Deprecated('Use errorReasonDescriptor instead')
const ErrorReason$json = {
  '1': 'ErrorReason',
  '2': [
    {'1': 'ERROR_REASON_UNKNOWN', '2': 0},
    {'1': 'FIELD_INVALID', '2': 1},
    {'1': 'FIELD_MISSING', '2': 2},
    {'1': 'INSUFFICIENT_GAS_BALANCE', '2': 3},
    {'1': 'TRANSACTION_EXECUTION_FAILED', '2': 4},
    {'1': 'ABOVE_LATEST_AVAILABLE', '2': 5},
    {'1': 'BELOW_EARLIEST_AVAILABLE', '2': 6},
    {'1': 'OBJECT_REMOVED', '2': 7},
    {'1': 'NOT_SERVED_HERE', '2': 8},
    {'1': 'NOT_READY', '2': 9},
    {'1': 'VERSION_NOT_RETAINED', '2': 10},
  ],
};

/// Descriptor for `ErrorReason`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List errorReasonDescriptor = $convert.base64Decode(
    'CgtFcnJvclJlYXNvbhIYChRFUlJPUl9SRUFTT05fVU5LTk9XThAAEhEKDUZJRUxEX0lOVkFMSU'
    'QQARIRCg1GSUVMRF9NSVNTSU5HEAISHAoYSU5TVUZGSUNJRU5UX0dBU19CQUxBTkNFEAMSIAoc'
    'VFJBTlNBQ1RJT05fRVhFQ1VUSU9OX0ZBSUxFRBAEEhoKFkFCT1ZFX0xBVEVTVF9BVkFJTEFCTE'
    'UQBRIcChhCRUxPV19FQVJMSUVTVF9BVkFJTEFCTEUQBhISCg5PQkpFQ1RfUkVNT1ZFRBAHEhMK'
    'D05PVF9TRVJWRURfSEVSRRAIEg0KCU5PVF9SRUFEWRAJEhgKFFZFUlNJT05fTk9UX1JFVEFJTk'
    'VEEAo=');
