// This is a generated file - do not edit.
//
// Generated from sui/rpc/v2/move_package_service.proto.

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

@$core.Deprecated('Use getPackageRequestDescriptor instead')
const GetPackageRequest$json = {
  '1': 'GetPackageRequest',
  '2': [
    {
      '1': 'package_id',
      '3': 1,
      '4': 1,
      '5': 9,
      '9': 1,
      '10': 'packageId',
      '17': true
    },
    {'1': 'version', '3': 2, '4': 1, '5': 4, '9': 0, '10': 'version'},
    {
      '1': 'at_checkpoint',
      '3': 3,
      '4': 1,
      '5': 4,
      '9': 0,
      '10': 'atCheckpoint'
    },
  ],
  '8': [
    {'1': 'selector'},
    {'1': '_package_id'},
  ],
};

/// Descriptor for `GetPackageRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getPackageRequestDescriptor = $convert.base64Decode(
    'ChFHZXRQYWNrYWdlUmVxdWVzdBIiCgpwYWNrYWdlX2lkGAEgASgJSAFSCXBhY2thZ2VJZIgBAR'
    'IaCgd2ZXJzaW9uGAIgASgESABSB3ZlcnNpb24SJQoNYXRfY2hlY2twb2ludBgDIAEoBEgAUgxh'
    'dENoZWNrcG9pbnRCCgoIc2VsZWN0b3JCDQoLX3BhY2thZ2VfaWQ=');

@$core.Deprecated('Use getPackageResponseDescriptor instead')
const GetPackageResponse$json = {
  '1': 'GetPackageResponse',
  '2': [
    {
      '1': 'package',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.sui.rpc.v2.Package',
      '9': 0,
      '10': 'package',
      '17': true
    },
  ],
  '8': [
    {'1': '_package'},
  ],
};

/// Descriptor for `GetPackageResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getPackageResponseDescriptor = $convert.base64Decode(
    'ChJHZXRQYWNrYWdlUmVzcG9uc2USMgoHcGFja2FnZRgBIAEoCzITLnN1aS5ycGMudjIuUGFja2'
    'FnZUgAUgdwYWNrYWdliAEBQgoKCF9wYWNrYWdl');

@$core.Deprecated('Use getDatatypeRequestDescriptor instead')
const GetDatatypeRequest$json = {
  '1': 'GetDatatypeRequest',
  '2': [
    {
      '1': 'package_id',
      '3': 1,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'packageId',
      '17': true
    },
    {
      '1': 'module_name',
      '3': 2,
      '4': 1,
      '5': 9,
      '9': 1,
      '10': 'moduleName',
      '17': true
    },
    {'1': 'name', '3': 3, '4': 1, '5': 9, '9': 2, '10': 'name', '17': true},
  ],
  '8': [
    {'1': '_package_id'},
    {'1': '_module_name'},
    {'1': '_name'},
  ],
};

/// Descriptor for `GetDatatypeRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getDatatypeRequestDescriptor = $convert.base64Decode(
    'ChJHZXREYXRhdHlwZVJlcXVlc3QSIgoKcGFja2FnZV9pZBgBIAEoCUgAUglwYWNrYWdlSWSIAQ'
    'ESJAoLbW9kdWxlX25hbWUYAiABKAlIAVIKbW9kdWxlTmFtZYgBARIXCgRuYW1lGAMgASgJSAJS'
    'BG5hbWWIAQFCDQoLX3BhY2thZ2VfaWRCDgoMX21vZHVsZV9uYW1lQgcKBV9uYW1l');

@$core.Deprecated('Use getDatatypeResponseDescriptor instead')
const GetDatatypeResponse$json = {
  '1': 'GetDatatypeResponse',
  '2': [
    {
      '1': 'datatype',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.sui.rpc.v2.DatatypeDescriptor',
      '9': 0,
      '10': 'datatype',
      '17': true
    },
  ],
  '8': [
    {'1': '_datatype'},
  ],
};

/// Descriptor for `GetDatatypeResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getDatatypeResponseDescriptor = $convert.base64Decode(
    'ChNHZXREYXRhdHlwZVJlc3BvbnNlEj8KCGRhdGF0eXBlGAEgASgLMh4uc3VpLnJwYy52Mi5EYX'
    'RhdHlwZURlc2NyaXB0b3JIAFIIZGF0YXR5cGWIAQFCCwoJX2RhdGF0eXBl');

@$core.Deprecated('Use getFunctionRequestDescriptor instead')
const GetFunctionRequest$json = {
  '1': 'GetFunctionRequest',
  '2': [
    {
      '1': 'package_id',
      '3': 1,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'packageId',
      '17': true
    },
    {
      '1': 'module_name',
      '3': 2,
      '4': 1,
      '5': 9,
      '9': 1,
      '10': 'moduleName',
      '17': true
    },
    {'1': 'name', '3': 3, '4': 1, '5': 9, '9': 2, '10': 'name', '17': true},
  ],
  '8': [
    {'1': '_package_id'},
    {'1': '_module_name'},
    {'1': '_name'},
  ],
};

/// Descriptor for `GetFunctionRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getFunctionRequestDescriptor = $convert.base64Decode(
    'ChJHZXRGdW5jdGlvblJlcXVlc3QSIgoKcGFja2FnZV9pZBgBIAEoCUgAUglwYWNrYWdlSWSIAQ'
    'ESJAoLbW9kdWxlX25hbWUYAiABKAlIAVIKbW9kdWxlTmFtZYgBARIXCgRuYW1lGAMgASgJSAJS'
    'BG5hbWWIAQFCDQoLX3BhY2thZ2VfaWRCDgoMX21vZHVsZV9uYW1lQgcKBV9uYW1l');

@$core.Deprecated('Use getFunctionResponseDescriptor instead')
const GetFunctionResponse$json = {
  '1': 'GetFunctionResponse',
  '2': [
    {
      '1': 'function',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.sui.rpc.v2.FunctionDescriptor',
      '9': 0,
      '10': 'function',
      '17': true
    },
  ],
  '8': [
    {'1': '_function'},
  ],
};

/// Descriptor for `GetFunctionResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getFunctionResponseDescriptor = $convert.base64Decode(
    'ChNHZXRGdW5jdGlvblJlc3BvbnNlEj8KCGZ1bmN0aW9uGAEgASgLMh4uc3VpLnJwYy52Mi5GdW'
    '5jdGlvbkRlc2NyaXB0b3JIAFIIZnVuY3Rpb26IAQFCCwoJX2Z1bmN0aW9u');

@$core.Deprecated('Use listPackageVersionsRequestDescriptor instead')
const ListPackageVersionsRequest$json = {
  '1': 'ListPackageVersionsRequest',
  '2': [
    {
      '1': 'package_id',
      '3': 1,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'packageId',
      '17': true
    },
    {
      '1': 'page_size',
      '3': 2,
      '4': 1,
      '5': 13,
      '9': 1,
      '10': 'pageSize',
      '17': true
    },
    {
      '1': 'page_token',
      '3': 3,
      '4': 1,
      '5': 12,
      '9': 2,
      '10': 'pageToken',
      '17': true
    },
    {
      '1': 'options',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.sui.rpc.v2.QueryOptions',
      '9': 3,
      '10': 'options',
      '17': true
    },
    {
      '1': 'start_version',
      '3': 6,
      '4': 1,
      '5': 4,
      '9': 4,
      '10': 'startVersion',
      '17': true
    },
    {
      '1': 'end_version',
      '3': 7,
      '4': 1,
      '5': 4,
      '9': 5,
      '10': 'endVersion',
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
    {'1': '_package_id'},
    {'1': '_page_size'},
    {'1': '_page_token'},
    {'1': '_options'},
    {'1': '_start_version'},
    {'1': '_end_version'},
    {'1': '_start_checkpoint'},
    {'1': '_end_checkpoint'},
  ],
  '9': [
    {'1': 4, '2': 5},
  ],
};

/// Descriptor for `ListPackageVersionsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listPackageVersionsRequestDescriptor = $convert.base64Decode(
    'ChpMaXN0UGFja2FnZVZlcnNpb25zUmVxdWVzdBIiCgpwYWNrYWdlX2lkGAEgASgJSABSCXBhY2'
    'thZ2VJZIgBARIgCglwYWdlX3NpemUYAiABKA1IAVIIcGFnZVNpemWIAQESIgoKcGFnZV90b2tl'
    'bhgDIAEoDEgCUglwYWdlVG9rZW6IAQESNwoHb3B0aW9ucxgFIAEoCzIYLnN1aS5ycGMudjIuUX'
    'VlcnlPcHRpb25zSANSB29wdGlvbnOIAQESKAoNc3RhcnRfdmVyc2lvbhgGIAEoBEgEUgxzdGFy'
    'dFZlcnNpb26IAQESJAoLZW5kX3ZlcnNpb24YByABKARIBVIKZW5kVmVyc2lvbogBARIuChBzdG'
    'FydF9jaGVja3BvaW50GAggASgESAZSD3N0YXJ0Q2hlY2twb2ludIgBARIqCg5lbmRfY2hlY2tw'
    'b2ludBgJIAEoBEgHUg1lbmRDaGVja3BvaW50iAEBQg0KC19wYWNrYWdlX2lkQgwKCl9wYWdlX3'
    'NpemVCDQoLX3BhZ2VfdG9rZW5CCgoIX29wdGlvbnNCEAoOX3N0YXJ0X3ZlcnNpb25CDgoMX2Vu'
    'ZF92ZXJzaW9uQhMKEV9zdGFydF9jaGVja3BvaW50QhEKD19lbmRfY2hlY2twb2ludEoECAQQBQ'
    '==');

@$core.Deprecated('Use listPackageVersionsResponseDescriptor instead')
const ListPackageVersionsResponse$json = {
  '1': 'ListPackageVersionsResponse',
  '2': [
    {
      '1': 'versions',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.sui.rpc.v2.PackageVersion',
      '10': 'versions'
    },
    {
      '1': 'next_page_token',
      '3': 2,
      '4': 1,
      '5': 12,
      '9': 0,
      '10': 'nextPageToken',
      '17': true
    },
    {
      '1': 'end',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.sui.rpc.v2.QueryEnd',
      '9': 1,
      '10': 'end',
      '17': true
    },
  ],
  '8': [
    {'1': '_next_page_token'},
    {'1': '_end'},
  ],
};

/// Descriptor for `ListPackageVersionsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listPackageVersionsResponseDescriptor = $convert.base64Decode(
    'ChtMaXN0UGFja2FnZVZlcnNpb25zUmVzcG9uc2USNgoIdmVyc2lvbnMYASADKAsyGi5zdWkucn'
    'BjLnYyLlBhY2thZ2VWZXJzaW9uUgh2ZXJzaW9ucxIrCg9uZXh0X3BhZ2VfdG9rZW4YAiABKAxI'
    'AFINbmV4dFBhZ2VUb2tlbogBARIrCgNlbmQYAyABKAsyFC5zdWkucnBjLnYyLlF1ZXJ5RW5kSA'
    'FSA2VuZIgBAUISChBfbmV4dF9wYWdlX3Rva2VuQgYKBF9lbmQ=');

@$core.Deprecated('Use listSystemPackagesRequestDescriptor instead')
const ListSystemPackagesRequest$json = {
  '1': 'ListSystemPackagesRequest',
  '2': [
    {
      '1': 'at_checkpoint',
      '3': 1,
      '4': 1,
      '5': 4,
      '9': 0,
      '10': 'atCheckpoint',
      '17': true
    },
  ],
  '8': [
    {'1': '_at_checkpoint'},
  ],
};

/// Descriptor for `ListSystemPackagesRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listSystemPackagesRequestDescriptor =
    $convert.base64Decode(
        'ChlMaXN0U3lzdGVtUGFja2FnZXNSZXF1ZXN0EigKDWF0X2NoZWNrcG9pbnQYASABKARIAFIMYX'
        'RDaGVja3BvaW50iAEBQhAKDl9hdF9jaGVja3BvaW50');

@$core.Deprecated('Use listSystemPackagesResponseDescriptor instead')
const ListSystemPackagesResponse$json = {
  '1': 'ListSystemPackagesResponse',
  '2': [
    {
      '1': 'system_packages',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.sui.rpc.v2.PackageVersion',
      '10': 'systemPackages'
    },
  ],
};

/// Descriptor for `ListSystemPackagesResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listSystemPackagesResponseDescriptor =
    $convert.base64Decode(
        'ChpMaXN0U3lzdGVtUGFja2FnZXNSZXNwb25zZRJDCg9zeXN0ZW1fcGFja2FnZXMYASADKAsyGi'
        '5zdWkucnBjLnYyLlBhY2thZ2VWZXJzaW9uUg5zeXN0ZW1QYWNrYWdlcw==');

@$core.Deprecated('Use packageVersionDescriptor instead')
const PackageVersion$json = {
  '1': 'PackageVersion',
  '2': [
    {
      '1': 'package_id',
      '3': 1,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'packageId',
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
      '1': 'checkpoint',
      '3': 3,
      '4': 1,
      '5': 4,
      '9': 2,
      '10': 'checkpoint',
      '17': true
    },
    {
      '1': 'cursor',
      '3': 4,
      '4': 1,
      '5': 12,
      '9': 3,
      '10': 'cursor',
      '17': true
    },
    {
      '1': 'original_id',
      '3': 5,
      '4': 1,
      '5': 9,
      '9': 4,
      '10': 'originalId',
      '17': true
    },
  ],
  '8': [
    {'1': '_package_id'},
    {'1': '_version'},
    {'1': '_checkpoint'},
    {'1': '_cursor'},
    {'1': '_original_id'},
  ],
};

/// Descriptor for `PackageVersion`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List packageVersionDescriptor = $convert.base64Decode(
    'Cg5QYWNrYWdlVmVyc2lvbhIiCgpwYWNrYWdlX2lkGAEgASgJSABSCXBhY2thZ2VJZIgBARIdCg'
    'd2ZXJzaW9uGAIgASgESAFSB3ZlcnNpb26IAQESIwoKY2hlY2twb2ludBgDIAEoBEgCUgpjaGVj'
    'a3BvaW50iAEBEhsKBmN1cnNvchgEIAEoDEgDUgZjdXJzb3KIAQESJAoLb3JpZ2luYWxfaWQYBS'
    'ABKAlIBFIKb3JpZ2luYWxJZIgBAUINCgtfcGFja2FnZV9pZEIKCghfdmVyc2lvbkINCgtfY2hl'
    'Y2twb2ludEIJCgdfY3Vyc29yQg4KDF9vcmlnaW5hbF9pZA==');
