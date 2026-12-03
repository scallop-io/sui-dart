// This is a generated file - do not edit.
//
// Generated from sui/rpc/v2/move_package_service.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import 'move_package.pb.dart' as $1;
import 'query_options.pb.dart' as $2;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

enum GetPackageRequest_Selector { version, atCheckpoint, notSet }

class GetPackageRequest extends $pb.GeneratedMessage {
  factory GetPackageRequest({
    $core.String? packageId,
    $fixnum.Int64? version,
    $fixnum.Int64? atCheckpoint,
  }) {
    final result = create();
    if (packageId != null) result.packageId = packageId;
    if (version != null) result.version = version;
    if (atCheckpoint != null) result.atCheckpoint = atCheckpoint;
    return result;
  }

  GetPackageRequest._();

  factory GetPackageRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetPackageRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, GetPackageRequest_Selector>
      _GetPackageRequest_SelectorByTag = {
    2: GetPackageRequest_Selector.version,
    3: GetPackageRequest_Selector.atCheckpoint,
    0: GetPackageRequest_Selector.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetPackageRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..oo(0, [2, 3])
    ..aOS(1, _omitFieldNames ? '' : 'packageId')
    ..a<$fixnum.Int64>(2, _omitFieldNames ? '' : 'version', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'atCheckpoint', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPackageRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPackageRequest copyWith(void Function(GetPackageRequest) updates) =>
      super.copyWith((message) => updates(message as GetPackageRequest))
          as GetPackageRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetPackageRequest create() => GetPackageRequest._();
  @$core.override
  GetPackageRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GetPackageRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetPackageRequest>(create);
  static GetPackageRequest? _defaultInstance;

  @$pb.TagNumber(2)
  @$pb.TagNumber(3)
  GetPackageRequest_Selector whichSelector() =>
      _GetPackageRequest_SelectorByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(2)
  @$pb.TagNumber(3)
  void clearSelector() => $_clearField($_whichOneof(0));

  /// Required. The `storage_id` of any version of the requested package.
  ///
  /// When no `selector` is set, the package stored at exactly this id is
  /// returned. When a `selector` is set, `package_id` only identifies the
  /// package's upgrade lineage (via its original id), and the selected
  /// version within that lineage is returned.
  @$pb.TagNumber(1)
  $core.String get packageId => $_getSZ(0);
  @$pb.TagNumber(1)
  set packageId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPackageId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPackageId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get version => $_getI64(1);
  @$pb.TagNumber(2)
  set version($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasVersion() => $_has(1);
  @$pb.TagNumber(2)
  void clearVersion() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get atCheckpoint => $_getI64(2);
  @$pb.TagNumber(3)
  set atCheckpoint($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAtCheckpoint() => $_has(2);
  @$pb.TagNumber(3)
  void clearAtCheckpoint() => $_clearField(3);
}

class GetPackageResponse extends $pb.GeneratedMessage {
  factory GetPackageResponse({
    $1.Package? package,
  }) {
    final result = create();
    if (package != null) result.package = package;
    return result;
  }

  GetPackageResponse._();

  factory GetPackageResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetPackageResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetPackageResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..aOM<$1.Package>(1, _omitFieldNames ? '' : 'package',
        subBuilder: $1.Package.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPackageResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPackageResponse copyWith(void Function(GetPackageResponse) updates) =>
      super.copyWith((message) => updates(message as GetPackageResponse))
          as GetPackageResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetPackageResponse create() => GetPackageResponse._();
  @$core.override
  GetPackageResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GetPackageResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetPackageResponse>(create);
  static GetPackageResponse? _defaultInstance;

  /// The package.
  @$pb.TagNumber(1)
  $1.Package get package => $_getN(0);
  @$pb.TagNumber(1)
  set package($1.Package value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasPackage() => $_has(0);
  @$pb.TagNumber(1)
  void clearPackage() => $_clearField(1);
  @$pb.TagNumber(1)
  $1.Package ensurePackage() => $_ensure(0);
}

class GetDatatypeRequest extends $pb.GeneratedMessage {
  factory GetDatatypeRequest({
    $core.String? packageId,
    $core.String? moduleName,
    $core.String? name,
  }) {
    final result = create();
    if (packageId != null) result.packageId = packageId;
    if (moduleName != null) result.moduleName = moduleName;
    if (name != null) result.name = name;
    return result;
  }

  GetDatatypeRequest._();

  factory GetDatatypeRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetDatatypeRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetDatatypeRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'packageId')
    ..aOS(2, _omitFieldNames ? '' : 'moduleName')
    ..aOS(3, _omitFieldNames ? '' : 'name')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetDatatypeRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetDatatypeRequest copyWith(void Function(GetDatatypeRequest) updates) =>
      super.copyWith((message) => updates(message as GetDatatypeRequest))
          as GetDatatypeRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetDatatypeRequest create() => GetDatatypeRequest._();
  @$core.override
  GetDatatypeRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GetDatatypeRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetDatatypeRequest>(create);
  static GetDatatypeRequest? _defaultInstance;

  /// Required. The `storage_id` of the requested package.
  @$pb.TagNumber(1)
  $core.String get packageId => $_getSZ(0);
  @$pb.TagNumber(1)
  set packageId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPackageId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPackageId() => $_clearField(1);

  /// Required. The name of the requested module.
  @$pb.TagNumber(2)
  $core.String get moduleName => $_getSZ(1);
  @$pb.TagNumber(2)
  set moduleName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasModuleName() => $_has(1);
  @$pb.TagNumber(2)
  void clearModuleName() => $_clearField(2);

  /// Required. The name of the requested datatype.
  @$pb.TagNumber(3)
  $core.String get name => $_getSZ(2);
  @$pb.TagNumber(3)
  set name($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasName() => $_has(2);
  @$pb.TagNumber(3)
  void clearName() => $_clearField(3);
}

class GetDatatypeResponse extends $pb.GeneratedMessage {
  factory GetDatatypeResponse({
    $1.DatatypeDescriptor? datatype,
  }) {
    final result = create();
    if (datatype != null) result.datatype = datatype;
    return result;
  }

  GetDatatypeResponse._();

  factory GetDatatypeResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetDatatypeResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetDatatypeResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..aOM<$1.DatatypeDescriptor>(1, _omitFieldNames ? '' : 'datatype',
        subBuilder: $1.DatatypeDescriptor.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetDatatypeResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetDatatypeResponse copyWith(void Function(GetDatatypeResponse) updates) =>
      super.copyWith((message) => updates(message as GetDatatypeResponse))
          as GetDatatypeResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetDatatypeResponse create() => GetDatatypeResponse._();
  @$core.override
  GetDatatypeResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GetDatatypeResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetDatatypeResponse>(create);
  static GetDatatypeResponse? _defaultInstance;

  /// The datatype.
  @$pb.TagNumber(1)
  $1.DatatypeDescriptor get datatype => $_getN(0);
  @$pb.TagNumber(1)
  set datatype($1.DatatypeDescriptor value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasDatatype() => $_has(0);
  @$pb.TagNumber(1)
  void clearDatatype() => $_clearField(1);
  @$pb.TagNumber(1)
  $1.DatatypeDescriptor ensureDatatype() => $_ensure(0);
}

class GetFunctionRequest extends $pb.GeneratedMessage {
  factory GetFunctionRequest({
    $core.String? packageId,
    $core.String? moduleName,
    $core.String? name,
  }) {
    final result = create();
    if (packageId != null) result.packageId = packageId;
    if (moduleName != null) result.moduleName = moduleName;
    if (name != null) result.name = name;
    return result;
  }

  GetFunctionRequest._();

  factory GetFunctionRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetFunctionRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetFunctionRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'packageId')
    ..aOS(2, _omitFieldNames ? '' : 'moduleName')
    ..aOS(3, _omitFieldNames ? '' : 'name')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetFunctionRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetFunctionRequest copyWith(void Function(GetFunctionRequest) updates) =>
      super.copyWith((message) => updates(message as GetFunctionRequest))
          as GetFunctionRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetFunctionRequest create() => GetFunctionRequest._();
  @$core.override
  GetFunctionRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GetFunctionRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetFunctionRequest>(create);
  static GetFunctionRequest? _defaultInstance;

  /// Required. The `storage_id` of the requested package.
  @$pb.TagNumber(1)
  $core.String get packageId => $_getSZ(0);
  @$pb.TagNumber(1)
  set packageId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPackageId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPackageId() => $_clearField(1);

  /// Required. The name of the requested module.
  @$pb.TagNumber(2)
  $core.String get moduleName => $_getSZ(1);
  @$pb.TagNumber(2)
  set moduleName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasModuleName() => $_has(1);
  @$pb.TagNumber(2)
  void clearModuleName() => $_clearField(2);

  /// Required. The name of the requested function.
  @$pb.TagNumber(3)
  $core.String get name => $_getSZ(2);
  @$pb.TagNumber(3)
  set name($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasName() => $_has(2);
  @$pb.TagNumber(3)
  void clearName() => $_clearField(3);
}

class GetFunctionResponse extends $pb.GeneratedMessage {
  factory GetFunctionResponse({
    $1.FunctionDescriptor? function,
  }) {
    final result = create();
    if (function != null) result.function = function;
    return result;
  }

  GetFunctionResponse._();

  factory GetFunctionResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetFunctionResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetFunctionResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..aOM<$1.FunctionDescriptor>(1, _omitFieldNames ? '' : 'function',
        subBuilder: $1.FunctionDescriptor.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetFunctionResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetFunctionResponse copyWith(void Function(GetFunctionResponse) updates) =>
      super.copyWith((message) => updates(message as GetFunctionResponse))
          as GetFunctionResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetFunctionResponse create() => GetFunctionResponse._();
  @$core.override
  GetFunctionResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GetFunctionResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetFunctionResponse>(create);
  static GetFunctionResponse? _defaultInstance;

  /// The function.
  @$pb.TagNumber(1)
  $1.FunctionDescriptor get function => $_getN(0);
  @$pb.TagNumber(1)
  set function($1.FunctionDescriptor value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasFunction() => $_has(0);
  @$pb.TagNumber(1)
  void clearFunction() => $_clearField(1);
  @$pb.TagNumber(1)
  $1.FunctionDescriptor ensureFunction() => $_ensure(0);
}

/// Servers without the indexes this method needs fail it with `UNIMPLEMENTED`
/// and reason `NOT_SERVED_HERE`. Servers may fail any `ListPackageVersions`
/// request with `UNAVAILABLE` and reason `NOT_READY` while they rebuild history
/// after restoring from a snapshot.
class ListPackageVersionsRequest extends $pb.GeneratedMessage {
  factory ListPackageVersionsRequest({
    $core.String? packageId,
    $core.int? pageSize,
    $core.List<$core.int>? pageToken,
    $2.QueryOptions? options,
    $fixnum.Int64? startVersion,
    $fixnum.Int64? endVersion,
    $fixnum.Int64? startCheckpoint,
    $fixnum.Int64? endCheckpoint,
  }) {
    final result = create();
    if (packageId != null) result.packageId = packageId;
    if (pageSize != null) result.pageSize = pageSize;
    if (pageToken != null) result.pageToken = pageToken;
    if (options != null) result.options = options;
    if (startVersion != null) result.startVersion = startVersion;
    if (endVersion != null) result.endVersion = endVersion;
    if (startCheckpoint != null) result.startCheckpoint = startCheckpoint;
    if (endCheckpoint != null) result.endCheckpoint = endCheckpoint;
    return result;
  }

  ListPackageVersionsRequest._();

  factory ListPackageVersionsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListPackageVersionsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListPackageVersionsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'packageId')
    ..aI(2, _omitFieldNames ? '' : 'pageSize', fieldType: $pb.PbFieldType.OU3)
    ..a<$core.List<$core.int>>(
        3, _omitFieldNames ? '' : 'pageToken', $pb.PbFieldType.OY)
    ..aOM<$2.QueryOptions>(5, _omitFieldNames ? '' : 'options',
        subBuilder: $2.QueryOptions.create)
    ..a<$fixnum.Int64>(
        6, _omitFieldNames ? '' : 'startVersion', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        7, _omitFieldNames ? '' : 'endVersion', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        8, _omitFieldNames ? '' : 'startCheckpoint', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        9, _omitFieldNames ? '' : 'endCheckpoint', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListPackageVersionsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListPackageVersionsRequest copyWith(
          void Function(ListPackageVersionsRequest) updates) =>
      super.copyWith(
              (message) => updates(message as ListPackageVersionsRequest))
          as ListPackageVersionsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListPackageVersionsRequest create() => ListPackageVersionsRequest._();
  @$core.override
  ListPackageVersionsRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static ListPackageVersionsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListPackageVersionsRequest>(create);
  static ListPackageVersionsRequest? _defaultInstance;

  /// The `storage_id` of any version of a package, to list the versions of
  /// that package's upgrade lineage. When unset, the request lists the
  /// versions of every package by publish checkpoint (see `options`).
  @$pb.TagNumber(1)
  $core.String get packageId => $_getSZ(0);
  @$pb.TagNumber(1)
  set packageId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPackageId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPackageId() => $_clearField(1);

  /// The maximum number of versions to return. The service may return fewer than this value.
  /// If unspecified, at most `1000` entries will be returned.
  /// The maximum value is `10000`; values above `10000` will be coerced to `10000`.
  ///
  /// New clients use `options`. Must be unset when `package_id` is unset or
  /// the request sets `options`, `start_version`, `end_version`,
  /// `start_checkpoint` or `end_checkpoint` (`INVALID_ARGUMENT` otherwise).
  @$pb.TagNumber(2)
  $core.int get pageSize => $_getIZ(1);
  @$pb.TagNumber(2)
  set pageSize($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPageSize() => $_has(1);
  @$pb.TagNumber(2)
  void clearPageSize() => $_clearField(2);

  /// A page token, received from a previous `ListPackageVersions` call.
  /// Provide this to retrieve the subsequent page.
  ///
  /// When paginating, all other parameters provided to `ListPackageVersions` must
  /// match the call that provided the page token.
  ///
  /// A page token names the first version of the next page, so the client
  /// holds the version below it. A page token naming a version past what this
  /// server has indexed gets an empty page without `next_page_token`. A page
  /// token whose next page would skip versions the server does not retain
  /// fails with `OUT_OF_RANGE` (see `options`).
  ///
  /// New clients use `options`. Must be unset when `package_id` is unset or
  /// the request sets `options`, `start_version`, `end_version`,
  /// `start_checkpoint` or `end_checkpoint` (`INVALID_ARGUMENT` otherwise).
  @$pb.TagNumber(3)
  $core.List<$core.int> get pageToken => $_getN(2);
  @$pb.TagNumber(3)
  set pageToken($core.List<$core.int> value) => $_setBytes(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPageToken() => $_has(2);
  @$pb.TagNumber(3)
  void clearPageToken() => $_clearField(3);

  /// Optional. Cursor paging (see `QueryOptions`). A request with `package_id`
  /// unset, or with `start_version`, `end_version`, `start_checkpoint` or
  /// `end_checkpoint` set, pages this way even without `options`. `page_size`
  /// and `page_token` must then be unset. Every response sets `end` and never
  /// `next_page_token`. Servers that predate these fields ignore them and
  /// never set `end`.
  ///
  /// With `package_id` set, this listing is ordered by ascending version. With
  /// `package_id` unset, it is ordered by ascending publish checkpoint, then
  /// `original_id`, then version. `limit` defaults to `1000` and is coerced to
  /// at most `10000`. Every page but the last holds `limit` versions. Resume
  /// from the last version's `cursor`, as `after` when ascending or `before`
  /// when descending. A malformed cursor, or one from another listing (of
  /// another package, or of every package when `package_id` is set, or vice
  /// versa), fails with `INVALID_ARGUMENT`. A cursor also records the highest
  /// checkpoint the server that returned it had indexed.
  ///
  /// With `package_id` set, a package this server has not indexed is
  /// `NOT_FOUND`, as in `GetPackage`, unless a cursor comes from a server that
  /// has indexed further; such a cursor is handled as a cursor past the tip.
  ///
  /// Past what this server has indexed, the listing follows the
  /// `LedgerService` `List*` RPCs (see `ErrorReason.ABOVE_LATEST_AVAILABLE`).
  /// A descending listing fails with `OUT_OF_RANGE` when its `end_checkpoint`
  /// is above `firstUnavailableCheckpoint` (one above the highest checkpoint
  /// the server has indexed), or, with `end_checkpoint` unset, when its
  /// `start_checkpoint` is at or above `firstUnavailableCheckpoint` or a
  /// cursor names a version this server has not indexed. An ascending listing
  /// is never refused for these: unless `end_version` or a `before` cursor
  /// ends it first, it lists through the highest indexed checkpoint and ends
  /// with `QUERY_END_REASON_LEDGER_TIP`.
  ///
  /// On a server that prunes history, a listing of one package in cursor
  /// paging with `start_checkpoint` unset covers only the versions the server
  /// stores: a version range that starts below the oldest of them starts at
  /// it, so a descending listing without an `after` cursor ends there with a
  /// short last page, and one with only a `before` cursor at or below that
  /// version lists nothing. Nothing marks that version as different from a
  /// package's first version.
  ///
  /// A request that continues a listing names a version the client already
  /// holds: the version an `after` cursor names, or the version below a
  /// `page_token`'s. When the range starts just above that version (no higher
  /// `start_version` or `start_checkpoint` bounds it) and versions between it
  /// and the oldest version the server stores are gone, the request fails with
  /// `OUT_OF_RANGE` and reason `BELOW_EARLIEST_AVAILABLE` in either ordering
  /// rather than skip them. Such a listing can only be completed from a server
  /// that retains those versions.
  @$pb.TagNumber(5)
  $2.QueryOptions get options => $_getN(3);
  @$pb.TagNumber(5)
  set options($2.QueryOptions value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasOptions() => $_has(3);
  @$pb.TagNumber(5)
  void clearOptions() => $_clearField(5);
  @$pb.TagNumber(5)
  $2.QueryOptions ensureOptions() => $_ensure(3);

  /// Optional. Start of the version range to list (inclusive). Intersects with
  /// every other bound. Must be unset when `package_id` is unset.
  @$pb.TagNumber(6)
  $fixnum.Int64 get startVersion => $_getI64(4);
  @$pb.TagNumber(6)
  set startVersion($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(6)
  $core.bool hasStartVersion() => $_has(4);
  @$pb.TagNumber(6)
  void clearStartVersion() => $_clearField(6);

  /// Optional. End of the version range to list (exclusive). Intersects with
  /// every other bound. Below `start_version` it fails with
  /// `INVALID_ARGUMENT`; equal to it, the range lists nothing. Must be unset
  /// when `package_id` is unset.
  @$pb.TagNumber(7)
  $fixnum.Int64 get endVersion => $_getI64(5);
  @$pb.TagNumber(7)
  set endVersion($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(7)
  $core.bool hasEndVersion() => $_has(5);
  @$pb.TagNumber(7)
  void clearEndVersion() => $_clearField(7);

  /// Optional. Start of the checkpoint range to list (inclusive): only
  /// versions published in this checkpoint or later. The listing covers the
  /// versions published in the range, not the packages' state at one
  /// checkpoint. Intersects with every other bound. Unless the range is
  /// empty, servers that prune history fail with `OUT_OF_RANGE` and reason
  /// `BELOW_EARLIEST_AVAILABLE` for a checkpoint below the lowest one they can
  /// list every publish from, unless an `after` cursor bounds the listing at
  /// or above that checkpoint.
  ///
  /// In a listing of every package, if unset, the listing starts at that
  /// checkpoint, which is genesis on servers that keep full history, and
  /// covers the publishes from that checkpoint on: a descending listing
  /// without an `after` cursor at or above that checkpoint ends there with a
  /// short last page. With `start_checkpoint` unset, a listing in either
  /// order after an `after` cursor below that checkpoint fails with
  /// `OUT_OF_RANGE` and reason `BELOW_EARLIEST_AVAILABLE` rather than skip
  /// the publishes in between. A `before` cursor below that checkpoint leaves
  /// nothing to list.
  ///
  /// Servers that predate this field fail requests with `package_id` unset
  /// with `INVALID_ARGUMENT`.
  @$pb.TagNumber(8)
  $fixnum.Int64 get startCheckpoint => $_getI64(6);
  @$pb.TagNumber(8)
  set startCheckpoint($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(8)
  $core.bool hasStartCheckpoint() => $_has(6);
  @$pb.TagNumber(8)
  void clearStartCheckpoint() => $_clearField(8);

  /// Optional. End of the checkpoint range to list (exclusive): only versions
  /// published before this checkpoint. Below `start_checkpoint` it fails with
  /// `INVALID_ARGUMENT`; equal to it, the range lists nothing and is never
  /// refused as pruned. If unset, the range ends at the highest checkpoint the
  /// server has indexed. In a request with no lower bound of its own (no
  /// `start_checkpoint` and no `after` cursor), an `end_checkpoint` at or
  /// below the lowest checkpoint the server can list every publish from fails
  /// with `OUT_OF_RANGE` and reason `BELOW_EARLIEST_AVAILABLE`.
  ///
  /// With `end_checkpoint` set, `QUERY_END_REASON_LEDGER_TIP` means the server
  /// stopped at its highest indexed checkpoint, short of `end_checkpoint`:
  /// retry later or on another replica.
  @$pb.TagNumber(9)
  $fixnum.Int64 get endCheckpoint => $_getI64(7);
  @$pb.TagNumber(9)
  set endCheckpoint($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(9)
  $core.bool hasEndCheckpoint() => $_has(7);
  @$pb.TagNumber(9)
  void clearEndCheckpoint() => $_clearField(9);
}

class ListPackageVersionsResponse extends $pb.GeneratedMessage {
  factory ListPackageVersionsResponse({
    $core.Iterable<PackageVersion>? versions,
    $core.List<$core.int>? nextPageToken,
    $2.QueryEnd? end,
  }) {
    final result = create();
    if (versions != null) result.versions.addAll(versions);
    if (nextPageToken != null) result.nextPageToken = nextPageToken;
    if (end != null) result.end = end;
    return result;
  }

  ListPackageVersionsResponse._();

  factory ListPackageVersionsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListPackageVersionsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListPackageVersionsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..pPM<PackageVersion>(1, _omitFieldNames ? '' : 'versions',
        subBuilder: PackageVersion.create)
    ..a<$core.List<$core.int>>(
        2, _omitFieldNames ? '' : 'nextPageToken', $pb.PbFieldType.OY)
    ..aOM<$2.QueryEnd>(3, _omitFieldNames ? '' : 'end',
        subBuilder: $2.QueryEnd.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListPackageVersionsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListPackageVersionsResponse copyWith(
          void Function(ListPackageVersionsResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ListPackageVersionsResponse))
          as ListPackageVersionsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListPackageVersionsResponse create() =>
      ListPackageVersionsResponse._();
  @$core.override
  ListPackageVersionsResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static ListPackageVersionsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListPackageVersionsResponse>(create);
  static ListPackageVersionsResponse? _defaultInstance;

  /// The listed versions in this listing's order (see
  /// `ListPackageVersionsRequest.options`), or in reverse when
  /// `options.ordering` is `ORDERING_DESCENDING`.
  @$pb.TagNumber(1)
  $pb.PbList<PackageVersion> get versions => $_getList(0);

  /// A token, which can be sent as `page_token` to retrieve the next page.
  /// If this field is omitted, there are no subsequent pages. Never set in
  /// cursor paging (see `ListPackageVersionsRequest.options`).
  @$pb.TagNumber(2)
  $core.List<$core.int> get nextPageToken => $_getN(1);
  @$pb.TagNumber(2)
  set nextPageToken($core.List<$core.int> value) => $_setBytes(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNextPageToken() => $_has(1);
  @$pb.TagNumber(2)
  void clearNextPageToken() => $_clearField(2);

  /// Set on every response in cursor paging (see
  /// `ListPackageVersionsRequest.options`), and never otherwise. A full page
  /// ends with `QUERY_END_REASON_ITEM_LIMIT`; a shorter one, the last, with:
  ///
  /// - `QUERY_END_REASON_CHECKPOINT_BOUND`: reached `end_version` or
  ///   `start_version`, the end of the checkpoint range, or, descending, the
  ///   package's first version (on a server that prunes history, the oldest
  ///   version it stores) or, listing every package, the lowest checkpoint
  ///   the server can list every publish from.
  /// - `QUERY_END_REASON_CURSOR_BOUND`: reached the far cursor (`before`
  ///   ascending, `after` descending).
  /// - `QUERY_END_REASON_LEDGER_TIP`: an ascending listing reached the highest
  ///   checkpoint the server has indexed, below `end_checkpoint` if set; later
  ///   publishes can extend it.
  @$pb.TagNumber(3)
  $2.QueryEnd get end => $_getN(2);
  @$pb.TagNumber(3)
  set end($2.QueryEnd value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasEnd() => $_has(2);
  @$pb.TagNumber(3)
  void clearEnd() => $_clearField(3);
  @$pb.TagNumber(3)
  $2.QueryEnd ensureEnd() => $_ensure(2);
}

class ListSystemPackagesRequest extends $pb.GeneratedMessage {
  factory ListSystemPackagesRequest({
    $fixnum.Int64? atCheckpoint,
  }) {
    final result = create();
    if (atCheckpoint != null) result.atCheckpoint = atCheckpoint;
    return result;
  }

  ListSystemPackagesRequest._();

  factory ListSystemPackagesRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListSystemPackagesRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListSystemPackagesRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..a<$fixnum.Int64>(
        1, _omitFieldNames ? '' : 'atCheckpoint', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListSystemPackagesRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListSystemPackagesRequest copyWith(
          void Function(ListSystemPackagesRequest) updates) =>
      super.copyWith((message) => updates(message as ListSystemPackagesRequest))
          as ListSystemPackagesRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListSystemPackagesRequest create() => ListSystemPackagesRequest._();
  @$core.override
  ListSystemPackagesRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static ListSystemPackagesRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListSystemPackagesRequest>(create);
  static ListSystemPackagesRequest? _defaultInstance;

  /// Optional. Return the system packages as of the end of this checkpoint.
  /// If unset, return the latest set as of the highest checkpoint the server
  /// has indexed.
  ///
  /// Outside the checkpoints the server has indexed, it fails as a request
  /// pinned to a checkpoint (see `ErrorReason.ABOVE_LATEST_AVAILABLE` and
  /// `BELOW_EARLIEST_AVAILABLE`). Servers without RPC indexes fail the request
  /// with `UNIMPLEMENTED` and reason `NOT_SERVED_HERE`, with or without
  /// `at_checkpoint`. Servers may fail it with `UNAVAILABLE` and reason
  /// `NOT_READY` while their index is empty or they rebuild history after
  /// restoring from a snapshot. Any of these fails the whole request, so a
  /// successful response is the complete set.
  @$pb.TagNumber(1)
  $fixnum.Int64 get atCheckpoint => $_getI64(0);
  @$pb.TagNumber(1)
  set atCheckpoint($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAtCheckpoint() => $_has(0);
  @$pb.TagNumber(1)
  void clearAtCheckpoint() => $_clearField(1);
}

class ListSystemPackagesResponse extends $pb.GeneratedMessage {
  factory ListSystemPackagesResponse({
    $core.Iterable<PackageVersion>? systemPackages,
  }) {
    final result = create();
    if (systemPackages != null) result.systemPackages.addAll(systemPackages);
    return result;
  }

  ListSystemPackagesResponse._();

  factory ListSystemPackagesResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListSystemPackagesResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListSystemPackagesResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..pPM<PackageVersion>(1, _omitFieldNames ? '' : 'systemPackages',
        subBuilder: PackageVersion.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListSystemPackagesResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListSystemPackagesResponse copyWith(
          void Function(ListSystemPackagesResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ListSystemPackagesResponse))
          as ListSystemPackagesResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListSystemPackagesResponse create() => ListSystemPackagesResponse._();
  @$core.override
  ListSystemPackagesResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static ListSystemPackagesResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListSystemPackagesResponse>(create);
  static ListSystemPackagesResponse? _defaultInstance;

  /// The system packages that existed at the end of `at_checkpoint`, or of the
  /// highest checkpoint the server has indexed if it is unset, ordered by
  /// `package_id`, each at its latest version by then. System packages are
  /// upgraded in place, so `original_id` equals `package_id`. `checkpoint` may
  /// be unset as `PackageVersion.checkpoint` describes; `cursor` is never set.
  @$pb.TagNumber(1)
  $pb.PbList<PackageVersion> get systemPackages => $_getList(0);
}

/// A simplified representation of a package version
class PackageVersion extends $pb.GeneratedMessage {
  factory PackageVersion({
    $core.String? packageId,
    $fixnum.Int64? version,
    $fixnum.Int64? checkpoint,
    $core.List<$core.int>? cursor,
    $core.String? originalId,
  }) {
    final result = create();
    if (packageId != null) result.packageId = packageId;
    if (version != null) result.version = version;
    if (checkpoint != null) result.checkpoint = checkpoint;
    if (cursor != null) result.cursor = cursor;
    if (originalId != null) result.originalId = originalId;
    return result;
  }

  PackageVersion._();

  factory PackageVersion.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory PackageVersion.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PackageVersion',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'packageId')
    ..a<$fixnum.Int64>(2, _omitFieldNames ? '' : 'version', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'checkpoint', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$core.List<$core.int>>(
        4, _omitFieldNames ? '' : 'cursor', $pb.PbFieldType.OY)
    ..aOS(5, _omitFieldNames ? '' : 'originalId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PackageVersion clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PackageVersion copyWith(void Function(PackageVersion) updates) =>
      super.copyWith((message) => updates(message as PackageVersion))
          as PackageVersion;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PackageVersion create() => PackageVersion._();
  @$core.override
  PackageVersion createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static PackageVersion getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PackageVersion>(create);
  static PackageVersion? _defaultInstance;

  /// The storage ID of this package version
  @$pb.TagNumber(1)
  $core.String get packageId => $_getSZ(0);
  @$pb.TagNumber(1)
  set packageId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPackageId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPackageId() => $_clearField(1);

  /// The version number
  @$pb.TagNumber(2)
  $fixnum.Int64 get version => $_getI64(1);
  @$pb.TagNumber(2)
  set version($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasVersion() => $_has(1);
  @$pb.TagNumber(2)
  void clearVersion() => $_clearField(2);

  /// The checkpoint in which this version was published. Servers that prune
  /// history may leave this unset for versions published before their lowest
  /// available checkpoint.
  @$pb.TagNumber(3)
  $fixnum.Int64 get checkpoint => $_getI64(2);
  @$pb.TagNumber(3)
  set checkpoint($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCheckpoint() => $_has(2);
  @$pb.TagNumber(3)
  void clearCheckpoint() => $_clearField(3);

  /// The opaque position of this version in the listing, for use as
  /// `ListPackageVersionsRequest.options.after` or `options.before`.
  @$pb.TagNumber(4)
  $core.List<$core.int> get cursor => $_getN(3);
  @$pb.TagNumber(4)
  set cursor($core.List<$core.int> value) => $_setBytes(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCursor() => $_has(3);
  @$pb.TagNumber(4)
  void clearCursor() => $_clearField(4);

  /// The `original_id` of this version's package: the `storage_id` of its
  /// first version, shared by every version in its upgrade lineage.
  @$pb.TagNumber(5)
  $core.String get originalId => $_getSZ(4);
  @$pb.TagNumber(5)
  set originalId($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasOriginalId() => $_has(4);
  @$pb.TagNumber(5)
  void clearOriginalId() => $_clearField(5);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
