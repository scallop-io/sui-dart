// This is a generated file - do not edit.
//
// Generated from sui/rpc/v2/ledger_service.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;
import 'package:protobuf/well_known_types/google/protobuf/field_mask.pb.dart'
    as $2;
import 'package:protobuf/well_known_types/google/protobuf/timestamp.pb.dart'
    as $1;

import '../../../google/rpc/status.pb.dart' as $4;
import 'checkpoint.pb.dart' as $7;
import 'epoch.pb.dart' as $8;
import 'event.pb.dart' as $11;
import 'executed_transaction.pb.dart' as $6;
import 'filter.pb.dart' as $10;
import 'ledger_service.pbenum.dart';
import 'object.pb.dart' as $3;
import 'protocol_config.pb.dart' as $9;
import 'query_options.pb.dart' as $5;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'ledger_service.pbenum.dart';

class GetServiceInfoRequest extends $pb.GeneratedMessage {
  factory GetServiceInfoRequest() => create();

  GetServiceInfoRequest._();

  factory GetServiceInfoRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetServiceInfoRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetServiceInfoRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetServiceInfoRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetServiceInfoRequest copyWith(
          void Function(GetServiceInfoRequest) updates) =>
      super.copyWith((message) => updates(message as GetServiceInfoRequest))
          as GetServiceInfoRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetServiceInfoRequest create() => GetServiceInfoRequest._();
  @$core.override
  GetServiceInfoRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GetServiceInfoRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetServiceInfoRequest>(create);
  static GetServiceInfoRequest? _defaultInstance;
}

class GetServiceInfoResponse extends $pb.GeneratedMessage {
  factory GetServiceInfoResponse({
    $core.String? chainId,
    $core.String? chain,
    $fixnum.Int64? epoch,
    $fixnum.Int64? checkpointHeight,
    $1.Timestamp? timestamp,
    $fixnum.Int64? lowestAvailableCheckpoint,
    $fixnum.Int64? lowestAvailableCheckpointObjects,
    $core.String? server,
  }) {
    final result = create();
    if (chainId != null) result.chainId = chainId;
    if (chain != null) result.chain = chain;
    if (epoch != null) result.epoch = epoch;
    if (checkpointHeight != null) result.checkpointHeight = checkpointHeight;
    if (timestamp != null) result.timestamp = timestamp;
    if (lowestAvailableCheckpoint != null)
      result.lowestAvailableCheckpoint = lowestAvailableCheckpoint;
    if (lowestAvailableCheckpointObjects != null)
      result.lowestAvailableCheckpointObjects =
          lowestAvailableCheckpointObjects;
    if (server != null) result.server = server;
    return result;
  }

  GetServiceInfoResponse._();

  factory GetServiceInfoResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetServiceInfoResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetServiceInfoResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'chainId')
    ..aOS(2, _omitFieldNames ? '' : 'chain')
    ..a<$fixnum.Int64>(3, _omitFieldNames ? '' : 'epoch', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        4, _omitFieldNames ? '' : 'checkpointHeight', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOM<$1.Timestamp>(5, _omitFieldNames ? '' : 'timestamp',
        subBuilder: $1.Timestamp.create)
    ..a<$fixnum.Int64>(6, _omitFieldNames ? '' : 'lowestAvailableCheckpoint',
        $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        7,
        _omitFieldNames ? '' : 'lowestAvailableCheckpointObjects',
        $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(8, _omitFieldNames ? '' : 'server')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetServiceInfoResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetServiceInfoResponse copyWith(
          void Function(GetServiceInfoResponse) updates) =>
      super.copyWith((message) => updates(message as GetServiceInfoResponse))
          as GetServiceInfoResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetServiceInfoResponse create() => GetServiceInfoResponse._();
  @$core.override
  GetServiceInfoResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GetServiceInfoResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetServiceInfoResponse>(create);
  static GetServiceInfoResponse? _defaultInstance;

  /// The chain identifier of the chain that this node is on.
  ///
  /// The chain identifier is the digest of the genesis checkpoint, the
  /// checkpoint with sequence number 0.
  @$pb.TagNumber(1)
  $core.String get chainId => $_getSZ(0);
  @$pb.TagNumber(1)
  set chainId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasChainId() => $_has(0);
  @$pb.TagNumber(1)
  void clearChainId() => $_clearField(1);

  /// Human-readable name of the chain that this node is on.
  ///
  /// This is intended to be a human-readable name like `mainnet`, `testnet`, and so on.
  @$pb.TagNumber(2)
  $core.String get chain => $_getSZ(1);
  @$pb.TagNumber(2)
  set chain($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasChain() => $_has(1);
  @$pb.TagNumber(2)
  void clearChain() => $_clearField(2);

  /// Current epoch of the node based on its highest executed checkpoint.
  @$pb.TagNumber(3)
  $fixnum.Int64 get epoch => $_getI64(2);
  @$pb.TagNumber(3)
  set epoch($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasEpoch() => $_has(2);
  @$pb.TagNumber(3)
  void clearEpoch() => $_clearField(3);

  /// Checkpoint height of the most recently executed checkpoint.
  @$pb.TagNumber(4)
  $fixnum.Int64 get checkpointHeight => $_getI64(3);
  @$pb.TagNumber(4)
  set checkpointHeight($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCheckpointHeight() => $_has(3);
  @$pb.TagNumber(4)
  void clearCheckpointHeight() => $_clearField(4);

  /// Unix timestamp of the most recently executed checkpoint.
  @$pb.TagNumber(5)
  $1.Timestamp get timestamp => $_getN(4);
  @$pb.TagNumber(5)
  set timestamp($1.Timestamp value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasTimestamp() => $_has(4);
  @$pb.TagNumber(5)
  void clearTimestamp() => $_clearField(5);
  @$pb.TagNumber(5)
  $1.Timestamp ensureTimestamp() => $_ensure(4);

  /// The lowest checkpoint for which checkpoints and transaction data are available.
  @$pb.TagNumber(6)
  $fixnum.Int64 get lowestAvailableCheckpoint => $_getI64(5);
  @$pb.TagNumber(6)
  set lowestAvailableCheckpoint($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasLowestAvailableCheckpoint() => $_has(5);
  @$pb.TagNumber(6)
  void clearLowestAvailableCheckpoint() => $_clearField(6);

  /// The lowest checkpoint for which object data is available.
  @$pb.TagNumber(7)
  $fixnum.Int64 get lowestAvailableCheckpointObjects => $_getI64(6);
  @$pb.TagNumber(7)
  set lowestAvailableCheckpointObjects($fixnum.Int64 value) =>
      $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasLowestAvailableCheckpointObjects() => $_has(6);
  @$pb.TagNumber(7)
  void clearLowestAvailableCheckpointObjects() => $_clearField(7);

  /// Software version of the service. Similar to the `server` http header.
  @$pb.TagNumber(8)
  $core.String get server => $_getSZ(7);
  @$pb.TagNumber(8)
  set server($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasServer() => $_has(7);
  @$pb.TagNumber(8)
  void clearServer() => $_clearField(8);
}

/// A request that resolves to a version where the object was deleted or
/// wrapped fails with `NOT_FOUND`, with reason `OBJECT_REMOVED` when the server
/// can find the removal.
class GetObjectRequest extends $pb.GeneratedMessage {
  factory GetObjectRequest({
    $core.String? objectId,
    $fixnum.Int64? version,
    $2.FieldMask? readMask,
    $fixnum.Int64? atCheckpoint,
    $fixnum.Int64? maxVersion,
  }) {
    final result = create();
    if (objectId != null) result.objectId = objectId;
    if (version != null) result.version = version;
    if (readMask != null) result.readMask = readMask;
    if (atCheckpoint != null) result.atCheckpoint = atCheckpoint;
    if (maxVersion != null) result.maxVersion = maxVersion;
    return result;
  }

  GetObjectRequest._();

  factory GetObjectRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetObjectRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetObjectRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'objectId')
    ..a<$fixnum.Int64>(2, _omitFieldNames ? '' : 'version', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOM<$2.FieldMask>(3, _omitFieldNames ? '' : 'readMask',
        subBuilder: $2.FieldMask.create)
    ..a<$fixnum.Int64>(
        4, _omitFieldNames ? '' : 'atCheckpoint', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        5, _omitFieldNames ? '' : 'maxVersion', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetObjectRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetObjectRequest copyWith(void Function(GetObjectRequest) updates) =>
      super.copyWith((message) => updates(message as GetObjectRequest))
          as GetObjectRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetObjectRequest create() => GetObjectRequest._();
  @$core.override
  GetObjectRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GetObjectRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetObjectRequest>(create);
  static GetObjectRequest? _defaultInstance;

  /// Required. The `ObjectId` of the requested object.
  @$pb.TagNumber(1)
  $core.String get objectId => $_getSZ(0);
  @$pb.TagNumber(1)
  set objectId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasObjectId() => $_has(0);
  @$pb.TagNumber(1)
  void clearObjectId() => $_clearField(1);

  /// Optional. Request a specific version of the object.
  ///
  /// Mutually exclusive with `max_version`; servers reject a request that sets
  /// both with `INVALID_ARGUMENT`. If none of `version`, `max_version` and
  /// `at_checkpoint` is set and the object is live, the latest version of the
  /// object is returned.
  ///
  /// Servers that prune object history fail with `OUT_OF_RANGE` and reason
  /// `BELOW_EARLIEST_AVAILABLE` for a version they no longer hold. A version
  /// above the object's latest version is `NOT_FOUND`.
  ///
  /// Without `at_checkpoint`, servers that keep only each object's latest
  /// version answer requests for that version, even if the object was deleted
  /// or wrapped at it (`NOT_FOUND`, as described on `GetObjectRequest`), and
  /// fail with `OUT_OF_RANGE` and reason `VERSION_NOT_RETAINED` for any older
  /// version. An object they have no entry for at all is `NOT_FOUND`.
  @$pb.TagNumber(2)
  $fixnum.Int64 get version => $_getI64(1);
  @$pb.TagNumber(2)
  set version($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasVersion() => $_has(1);
  @$pb.TagNumber(2)
  void clearVersion() => $_clearField(2);

  /// Mask specifying which fields to read.
  /// If no mask is specified, defaults to `object_id,version,digest`.
  @$pb.TagNumber(3)
  $2.FieldMask get readMask => $_getN(2);
  @$pb.TagNumber(3)
  set readMask($2.FieldMask value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasReadMask() => $_has(2);
  @$pb.TagNumber(3)
  void clearReadMask() => $_clearField(3);
  @$pb.TagNumber(3)
  $2.FieldMask ensureReadMask() => $_ensure(2);

  /// Optional. Set alone, return the object's state at the end of this
  /// checkpoint. An object deleted or wrapped at or before it (and not since
  /// unwrapped or re-created) is `NOT_FOUND`.
  ///
  /// Combined with `version` or `max_version`, it bounds which versions are
  /// visible: the server resolves the selected version first, then fails with
  /// `NOT_FOUND` if that version was written after `at_checkpoint`, without
  /// falling back to an older visible version. A visible version is returned
  /// even if the object was deleted or wrapped by the end of `at_checkpoint`.
  /// For example, if version 5 was written in checkpoint 10 and version 8 in
  /// checkpoint 20, then on a server that has indexed checkpoint 25,
  /// `max_version: 8` with `at_checkpoint: 15` is `NOT_FOUND`, and with
  /// `at_checkpoint: 25` returns version 8. A server that has indexed only up
  /// to checkpoint 19 selects version 5 and returns it for `at_checkpoint: 15`.
  ///
  /// Outside the checkpoints the server has indexed, it fails as a request
  /// pinned to a checkpoint (see `ErrorReason.ABOVE_LATEST_AVAILABLE` and
  /// `BELOW_EARLIEST_AVAILABLE`).
  ///
  /// Servers that are not set up for reads at a checkpoint fail with
  /// `UNIMPLEMENTED` and reason `NOT_SERVED_HERE`. Servers that cannot serve
  /// them yet, for example while they backfill history, fail with
  /// `UNAVAILABLE` and reason `NOT_READY`. Servers that predate this field
  /// ignore it and answer as if it were unset.
  @$pb.TagNumber(4)
  $fixnum.Int64 get atCheckpoint => $_getI64(3);
  @$pb.TagNumber(4)
  set atCheckpoint($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasAtCheckpoint() => $_has(3);
  @$pb.TagNumber(4)
  void clearAtCheckpoint() => $_clearField(4);

  /// Optional. Return the object's newest version at or below `max_version`.
  /// Without `at_checkpoint`, fullnodes read it from their live state and
  /// kv-rpc reads it at the highest checkpoint it has indexed; with it, both
  /// select among the versions up to the highest checkpoint they have indexed.
  /// Fails with `NOT_FOUND` if there is none, or if the object was deleted or
  /// wrapped at that version. Mutually exclusive with `version`; a request
  /// that sets both fails with `INVALID_ARGUMENT`. Servers that prune object
  /// history fail with `OUT_OF_RANGE` and reason `BELOW_EARLIEST_AVAILABLE`
  /// for a version they no longer hold.
  ///
  /// Servers that are not set up for `max_version` reads, such as fullnodes
  /// without RPC indexes, fail with `UNIMPLEMENTED` and reason
  /// `NOT_SERVED_HERE`. Servers that cannot serve them yet, for example while
  /// they backfill their indexes, fail with `UNAVAILABLE` and reason
  /// `NOT_READY`. Servers that predate this field ignore it and answer as if
  /// it were unset.
  @$pb.TagNumber(5)
  $fixnum.Int64 get maxVersion => $_getI64(4);
  @$pb.TagNumber(5)
  set maxVersion($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasMaxVersion() => $_has(4);
  @$pb.TagNumber(5)
  void clearMaxVersion() => $_clearField(5);
}

class GetObjectResponse extends $pb.GeneratedMessage {
  factory GetObjectResponse({
    $3.Object? object,
  }) {
    final result = create();
    if (object != null) result.object = object;
    return result;
  }

  GetObjectResponse._();

  factory GetObjectResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetObjectResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetObjectResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..aOM<$3.Object>(1, _omitFieldNames ? '' : 'object',
        subBuilder: $3.Object.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetObjectResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetObjectResponse copyWith(void Function(GetObjectResponse) updates) =>
      super.copyWith((message) => updates(message as GetObjectResponse))
          as GetObjectResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetObjectResponse create() => GetObjectResponse._();
  @$core.override
  GetObjectResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GetObjectResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetObjectResponse>(create);
  static GetObjectResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $3.Object get object => $_getN(0);
  @$pb.TagNumber(1)
  set object($3.Object value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasObject() => $_has(0);
  @$pb.TagNumber(1)
  void clearObject() => $_clearField(1);
  @$pb.TagNumber(1)
  $3.Object ensureObject() => $_ensure(0);
}

class BatchGetObjectsRequest extends $pb.GeneratedMessage {
  factory BatchGetObjectsRequest({
    $core.Iterable<GetObjectRequest>? requests,
    $2.FieldMask? readMask,
  }) {
    final result = create();
    if (requests != null) result.requests.addAll(requests);
    if (readMask != null) result.readMask = readMask;
    return result;
  }

  BatchGetObjectsRequest._();

  factory BatchGetObjectsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory BatchGetObjectsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BatchGetObjectsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..pPM<GetObjectRequest>(1, _omitFieldNames ? '' : 'requests',
        subBuilder: GetObjectRequest.create)
    ..aOM<$2.FieldMask>(2, _omitFieldNames ? '' : 'readMask',
        subBuilder: $2.FieldMask.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BatchGetObjectsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BatchGetObjectsRequest copyWith(
          void Function(BatchGetObjectsRequest) updates) =>
      super.copyWith((message) => updates(message as BatchGetObjectsRequest))
          as BatchGetObjectsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static BatchGetObjectsRequest create() => BatchGetObjectsRequest._();
  @$core.override
  BatchGetObjectsRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static BatchGetObjectsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BatchGetObjectsRequest>(create);
  static BatchGetObjectsRequest? _defaultInstance;

  /// The objects to fetch. Each request carries its own `version`,
  /// `max_version` or `at_checkpoint`, so a single batch may read different
  /// objects at different versions or checkpoints. Errors for individual
  /// objects, such as `NOT_FOUND`, are reported per item in the response. A
  /// malformed request, such as one that sets both `version` and
  /// `max_version`, fails the whole batch with `INVALID_ARGUMENT`. If any
  /// request sets `at_checkpoint` or `max_version` and the server cannot serve
  /// such reads, the whole batch fails as `GetObjectRequest` describes for
  /// that field.
  @$pb.TagNumber(1)
  $pb.PbList<GetObjectRequest> get requests => $_getList(0);

  /// Mask specifying which fields to read.
  /// If no mask is specified, defaults to `object_id,version,digest`.
  @$pb.TagNumber(2)
  $2.FieldMask get readMask => $_getN(1);
  @$pb.TagNumber(2)
  set readMask($2.FieldMask value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasReadMask() => $_has(1);
  @$pb.TagNumber(2)
  void clearReadMask() => $_clearField(2);
  @$pb.TagNumber(2)
  $2.FieldMask ensureReadMask() => $_ensure(1);
}

class BatchGetObjectsResponse extends $pb.GeneratedMessage {
  factory BatchGetObjectsResponse({
    $core.Iterable<GetObjectResult>? objects,
  }) {
    final result = create();
    if (objects != null) result.objects.addAll(objects);
    return result;
  }

  BatchGetObjectsResponse._();

  factory BatchGetObjectsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory BatchGetObjectsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BatchGetObjectsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..pPM<GetObjectResult>(1, _omitFieldNames ? '' : 'objects',
        subBuilder: GetObjectResult.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BatchGetObjectsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BatchGetObjectsResponse copyWith(
          void Function(BatchGetObjectsResponse) updates) =>
      super.copyWith((message) => updates(message as BatchGetObjectsResponse))
          as BatchGetObjectsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static BatchGetObjectsResponse create() => BatchGetObjectsResponse._();
  @$core.override
  BatchGetObjectsResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static BatchGetObjectsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BatchGetObjectsResponse>(create);
  static BatchGetObjectsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<GetObjectResult> get objects => $_getList(0);
}

enum GetObjectResult_Result { object, error, notSet }

class GetObjectResult extends $pb.GeneratedMessage {
  factory GetObjectResult({
    $3.Object? object,
    $4.Status? error,
  }) {
    final result = create();
    if (object != null) result.object = object;
    if (error != null) result.error = error;
    return result;
  }

  GetObjectResult._();

  factory GetObjectResult.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetObjectResult.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, GetObjectResult_Result>
      _GetObjectResult_ResultByTag = {
    1: GetObjectResult_Result.object,
    2: GetObjectResult_Result.error,
    0: GetObjectResult_Result.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetObjectResult',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..oo(0, [1, 2])
    ..aOM<$3.Object>(1, _omitFieldNames ? '' : 'object',
        subBuilder: $3.Object.create)
    ..aOM<$4.Status>(2, _omitFieldNames ? '' : 'error',
        subBuilder: $4.Status.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetObjectResult clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetObjectResult copyWith(void Function(GetObjectResult) updates) =>
      super.copyWith((message) => updates(message as GetObjectResult))
          as GetObjectResult;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetObjectResult create() => GetObjectResult._();
  @$core.override
  GetObjectResult createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GetObjectResult getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetObjectResult>(create);
  static GetObjectResult? _defaultInstance;

  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  GetObjectResult_Result whichResult() =>
      _GetObjectResult_ResultByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  void clearResult() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  $3.Object get object => $_getN(0);
  @$pb.TagNumber(1)
  set object($3.Object value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasObject() => $_has(0);
  @$pb.TagNumber(1)
  void clearObject() => $_clearField(1);
  @$pb.TagNumber(1)
  $3.Object ensureObject() => $_ensure(0);

  @$pb.TagNumber(2)
  $4.Status get error => $_getN(1);
  @$pb.TagNumber(2)
  set error($4.Status value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasError() => $_has(1);
  @$pb.TagNumber(2)
  void clearError() => $_clearField(2);
  @$pb.TagNumber(2)
  $4.Status ensureError() => $_ensure(1);
}

/// Request message for LedgerService.ListObjectVersions.
///
/// Lists the object's history, one item per version: a live version or a
/// removal (a version where it was deleted or wrapped). Both count toward
/// `options.limit`, and every bound applies to both. The bounds intersect. An
/// empty result, including for an object that does not exist, ends with
/// `QueryEnd` rather than `NOT_FOUND`. After a removal the object can come back
/// at a higher version, by an unwrap or by being created again under the same
/// ID (dynamic fields, derived objects), and the listing continues with it.
///
/// Past what this server has indexed, the listing follows the other `List*`
/// RPCs (see `ErrorReason.ABOVE_LATEST_AVAILABLE`). A descending listing fails
/// with `OUT_OF_RANGE` / `ABOVE_LATEST_AVAILABLE` when its `end_checkpoint` is
/// above `firstUnavailableCheckpoint` (one above the highest checkpoint the
/// server has indexed); with `end_checkpoint` unset, when its
/// `start_checkpoint` is at or above `firstUnavailableCheckpoint`, its `after`
/// cursor is at or above one past the object's newest version at the highest
/// indexed checkpoint, or its `before` cursor is above that. An ascending
/// listing is never refused for these: it is served from this server's view
/// and, unless `end_version` or `before` ends it first, ends with
/// `QUERY_END_REASON_LEDGER_TIP`; an `after` cursor past the highest indexed
/// checkpoint comes back unchanged as its last `cursor`. A server that prunes
/// history and retains nothing of the object compares the checkpoints the
/// cursors record instead; see below.
///
/// `start_version` and `end_version` may be above the object's newest version
/// without error: a descending listing whose `end_version` is above it starts
/// at the newest version, and a range entirely above it lists nothing.
///
/// A server that prunes history lists only the versions it retains: each
/// object's history from its state at the end of the lowest checkpoint whose
/// object state it keeps. A listing whose version bounds reach below the
/// object's oldest retained version starts there, in either order, and ends as
/// it would if that were the object's first version; nothing in the response
/// marks the difference. An object of which the server retains nothing lists
/// nothing. A client that needs an object's complete history uses a server
/// that does not prune it.
///
/// The lowest `start_checkpoint` this server accepts is one above that lowest
/// checkpoint. An empty range (`end_checkpoint` equal to `start_checkpoint`)
/// lists nothing and is never refused as pruned. Otherwise a lower
/// `start_checkpoint` fails with `OUT_OF_RANGE` / `BELOW_EARLIEST_AVAILABLE`
/// (unless an `after` cursor bounds the listing at or above that lowest
/// start), and so does an `end_checkpoint` at or below it in a request with no
/// lower bound of its own (no `start_checkpoint` and no `after` cursor). Every
/// `BELOW_EARLIEST_AVAILABLE` error of this method reports that lowest
/// `start_checkpoint` as `lowestAvailableCheckpoint`. With `start_checkpoint`
/// set, a listing that pruning overtakes while it streams fails the same way
/// rather than end at the object's oldest retained version.
///
/// A descending listing that resumes from a `before` cursor below the object's
/// oldest retained version gets an empty page that ends normally, as at the
/// object's oldest retained version. So does one for an object of which the
/// server retains nothing.
///
/// A listing bounded below by an `after` cursor, in either order, starts right
/// after the position the cursor names: the item the client holds, or the edge
/// of an earlier listing that returned nothing past it. When that is below the
/// object's oldest retained version, listing from there could leave a gap, so
/// the request fails with `OUT_OF_RANGE` / `BELOW_EARLIEST_AVAILABLE`. So does
/// a request with an `after` cursor for an object of which the server retains
/// nothing. A cursor that marks the edge of an earlier listing, rather than an
/// item, is served instead only when the server can tell that the object had
/// no version after that edge at or below the lowest checkpoint whose object
/// state it keeps, so nothing after it was pruned. The server may return this
/// error even when no version existed between the cursor and the oldest
/// retained one, if it cannot tell. An ascending listing that pruning
/// overtakes while it streams may fail the same way.
///
/// When the range reaches this server's tip (`end_checkpoint` unset or above
/// `firstUnavailableCheckpoint`), a request for an object this server retains
/// nothing of whose cursors all come from a server that has indexed further
/// than this one fails with `OUT_OF_RANGE` / `ABOVE_LATEST_AVAILABLE` (bound
/// "cursor"), in either order, until the server catches up: the object may be
/// newer than this server's tip, or pruned here.
///
/// With `transaction` in `removal_read_mask`, the retained versions start from
/// the higher of that checkpoint and the last checkpoint before this server's
/// removal transactions start, if any, and that higher checkpoint takes its
/// place in the rules above. Above it, a removal whose transaction the server
/// cannot find fails the listing with `INTERNAL`.
///
/// Servers that are not set up for this method, for example without the
/// indexes it needs, fail with `UNIMPLEMENTED` and reason `NOT_SERVED_HERE`.
/// Servers that cannot serve it yet, for example while they backfill those
/// indexes, fail with `UNAVAILABLE` and reason `NOT_READY`.
class ListObjectVersionsRequest extends $pb.GeneratedMessage {
  factory ListObjectVersionsRequest({
    $core.String? objectId,
    $2.FieldMask? readMask,
    $5.QueryOptions? options,
    $fixnum.Int64? startVersion,
    $fixnum.Int64? endVersion,
    $2.FieldMask? removalReadMask,
    $fixnum.Int64? startCheckpoint,
    $fixnum.Int64? endCheckpoint,
  }) {
    final result = create();
    if (objectId != null) result.objectId = objectId;
    if (readMask != null) result.readMask = readMask;
    if (options != null) result.options = options;
    if (startVersion != null) result.startVersion = startVersion;
    if (endVersion != null) result.endVersion = endVersion;
    if (removalReadMask != null) result.removalReadMask = removalReadMask;
    if (startCheckpoint != null) result.startCheckpoint = startCheckpoint;
    if (endCheckpoint != null) result.endCheckpoint = endCheckpoint;
    return result;
  }

  ListObjectVersionsRequest._();

  factory ListObjectVersionsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListObjectVersionsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListObjectVersionsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'objectId')
    ..aOM<$2.FieldMask>(2, _omitFieldNames ? '' : 'readMask',
        subBuilder: $2.FieldMask.create)
    ..aOM<$5.QueryOptions>(3, _omitFieldNames ? '' : 'options',
        subBuilder: $5.QueryOptions.create)
    ..a<$fixnum.Int64>(
        4, _omitFieldNames ? '' : 'startVersion', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        5, _omitFieldNames ? '' : 'endVersion', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOM<$2.FieldMask>(7, _omitFieldNames ? '' : 'removalReadMask',
        subBuilder: $2.FieldMask.create)
    ..a<$fixnum.Int64>(
        8, _omitFieldNames ? '' : 'startCheckpoint', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        9, _omitFieldNames ? '' : 'endCheckpoint', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListObjectVersionsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListObjectVersionsRequest copyWith(
          void Function(ListObjectVersionsRequest) updates) =>
      super.copyWith((message) => updates(message as ListObjectVersionsRequest))
          as ListObjectVersionsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListObjectVersionsRequest create() => ListObjectVersionsRequest._();
  @$core.override
  ListObjectVersionsRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static ListObjectVersionsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListObjectVersionsRequest>(create);
  static ListObjectVersionsRequest? _defaultInstance;

  /// Required. The `ObjectId` of the object whose versions to list.
  @$pb.TagNumber(1)
  $core.String get objectId => $_getSZ(0);
  @$pb.TagNumber(1)
  set objectId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasObjectId() => $_has(0);
  @$pb.TagNumber(1)
  void clearObjectId() => $_clearField(1);

  /// Mask for each live version's `object`. Defaults to
  /// `object_id,version,digest`. Does not apply to `removal`.
  @$pb.TagNumber(2)
  $2.FieldMask get readMask => $_getN(1);
  @$pb.TagNumber(2)
  set readMask($2.FieldMask value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasReadMask() => $_has(1);
  @$pb.TagNumber(2)
  void clearReadMask() => $_clearField(2);
  @$pb.TagNumber(2)
  $2.FieldMask ensureReadMask() => $_ensure(1);

  /// Optional. The listing's order is ascending version. The server sets the
  /// default and maximum `limit`; larger values are coerced to the maximum,
  /// and `0` to `1`. Cursors come from `ListObjectVersionsResponse.cursor` and
  /// are per object: a malformed cursor, or one for another object, fails with
  /// `INVALID_ARGUMENT`. Resume from the last `cursor` received.
  /// A cursor also records the listing's bounding checkpoint: the last
  /// checkpoint of the range when `end_checkpoint` is set and that checkpoint
  /// is indexed, else the highest checkpoint the server that returned it had
  /// indexed.
  @$pb.TagNumber(3)
  $5.QueryOptions get options => $_getN(2);
  @$pb.TagNumber(3)
  set options($5.QueryOptions value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasOptions() => $_has(2);
  @$pb.TagNumber(3)
  void clearOptions() => $_clearField(3);
  @$pb.TagNumber(3)
  $5.QueryOptions ensureOptions() => $_ensure(2);

  /// Optional. Start of the version range to list (inclusive).
  @$pb.TagNumber(4)
  $fixnum.Int64 get startVersion => $_getI64(3);
  @$pb.TagNumber(4)
  set startVersion($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasStartVersion() => $_has(3);
  @$pb.TagNumber(4)
  void clearStartVersion() => $_clearField(4);

  /// Optional. End of the version range to list (exclusive). Below
  /// `start_version` it fails with `INVALID_ARGUMENT`; equal to it, the range
  /// lists nothing.
  @$pb.TagNumber(5)
  $fixnum.Int64 get endVersion => $_getI64(4);
  @$pb.TagNumber(5)
  set endVersion($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasEndVersion() => $_has(4);
  @$pb.TagNumber(5)
  void clearEndVersion() => $_clearField(5);

  /// Mask for each `removal`, with paths `version`, `kind` and `transaction`.
  /// Defaults to `version,kind`.
  @$pb.TagNumber(7)
  $2.FieldMask get removalReadMask => $_getN(5);
  @$pb.TagNumber(7)
  set removalReadMask($2.FieldMask value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasRemovalReadMask() => $_has(5);
  @$pb.TagNumber(7)
  void clearRemovalReadMask() => $_clearField(7);
  @$pb.TagNumber(7)
  $2.FieldMask ensureRemovalReadMask() => $_ensure(5);

  /// Optional. Start of the checkpoint range to list (inclusive): only
  /// versions written in this checkpoint or later. The listing covers the
  /// history written in the range, not the object's state at one checkpoint.
  /// If unset, the listing starts at the object's first version (on a server
  /// that prunes history, its oldest retained version).
  @$pb.TagNumber(8)
  $fixnum.Int64 get startCheckpoint => $_getI64(6);
  @$pb.TagNumber(8)
  set startCheckpoint($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(8)
  $core.bool hasStartCheckpoint() => $_has(6);
  @$pb.TagNumber(8)
  void clearStartCheckpoint() => $_clearField(8);

  /// Optional. End of the checkpoint range to list (exclusive): only versions
  /// written before this checkpoint. Below `start_checkpoint` it fails with
  /// `INVALID_ARGUMENT`; equal to it, the range lists nothing. If unset, the
  /// range ends at the highest checkpoint the server has indexed.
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

enum ListObjectVersionsResponse_Item { object, removal, notSet }

/// Response message for LedgerService.ListObjectVersions.
///
/// Every frame carries a `cursor`. A frame that delivers an item sets `item`,
/// in ascending version order or in reverse for `ORDERING_DESCENDING`. `end`
/// is set exactly once, on the last frame; with `QUERY_END_REASON_ITEM_LIMIT`
/// it rides on the last item's frame, and otherwise the last frame leaves
/// `item` unset. In this listing:
///
/// - `QUERY_END_REASON_CHECKPOINT_BOUND`: reached `end_version` or
///   `start_version`, the end of the checkpoint range, or the object's first
///   version (on a server that prunes history, its oldest retained version).
/// - `QUERY_END_REASON_CURSOR_BOUND`: reached the far cursor (`before`
///   ascending, `after` descending).
/// - `QUERY_END_REASON_LEDGER_TIP`: an ascending listing reached the highest
///   checkpoint the server has indexed, below `end_checkpoint` if set; resume
///   later from the last cursor received.
class ListObjectVersionsResponse extends $pb.GeneratedMessage {
  factory ListObjectVersionsResponse({
    $3.Object? object,
    $core.List<$core.int>? cursor,
    $5.QueryEnd? end,
    ObjectRemoval? removal,
  }) {
    final result = create();
    if (object != null) result.object = object;
    if (cursor != null) result.cursor = cursor;
    if (end != null) result.end = end;
    if (removal != null) result.removal = removal;
    return result;
  }

  ListObjectVersionsResponse._();

  factory ListObjectVersionsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListObjectVersionsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, ListObjectVersionsResponse_Item>
      _ListObjectVersionsResponse_ItemByTag = {
    1: ListObjectVersionsResponse_Item.object,
    4: ListObjectVersionsResponse_Item.removal,
    0: ListObjectVersionsResponse_Item.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListObjectVersionsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..oo(0, [1, 4])
    ..aOM<$3.Object>(1, _omitFieldNames ? '' : 'object',
        subBuilder: $3.Object.create)
    ..a<$core.List<$core.int>>(
        2, _omitFieldNames ? '' : 'cursor', $pb.PbFieldType.OY)
    ..aOM<$5.QueryEnd>(3, _omitFieldNames ? '' : 'end',
        subBuilder: $5.QueryEnd.create)
    ..aOM<ObjectRemoval>(4, _omitFieldNames ? '' : 'removal',
        subBuilder: ObjectRemoval.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListObjectVersionsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListObjectVersionsResponse copyWith(
          void Function(ListObjectVersionsResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ListObjectVersionsResponse))
          as ListObjectVersionsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListObjectVersionsResponse create() => ListObjectVersionsResponse._();
  @$core.override
  ListObjectVersionsResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static ListObjectVersionsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListObjectVersionsResponse>(create);
  static ListObjectVersionsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  @$pb.TagNumber(4)
  ListObjectVersionsResponse_Item whichItem() =>
      _ListObjectVersionsResponse_ItemByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(1)
  @$pb.TagNumber(4)
  void clearItem() => $_clearField($_whichOneof(0));

  /// A live version, with the fields selected by `read_mask`.
  @$pb.TagNumber(1)
  $3.Object get object => $_getN(0);
  @$pb.TagNumber(1)
  set object($3.Object value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasObject() => $_has(0);
  @$pb.TagNumber(1)
  void clearObject() => $_clearField(1);
  @$pb.TagNumber(1)
  $3.Object ensureObject() => $_ensure(0);

  /// The opaque resume position as of this frame, for use as `options.after`
  /// or `options.before`. Set on every frame, including the last. On a frame
  /// that sets `item`, it is that item's position; the last frame carries the
  /// position where the listing stopped, so a listing with no items still
  /// returns a resume cursor, and with `QUERY_END_REASON_CURSOR_BOUND` it is
  /// the far cursor. It records the listing's bounding checkpoint (see
  /// `ListObjectVersionsRequest.options`), not how far the listing has
  /// covered the ledger.
  @$pb.TagNumber(2)
  $core.List<$core.int> get cursor => $_getN(1);
  @$pb.TagNumber(2)
  set cursor($core.List<$core.int> value) => $_setBytes(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCursor() => $_has(1);
  @$pb.TagNumber(2)
  void clearCursor() => $_clearField(2);

  /// Set exactly once, on the final frame of a successful stream.
  @$pb.TagNumber(3)
  $5.QueryEnd get end => $_getN(2);
  @$pb.TagNumber(3)
  set end($5.QueryEnd value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasEnd() => $_has(2);
  @$pb.TagNumber(3)
  void clearEnd() => $_clearField(3);
  @$pb.TagNumber(3)
  $5.QueryEnd ensureEnd() => $_ensure(2);

  /// A version at which the object was deleted or wrapped, with the fields
  /// selected by `removal_read_mask`.
  @$pb.TagNumber(4)
  ObjectRemoval get removal => $_getN(3);
  @$pb.TagNumber(4)
  set removal(ObjectRemoval value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasRemoval() => $_has(3);
  @$pb.TagNumber(4)
  void clearRemoval() => $_clearField(4);
  @$pb.TagNumber(4)
  ObjectRemoval ensureRemoval() => $_ensure(3);
}

/// A version at which an object was deleted or wrapped, listed by
/// `ListObjectVersions`. The object has no contents at this version.
class ObjectRemoval extends $pb.GeneratedMessage {
  factory ObjectRemoval({
    $fixnum.Int64? version,
    ObjectRemoval_Kind? kind,
    $core.String? transaction,
  }) {
    final result = create();
    if (version != null) result.version = version;
    if (kind != null) result.kind = kind;
    if (transaction != null) result.transaction = transaction;
    return result;
  }

  ObjectRemoval._();

  factory ObjectRemoval.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ObjectRemoval.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ObjectRemoval',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'version', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aE<ObjectRemoval_Kind>(2, _omitFieldNames ? '' : 'kind',
        enumValues: ObjectRemoval_Kind.values)
    ..aOS(3, _omitFieldNames ? '' : 'transaction')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ObjectRemoval clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ObjectRemoval copyWith(void Function(ObjectRemoval) updates) =>
      super.copyWith((message) => updates(message as ObjectRemoval))
          as ObjectRemoval;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ObjectRemoval create() => ObjectRemoval._();
  @$core.override
  ObjectRemoval createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static ObjectRemoval getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ObjectRemoval>(create);
  static ObjectRemoval? _defaultInstance;

  /// The version the removing transaction assigned the object.
  @$pb.TagNumber(1)
  $fixnum.Int64 get version => $_getI64(0);
  @$pb.TagNumber(1)
  set version($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasVersion() => $_has(0);
  @$pb.TagNumber(1)
  void clearVersion() => $_clearField(1);

  /// How the object was removed.
  @$pb.TagNumber(2)
  ObjectRemoval_Kind get kind => $_getN(1);
  @$pb.TagNumber(2)
  set kind(ObjectRemoval_Kind value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasKind() => $_has(1);
  @$pb.TagNumber(2)
  void clearKind() => $_clearField(2);

  /// The digest of the transaction that deleted or wrapped the object. Set
  /// only when `ListObjectVersionsRequest.removal_read_mask` selects it, and
  /// then always set.
  @$pb.TagNumber(3)
  $core.String get transaction => $_getSZ(2);
  @$pb.TagNumber(3)
  set transaction($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTransaction() => $_has(2);
  @$pb.TagNumber(3)
  void clearTransaction() => $_clearField(3);
}

/// A server that prunes history refuses a transaction it can place in a
/// checkpoint below its lowest available checkpoint with `OUT_OF_RANGE` and
/// reason `BELOW_EARLIEST_AVAILABLE`. A transaction it can no longer find, or
/// one above its latest checkpoint, is `NOT_FOUND`.
class GetTransactionRequest extends $pb.GeneratedMessage {
  factory GetTransactionRequest({
    $core.String? digest,
    $2.FieldMask? readMask,
  }) {
    final result = create();
    if (digest != null) result.digest = digest;
    if (readMask != null) result.readMask = readMask;
    return result;
  }

  GetTransactionRequest._();

  factory GetTransactionRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetTransactionRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetTransactionRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'digest')
    ..aOM<$2.FieldMask>(2, _omitFieldNames ? '' : 'readMask',
        subBuilder: $2.FieldMask.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetTransactionRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetTransactionRequest copyWith(
          void Function(GetTransactionRequest) updates) =>
      super.copyWith((message) => updates(message as GetTransactionRequest))
          as GetTransactionRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetTransactionRequest create() => GetTransactionRequest._();
  @$core.override
  GetTransactionRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GetTransactionRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetTransactionRequest>(create);
  static GetTransactionRequest? _defaultInstance;

  /// Required. The digest of the requested transaction.
  @$pb.TagNumber(1)
  $core.String get digest => $_getSZ(0);
  @$pb.TagNumber(1)
  set digest($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDigest() => $_has(0);
  @$pb.TagNumber(1)
  void clearDigest() => $_clearField(1);

  /// Mask specifying which fields to read.
  /// If no mask is specified, defaults to `digest`.
  @$pb.TagNumber(2)
  $2.FieldMask get readMask => $_getN(1);
  @$pb.TagNumber(2)
  set readMask($2.FieldMask value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasReadMask() => $_has(1);
  @$pb.TagNumber(2)
  void clearReadMask() => $_clearField(2);
  @$pb.TagNumber(2)
  $2.FieldMask ensureReadMask() => $_ensure(1);
}

class GetTransactionResponse extends $pb.GeneratedMessage {
  factory GetTransactionResponse({
    $6.ExecutedTransaction? transaction,
  }) {
    final result = create();
    if (transaction != null) result.transaction = transaction;
    return result;
  }

  GetTransactionResponse._();

  factory GetTransactionResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetTransactionResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetTransactionResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..aOM<$6.ExecutedTransaction>(1, _omitFieldNames ? '' : 'transaction',
        subBuilder: $6.ExecutedTransaction.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetTransactionResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetTransactionResponse copyWith(
          void Function(GetTransactionResponse) updates) =>
      super.copyWith((message) => updates(message as GetTransactionResponse))
          as GetTransactionResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetTransactionResponse create() => GetTransactionResponse._();
  @$core.override
  GetTransactionResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GetTransactionResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetTransactionResponse>(create);
  static GetTransactionResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $6.ExecutedTransaction get transaction => $_getN(0);
  @$pb.TagNumber(1)
  set transaction($6.ExecutedTransaction value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTransaction() => $_has(0);
  @$pb.TagNumber(1)
  void clearTransaction() => $_clearField(1);
  @$pb.TagNumber(1)
  $6.ExecutedTransaction ensureTransaction() => $_ensure(0);
}

/// Each transaction is answered as by `GetTransaction`, in its own result.
class BatchGetTransactionsRequest extends $pb.GeneratedMessage {
  factory BatchGetTransactionsRequest({
    $core.Iterable<$core.String>? digests,
    $2.FieldMask? readMask,
  }) {
    final result = create();
    if (digests != null) result.digests.addAll(digests);
    if (readMask != null) result.readMask = readMask;
    return result;
  }

  BatchGetTransactionsRequest._();

  factory BatchGetTransactionsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory BatchGetTransactionsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BatchGetTransactionsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..pPS(1, _omitFieldNames ? '' : 'digests')
    ..aOM<$2.FieldMask>(2, _omitFieldNames ? '' : 'readMask',
        subBuilder: $2.FieldMask.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BatchGetTransactionsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BatchGetTransactionsRequest copyWith(
          void Function(BatchGetTransactionsRequest) updates) =>
      super.copyWith(
              (message) => updates(message as BatchGetTransactionsRequest))
          as BatchGetTransactionsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static BatchGetTransactionsRequest create() =>
      BatchGetTransactionsRequest._();
  @$core.override
  BatchGetTransactionsRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static BatchGetTransactionsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BatchGetTransactionsRequest>(create);
  static BatchGetTransactionsRequest? _defaultInstance;

  /// Required. The digests of the requested transactions.
  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get digests => $_getList(0);

  /// Mask specifying which fields to read.
  /// If no mask is specified, defaults to `digest`.
  @$pb.TagNumber(2)
  $2.FieldMask get readMask => $_getN(1);
  @$pb.TagNumber(2)
  set readMask($2.FieldMask value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasReadMask() => $_has(1);
  @$pb.TagNumber(2)
  void clearReadMask() => $_clearField(2);
  @$pb.TagNumber(2)
  $2.FieldMask ensureReadMask() => $_ensure(1);
}

class BatchGetTransactionsResponse extends $pb.GeneratedMessage {
  factory BatchGetTransactionsResponse({
    $core.Iterable<GetTransactionResult>? transactions,
  }) {
    final result = create();
    if (transactions != null) result.transactions.addAll(transactions);
    return result;
  }

  BatchGetTransactionsResponse._();

  factory BatchGetTransactionsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory BatchGetTransactionsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BatchGetTransactionsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..pPM<GetTransactionResult>(1, _omitFieldNames ? '' : 'transactions',
        subBuilder: GetTransactionResult.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BatchGetTransactionsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BatchGetTransactionsResponse copyWith(
          void Function(BatchGetTransactionsResponse) updates) =>
      super.copyWith(
              (message) => updates(message as BatchGetTransactionsResponse))
          as BatchGetTransactionsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static BatchGetTransactionsResponse create() =>
      BatchGetTransactionsResponse._();
  @$core.override
  BatchGetTransactionsResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static BatchGetTransactionsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BatchGetTransactionsResponse>(create);
  static BatchGetTransactionsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<GetTransactionResult> get transactions => $_getList(0);
}

enum GetTransactionResult_Result { transaction, error, notSet }

class GetTransactionResult extends $pb.GeneratedMessage {
  factory GetTransactionResult({
    $6.ExecutedTransaction? transaction,
    $4.Status? error,
  }) {
    final result = create();
    if (transaction != null) result.transaction = transaction;
    if (error != null) result.error = error;
    return result;
  }

  GetTransactionResult._();

  factory GetTransactionResult.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetTransactionResult.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, GetTransactionResult_Result>
      _GetTransactionResult_ResultByTag = {
    1: GetTransactionResult_Result.transaction,
    2: GetTransactionResult_Result.error,
    0: GetTransactionResult_Result.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetTransactionResult',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..oo(0, [1, 2])
    ..aOM<$6.ExecutedTransaction>(1, _omitFieldNames ? '' : 'transaction',
        subBuilder: $6.ExecutedTransaction.create)
    ..aOM<$4.Status>(2, _omitFieldNames ? '' : 'error',
        subBuilder: $4.Status.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetTransactionResult clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetTransactionResult copyWith(void Function(GetTransactionResult) updates) =>
      super.copyWith((message) => updates(message as GetTransactionResult))
          as GetTransactionResult;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetTransactionResult create() => GetTransactionResult._();
  @$core.override
  GetTransactionResult createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GetTransactionResult getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetTransactionResult>(create);
  static GetTransactionResult? _defaultInstance;

  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  GetTransactionResult_Result whichResult() =>
      _GetTransactionResult_ResultByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  void clearResult() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  $6.ExecutedTransaction get transaction => $_getN(0);
  @$pb.TagNumber(1)
  set transaction($6.ExecutedTransaction value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTransaction() => $_has(0);
  @$pb.TagNumber(1)
  void clearTransaction() => $_clearField(1);
  @$pb.TagNumber(1)
  $6.ExecutedTransaction ensureTransaction() => $_ensure(0);

  @$pb.TagNumber(2)
  $4.Status get error => $_getN(1);
  @$pb.TagNumber(2)
  set error($4.Status value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasError() => $_has(1);
  @$pb.TagNumber(2)
  void clearError() => $_clearField(2);
  @$pb.TagNumber(2)
  $4.Status ensureError() => $_ensure(1);
}

enum GetCheckpointRequest_CheckpointId { sequenceNumber, digest, notSet }

/// A server that prunes history refuses a checkpoint below its lowest
/// available checkpoint with `OUT_OF_RANGE` and reason
/// `BELOW_EARLIEST_AVAILABLE`: by `sequence_number` always, by `digest` while
/// it can still find the checkpoint. A digest it can no longer find is
/// `NOT_FOUND`.
class GetCheckpointRequest extends $pb.GeneratedMessage {
  factory GetCheckpointRequest({
    $fixnum.Int64? sequenceNumber,
    $core.String? digest,
    $2.FieldMask? readMask,
  }) {
    final result = create();
    if (sequenceNumber != null) result.sequenceNumber = sequenceNumber;
    if (digest != null) result.digest = digest;
    if (readMask != null) result.readMask = readMask;
    return result;
  }

  GetCheckpointRequest._();

  factory GetCheckpointRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetCheckpointRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, GetCheckpointRequest_CheckpointId>
      _GetCheckpointRequest_CheckpointIdByTag = {
    1: GetCheckpointRequest_CheckpointId.sequenceNumber,
    2: GetCheckpointRequest_CheckpointId.digest,
    0: GetCheckpointRequest_CheckpointId.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetCheckpointRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..oo(0, [1, 2])
    ..a<$fixnum.Int64>(
        1, _omitFieldNames ? '' : 'sequenceNumber', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(2, _omitFieldNames ? '' : 'digest')
    ..aOM<$2.FieldMask>(3, _omitFieldNames ? '' : 'readMask',
        subBuilder: $2.FieldMask.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetCheckpointRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetCheckpointRequest copyWith(void Function(GetCheckpointRequest) updates) =>
      super.copyWith((message) => updates(message as GetCheckpointRequest))
          as GetCheckpointRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetCheckpointRequest create() => GetCheckpointRequest._();
  @$core.override
  GetCheckpointRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GetCheckpointRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetCheckpointRequest>(create);
  static GetCheckpointRequest? _defaultInstance;

  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  GetCheckpointRequest_CheckpointId whichCheckpointId() =>
      _GetCheckpointRequest_CheckpointIdByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  void clearCheckpointId() => $_clearField($_whichOneof(0));

  /// The sequence number of the requested checkpoint.
  @$pb.TagNumber(1)
  $fixnum.Int64 get sequenceNumber => $_getI64(0);
  @$pb.TagNumber(1)
  set sequenceNumber($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSequenceNumber() => $_has(0);
  @$pb.TagNumber(1)
  void clearSequenceNumber() => $_clearField(1);

  /// The digest of the requested checkpoint.
  @$pb.TagNumber(2)
  $core.String get digest => $_getSZ(1);
  @$pb.TagNumber(2)
  set digest($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDigest() => $_has(1);
  @$pb.TagNumber(2)
  void clearDigest() => $_clearField(2);

  /// Mask specifying which fields to read.
  /// If no mask is specified, defaults to `sequence_number,digest`.
  @$pb.TagNumber(3)
  $2.FieldMask get readMask => $_getN(2);
  @$pb.TagNumber(3)
  set readMask($2.FieldMask value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasReadMask() => $_has(2);
  @$pb.TagNumber(3)
  void clearReadMask() => $_clearField(3);
  @$pb.TagNumber(3)
  $2.FieldMask ensureReadMask() => $_ensure(2);
}

class GetCheckpointResponse extends $pb.GeneratedMessage {
  factory GetCheckpointResponse({
    $7.Checkpoint? checkpoint,
  }) {
    final result = create();
    if (checkpoint != null) result.checkpoint = checkpoint;
    return result;
  }

  GetCheckpointResponse._();

  factory GetCheckpointResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetCheckpointResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetCheckpointResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..aOM<$7.Checkpoint>(1, _omitFieldNames ? '' : 'checkpoint',
        subBuilder: $7.Checkpoint.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetCheckpointResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetCheckpointResponse copyWith(
          void Function(GetCheckpointResponse) updates) =>
      super.copyWith((message) => updates(message as GetCheckpointResponse))
          as GetCheckpointResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetCheckpointResponse create() => GetCheckpointResponse._();
  @$core.override
  GetCheckpointResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GetCheckpointResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetCheckpointResponse>(create);
  static GetCheckpointResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $7.Checkpoint get checkpoint => $_getN(0);
  @$pb.TagNumber(1)
  set checkpoint($7.Checkpoint value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasCheckpoint() => $_has(0);
  @$pb.TagNumber(1)
  void clearCheckpoint() => $_clearField(1);
  @$pb.TagNumber(1)
  $7.Checkpoint ensureCheckpoint() => $_ensure(0);
}

class GetEpochRequest extends $pb.GeneratedMessage {
  factory GetEpochRequest({
    $fixnum.Int64? epoch,
    $2.FieldMask? readMask,
  }) {
    final result = create();
    if (epoch != null) result.epoch = epoch;
    if (readMask != null) result.readMask = readMask;
    return result;
  }

  GetEpochRequest._();

  factory GetEpochRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetEpochRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetEpochRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'epoch', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOM<$2.FieldMask>(2, _omitFieldNames ? '' : 'readMask',
        subBuilder: $2.FieldMask.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetEpochRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetEpochRequest copyWith(void Function(GetEpochRequest) updates) =>
      super.copyWith((message) => updates(message as GetEpochRequest))
          as GetEpochRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetEpochRequest create() => GetEpochRequest._();
  @$core.override
  GetEpochRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GetEpochRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetEpochRequest>(create);
  static GetEpochRequest? _defaultInstance;

  /// The requested epoch. If unset, the current epoch: on fullnodes the epoch
  /// of their live state, and on kv-rpc the epoch of the highest checkpoint it
  /// has indexed. Apart from a fullnode's live epoch, which it answers even
  /// before its RPC index records it, an epoch the server has not reached or
  /// has not indexed fails with `NOT_FOUND`. Servers without RPC indexes fail
  /// a request for a past epoch with `UNIMPLEMENTED` and reason
  /// `NOT_SERVED_HERE`.
  @$pb.TagNumber(1)
  $fixnum.Int64 get epoch => $_getI64(0);
  @$pb.TagNumber(1)
  set epoch($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasEpoch() => $_has(0);
  @$pb.TagNumber(1)
  void clearEpoch() => $_clearField(1);

  /// Mask specifying which fields to read. If no mask is specified, defaults
  /// to `epoch`, `first_checkpoint`, `last_checkpoint`, `start`, `end`,
  /// `reference_gas_price` and `protocol_config.protocol_version`.
  @$pb.TagNumber(2)
  $2.FieldMask get readMask => $_getN(1);
  @$pb.TagNumber(2)
  set readMask($2.FieldMask value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasReadMask() => $_has(1);
  @$pb.TagNumber(2)
  void clearReadMask() => $_clearField(2);
  @$pb.TagNumber(2)
  $2.FieldMask ensureReadMask() => $_ensure(1);
}

class GetEpochResponse extends $pb.GeneratedMessage {
  factory GetEpochResponse({
    $8.Epoch? epoch,
  }) {
    final result = create();
    if (epoch != null) result.epoch = epoch;
    return result;
  }

  GetEpochResponse._();

  factory GetEpochResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetEpochResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetEpochResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..aOM<$8.Epoch>(1, _omitFieldNames ? '' : 'epoch',
        subBuilder: $8.Epoch.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetEpochResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetEpochResponse copyWith(void Function(GetEpochResponse) updates) =>
      super.copyWith((message) => updates(message as GetEpochResponse))
          as GetEpochResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetEpochResponse create() => GetEpochResponse._();
  @$core.override
  GetEpochResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GetEpochResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetEpochResponse>(create);
  static GetEpochResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $8.Epoch get epoch => $_getN(0);
  @$pb.TagNumber(1)
  set epoch($8.Epoch value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasEpoch() => $_has(0);
  @$pb.TagNumber(1)
  void clearEpoch() => $_clearField(1);
  @$pb.TagNumber(1)
  $8.Epoch ensureEpoch() => $_ensure(0);
}

class GetProtocolConfigRequest extends $pb.GeneratedMessage {
  factory GetProtocolConfigRequest({
    $fixnum.Int64? version,
    $2.FieldMask? readMask,
  }) {
    final result = create();
    if (version != null) result.version = version;
    if (readMask != null) result.readMask = readMask;
    return result;
  }

  GetProtocolConfigRequest._();

  factory GetProtocolConfigRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetProtocolConfigRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetProtocolConfigRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'version', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOM<$2.FieldMask>(2, _omitFieldNames ? '' : 'readMask',
        subBuilder: $2.FieldMask.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetProtocolConfigRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetProtocolConfigRequest copyWith(
          void Function(GetProtocolConfigRequest) updates) =>
      super.copyWith((message) => updates(message as GetProtocolConfigRequest))
          as GetProtocolConfigRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetProtocolConfigRequest create() => GetProtocolConfigRequest._();
  @$core.override
  GetProtocolConfigRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GetProtocolConfigRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetProtocolConfigRequest>(create);
  static GetProtocolConfigRequest? _defaultInstance;

  /// The requested protocol version. If unset, the current version (see
  /// `LedgerService.GetProtocolConfig`).
  @$pb.TagNumber(1)
  $fixnum.Int64 get version => $_getI64(0);
  @$pb.TagNumber(1)
  set version($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasVersion() => $_has(0);
  @$pb.TagNumber(1)
  void clearVersion() => $_clearField(1);

  /// Mask specifying which fields to read.
  /// If no mask is specified, defaults to `protocol_version`.
  @$pb.TagNumber(2)
  $2.FieldMask get readMask => $_getN(1);
  @$pb.TagNumber(2)
  set readMask($2.FieldMask value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasReadMask() => $_has(1);
  @$pb.TagNumber(2)
  void clearReadMask() => $_clearField(2);
  @$pb.TagNumber(2)
  $2.FieldMask ensureReadMask() => $_ensure(1);
}

class GetProtocolConfigResponse extends $pb.GeneratedMessage {
  factory GetProtocolConfigResponse({
    $9.ProtocolConfig? protocolConfig,
  }) {
    final result = create();
    if (protocolConfig != null) result.protocolConfig = protocolConfig;
    return result;
  }

  GetProtocolConfigResponse._();

  factory GetProtocolConfigResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetProtocolConfigResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetProtocolConfigResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..aOM<$9.ProtocolConfig>(1, _omitFieldNames ? '' : 'protocolConfig',
        subBuilder: $9.ProtocolConfig.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetProtocolConfigResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetProtocolConfigResponse copyWith(
          void Function(GetProtocolConfigResponse) updates) =>
      super.copyWith((message) => updates(message as GetProtocolConfigResponse))
          as GetProtocolConfigResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetProtocolConfigResponse create() => GetProtocolConfigResponse._();
  @$core.override
  GetProtocolConfigResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GetProtocolConfigResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetProtocolConfigResponse>(create);
  static GetProtocolConfigResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $9.ProtocolConfig get protocolConfig => $_getN(0);
  @$pb.TagNumber(1)
  set protocolConfig($9.ProtocolConfig value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasProtocolConfig() => $_has(0);
  @$pb.TagNumber(1)
  void clearProtocolConfig() => $_clearField(1);
  @$pb.TagNumber(1)
  $9.ProtocolConfig ensureProtocolConfig() => $_ensure(0);
}

/// Request message for LedgerService.ListCheckpoints.
class ListCheckpointsRequest extends $pb.GeneratedMessage {
  factory ListCheckpointsRequest({
    $2.FieldMask? readMask,
    $fixnum.Int64? startCheckpoint,
    $fixnum.Int64? endCheckpoint,
    $10.TransactionFilter? filter,
    $5.QueryOptions? options,
  }) {
    final result = create();
    if (readMask != null) result.readMask = readMask;
    if (startCheckpoint != null) result.startCheckpoint = startCheckpoint;
    if (endCheckpoint != null) result.endCheckpoint = endCheckpoint;
    if (filter != null) result.filter = filter;
    if (options != null) result.options = options;
    return result;
  }

  ListCheckpointsRequest._();

  factory ListCheckpointsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListCheckpointsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListCheckpointsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..aOM<$2.FieldMask>(1, _omitFieldNames ? '' : 'readMask',
        subBuilder: $2.FieldMask.create)
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'startCheckpoint', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'endCheckpoint', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOM<$10.TransactionFilter>(4, _omitFieldNames ? '' : 'filter',
        subBuilder: $10.TransactionFilter.create)
    ..aOM<$5.QueryOptions>(5, _omitFieldNames ? '' : 'options',
        subBuilder: $5.QueryOptions.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListCheckpointsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListCheckpointsRequest copyWith(
          void Function(ListCheckpointsRequest) updates) =>
      super.copyWith((message) => updates(message as ListCheckpointsRequest))
          as ListCheckpointsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListCheckpointsRequest create() => ListCheckpointsRequest._();
  @$core.override
  ListCheckpointsRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static ListCheckpointsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListCheckpointsRequest>(create);
  static ListCheckpointsRequest? _defaultInstance;

  /// Optional. Mask for specifying which parts of the Checkpoint should be
  /// returned (e.g. summary, contents, signatures).
  @$pb.TagNumber(1)
  $2.FieldMask get readMask => $_getN(0);
  @$pb.TagNumber(1)
  set readMask($2.FieldMask value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasReadMask() => $_has(0);
  @$pb.TagNumber(1)
  void clearReadMask() => $_clearField(1);
  @$pb.TagNumber(1)
  $2.FieldMask ensureReadMask() => $_ensure(0);

  /// Optional. Start of the checkpoint range to query (inclusive). Defaults to
  /// genesis.
  @$pb.TagNumber(2)
  $fixnum.Int64 get startCheckpoint => $_getI64(1);
  @$pb.TagNumber(2)
  set startCheckpoint($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasStartCheckpoint() => $_has(1);
  @$pb.TagNumber(2)
  void clearStartCheckpoint() => $_clearField(2);

  /// Optional. End of the checkpoint range to query (exclusive). Defaults to the
  /// current indexed ledger tip.
  @$pb.TagNumber(3)
  $fixnum.Int64 get endCheckpoint => $_getI64(2);
  @$pb.TagNumber(3)
  set endCheckpoint($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasEndCheckpoint() => $_has(2);
  @$pb.TagNumber(3)
  void clearEndCheckpoint() => $_clearField(3);

  /// Optional. DNF filter over indexed transaction dimensions. A checkpoint
  /// matches if any transaction it contains satisfies the filter. If absent,
  /// all checkpoints in the range are returned.
  @$pb.TagNumber(4)
  $10.TransactionFilter get filter => $_getN(3);
  @$pb.TagNumber(4)
  set filter($10.TransactionFilter value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasFilter() => $_has(3);
  @$pb.TagNumber(4)
  void clearFilter() => $_clearField(4);
  @$pb.TagNumber(4)
  $10.TransactionFilter ensureFilter() => $_ensure(3);

  /// Optional cursor-bounded query options. If unspecified, reads in ascending
  /// order with the default item limit. The server enforces a maximum item
  /// limit and silently coerces larger values down to it. To paginate, pass
  /// the last received `Watermark.cursor` as `options.after` (ascending) or
  /// `options.before` (descending) on the next request.
  @$pb.TagNumber(5)
  $5.QueryOptions get options => $_getN(4);
  @$pb.TagNumber(5)
  set options($5.QueryOptions value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasOptions() => $_has(4);
  @$pb.TagNumber(5)
  void clearOptions() => $_clearField(5);
  @$pb.TagNumber(5)
  $5.QueryOptions ensureOptions() => $_ensure(4);
}

/// Response message for LedgerService.ListCheckpoints.
///
/// Every frame carries a `watermark` with a safe resume cursor. A frame
/// with `checkpoint` set delivers one matching item; a frame without it reports
/// scan progress or terminal completion. Watermarks never regress in the
/// requested ordering but may repeat.
///
/// `end` is set exactly once, on the final frame of a successful stream. For
/// `QUERY_END_REASON_ITEM_LIMIT`, that frame also carries the final item. For
/// every other end reason, the final frame has no `checkpoint` payload.
class ListCheckpointsResponse extends $pb.GeneratedMessage {
  factory ListCheckpointsResponse({
    $7.Checkpoint? checkpoint,
    $5.Watermark? watermark,
    $5.QueryEnd? end,
  }) {
    final result = create();
    if (checkpoint != null) result.checkpoint = checkpoint;
    if (watermark != null) result.watermark = watermark;
    if (end != null) result.end = end;
    return result;
  }

  ListCheckpointsResponse._();

  factory ListCheckpointsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListCheckpointsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListCheckpointsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..aOM<$7.Checkpoint>(1, _omitFieldNames ? '' : 'checkpoint',
        subBuilder: $7.Checkpoint.create)
    ..aOM<$5.Watermark>(2, _omitFieldNames ? '' : 'watermark',
        subBuilder: $5.Watermark.create)
    ..aOM<$5.QueryEnd>(3, _omitFieldNames ? '' : 'end',
        subBuilder: $5.QueryEnd.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListCheckpointsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListCheckpointsResponse copyWith(
          void Function(ListCheckpointsResponse) updates) =>
      super.copyWith((message) => updates(message as ListCheckpointsResponse))
          as ListCheckpointsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListCheckpointsResponse create() => ListCheckpointsResponse._();
  @$core.override
  ListCheckpointsResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static ListCheckpointsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListCheckpointsResponse>(create);
  static ListCheckpointsResponse? _defaultInstance;

  /// One matching checkpoint.
  @$pb.TagNumber(1)
  $7.Checkpoint get checkpoint => $_getN(0);
  @$pb.TagNumber(1)
  set checkpoint($7.Checkpoint value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasCheckpoint() => $_has(0);
  @$pb.TagNumber(1)
  void clearCheckpoint() => $_clearField(1);
  @$pb.TagNumber(1)
  $7.Checkpoint ensureCheckpoint() => $_ensure(0);

  /// Progress watermark as of this frame. Present on every frame. A
  /// ScanLimit terminal watermark may repeat the previous frame's cursor when
  /// its authoritative scan frontier was already emitted.
  @$pb.TagNumber(2)
  $5.Watermark get watermark => $_getN(1);
  @$pb.TagNumber(2)
  set watermark($5.Watermark value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasWatermark() => $_has(1);
  @$pb.TagNumber(2)
  void clearWatermark() => $_clearField(2);
  @$pb.TagNumber(2)
  $5.Watermark ensureWatermark() => $_ensure(1);

  /// Set exactly once, on the final frame of a successful query stream.
  @$pb.TagNumber(3)
  $5.QueryEnd get end => $_getN(2);
  @$pb.TagNumber(3)
  set end($5.QueryEnd value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasEnd() => $_has(2);
  @$pb.TagNumber(3)
  void clearEnd() => $_clearField(3);
  @$pb.TagNumber(3)
  $5.QueryEnd ensureEnd() => $_ensure(2);
}

/// Request message for LedgerService.ListTransactions.
class ListTransactionsRequest extends $pb.GeneratedMessage {
  factory ListTransactionsRequest({
    $2.FieldMask? readMask,
    $fixnum.Int64? startCheckpoint,
    $fixnum.Int64? endCheckpoint,
    $10.TransactionFilter? filter,
    $5.QueryOptions? options,
    $fixnum.Int64? startTransactionIndex,
    $fixnum.Int64? endTransactionIndex,
  }) {
    final result = create();
    if (readMask != null) result.readMask = readMask;
    if (startCheckpoint != null) result.startCheckpoint = startCheckpoint;
    if (endCheckpoint != null) result.endCheckpoint = endCheckpoint;
    if (filter != null) result.filter = filter;
    if (options != null) result.options = options;
    if (startTransactionIndex != null)
      result.startTransactionIndex = startTransactionIndex;
    if (endTransactionIndex != null)
      result.endTransactionIndex = endTransactionIndex;
    return result;
  }

  ListTransactionsRequest._();

  factory ListTransactionsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListTransactionsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListTransactionsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..aOM<$2.FieldMask>(1, _omitFieldNames ? '' : 'readMask',
        subBuilder: $2.FieldMask.create)
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'startCheckpoint', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'endCheckpoint', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOM<$10.TransactionFilter>(4, _omitFieldNames ? '' : 'filter',
        subBuilder: $10.TransactionFilter.create)
    ..aOM<$5.QueryOptions>(5, _omitFieldNames ? '' : 'options',
        subBuilder: $5.QueryOptions.create)
    ..a<$fixnum.Int64>(
        6, _omitFieldNames ? '' : 'startTransactionIndex', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        7, _omitFieldNames ? '' : 'endTransactionIndex', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListTransactionsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListTransactionsRequest copyWith(
          void Function(ListTransactionsRequest) updates) =>
      super.copyWith((message) => updates(message as ListTransactionsRequest))
          as ListTransactionsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListTransactionsRequest create() => ListTransactionsRequest._();
  @$core.override
  ListTransactionsRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static ListTransactionsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListTransactionsRequest>(create);
  static ListTransactionsRequest? _defaultInstance;

  /// Optional. Mask for specifying which parts of the ExecutedTransaction
  /// should be returned.
  @$pb.TagNumber(1)
  $2.FieldMask get readMask => $_getN(0);
  @$pb.TagNumber(1)
  set readMask($2.FieldMask value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasReadMask() => $_has(0);
  @$pb.TagNumber(1)
  void clearReadMask() => $_clearField(1);
  @$pb.TagNumber(1)
  $2.FieldMask ensureReadMask() => $_ensure(0);

  /// Optional. Start of the checkpoint range to query (inclusive). Defaults to
  /// genesis.
  @$pb.TagNumber(2)
  $fixnum.Int64 get startCheckpoint => $_getI64(1);
  @$pb.TagNumber(2)
  set startCheckpoint($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasStartCheckpoint() => $_has(1);
  @$pb.TagNumber(2)
  void clearStartCheckpoint() => $_clearField(2);

  /// Optional. End of the checkpoint range to query (exclusive). Defaults to the
  /// current indexed ledger tip.
  @$pb.TagNumber(3)
  $fixnum.Int64 get endCheckpoint => $_getI64(2);
  @$pb.TagNumber(3)
  set endCheckpoint($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasEndCheckpoint() => $_has(2);
  @$pb.TagNumber(3)
  void clearEndCheckpoint() => $_clearField(3);

  /// Optional. DNF filter over indexed dimensions.
  /// If absent, all transactions in the range are returned.
  @$pb.TagNumber(4)
  $10.TransactionFilter get filter => $_getN(3);
  @$pb.TagNumber(4)
  set filter($10.TransactionFilter value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasFilter() => $_has(3);
  @$pb.TagNumber(4)
  void clearFilter() => $_clearField(4);
  @$pb.TagNumber(4)
  $10.TransactionFilter ensureFilter() => $_ensure(3);

  /// Optional cursor-bounded query options. If unspecified, reads in ascending
  /// order with the default item limit. The server enforces a maximum item
  /// limit and silently coerces larger values down to it. To paginate, pass
  /// the last received `Watermark.cursor` as `options.after` (ascending) or
  /// `options.before` (descending) on the next request.
  @$pb.TagNumber(5)
  $5.QueryOptions get options => $_getN(4);
  @$pb.TagNumber(5)
  set options($5.QueryOptions value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasOptions() => $_has(4);
  @$pb.TagNumber(5)
  void clearOptions() => $_clearField(5);
  @$pb.TagNumber(5)
  $5.QueryOptions ensureOptions() => $_ensure(4);

  /// Optional. Transaction position within `start_checkpoint` at which the
  /// query starts (inclusive): within `start_checkpoint`, only transactions
  /// whose `ExecutedTransaction.transaction_index` is at least this value are
  /// returned. Unset starts at the beginning of `start_checkpoint`. An index at
  /// or past the checkpoint's transaction count starts at the next checkpoint.
  /// Requires `start_checkpoint`. When this position leaves transactions of
  /// `start_checkpoint` out, a descending query does not report that checkpoint
  /// as covered in `Watermark.checkpoint`.
  ///
  /// Combines with `options.after` by intersection: the query starts at
  /// whichever of the two is later in ledger order.
  ///
  /// Servers that predate this field ignore it and start at the beginning of
  /// `start_checkpoint`, so clients must still drop transactions before this
  /// position themselves.
  @$pb.TagNumber(6)
  $fixnum.Int64 get startTransactionIndex => $_getI64(5);
  @$pb.TagNumber(6)
  set startTransactionIndex($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasStartTransactionIndex() => $_has(5);
  @$pb.TagNumber(6)
  void clearStartTransactionIndex() => $_clearField(6);

  /// Optional. Transaction position within the last checkpoint of the range,
  /// `end_checkpoint - 1`, at which the query ends (exclusive): within that
  /// checkpoint, only transactions whose `ExecutedTransaction.transaction_index`
  /// is below this value are returned, so 0 returns none of it. Unset ends after
  /// the whole checkpoint. An index at or past the checkpoint's transaction
  /// count ends after the whole checkpoint. Requires `end_checkpoint`. A query
  /// that stops at this position ends with `QUERY_END_REASON_CHECKPOINT_BOUND`.
  /// When this position leaves transactions of that checkpoint out, an
  /// ascending query does not report it as covered in `Watermark.checkpoint`.
  ///
  /// Combines with `options.before` by intersection: the query ends at
  /// whichever of the two is earlier in ledger order.
  ///
  /// Servers that predate this field ignore it and return the whole
  /// checkpoint, so clients must still drop transactions at or after this
  /// position themselves.
  @$pb.TagNumber(7)
  $fixnum.Int64 get endTransactionIndex => $_getI64(6);
  @$pb.TagNumber(7)
  set endTransactionIndex($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasEndTransactionIndex() => $_has(6);
  @$pb.TagNumber(7)
  void clearEndTransactionIndex() => $_clearField(7);
}

/// Response message for LedgerService.ListTransactions.
///
/// Every frame carries a `watermark` with a safe resume cursor. A frame
/// with `transaction` set delivers one matching item; a frame without it reports
/// scan progress or terminal completion. Watermarks never regress in the
/// requested ordering but may repeat.
///
/// `end` is set exactly once, on the final frame of a successful stream. For
/// `QUERY_END_REASON_ITEM_LIMIT`, that frame also carries the final item. For
/// every other end reason, the final frame has no `transaction` payload.
class ListTransactionsResponse extends $pb.GeneratedMessage {
  factory ListTransactionsResponse({
    $6.ExecutedTransaction? transaction,
    $5.Watermark? watermark,
    $5.QueryEnd? end,
  }) {
    final result = create();
    if (transaction != null) result.transaction = transaction;
    if (watermark != null) result.watermark = watermark;
    if (end != null) result.end = end;
    return result;
  }

  ListTransactionsResponse._();

  factory ListTransactionsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListTransactionsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListTransactionsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..aOM<$6.ExecutedTransaction>(1, _omitFieldNames ? '' : 'transaction',
        subBuilder: $6.ExecutedTransaction.create)
    ..aOM<$5.Watermark>(2, _omitFieldNames ? '' : 'watermark',
        subBuilder: $5.Watermark.create)
    ..aOM<$5.QueryEnd>(3, _omitFieldNames ? '' : 'end',
        subBuilder: $5.QueryEnd.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListTransactionsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListTransactionsResponse copyWith(
          void Function(ListTransactionsResponse) updates) =>
      super.copyWith((message) => updates(message as ListTransactionsResponse))
          as ListTransactionsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListTransactionsResponse create() => ListTransactionsResponse._();
  @$core.override
  ListTransactionsResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static ListTransactionsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListTransactionsResponse>(create);
  static ListTransactionsResponse? _defaultInstance;

  /// One matching transaction. Its position within the containing checkpoint
  /// is reported by `ExecutedTransaction.transaction_index`.
  @$pb.TagNumber(1)
  $6.ExecutedTransaction get transaction => $_getN(0);
  @$pb.TagNumber(1)
  set transaction($6.ExecutedTransaction value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTransaction() => $_has(0);
  @$pb.TagNumber(1)
  void clearTransaction() => $_clearField(1);
  @$pb.TagNumber(1)
  $6.ExecutedTransaction ensureTransaction() => $_ensure(0);

  /// Progress watermark as of this frame. Present on every frame. A
  /// ScanLimit terminal watermark may repeat the previous frame's cursor when
  /// its authoritative scan frontier was already emitted.
  @$pb.TagNumber(2)
  $5.Watermark get watermark => $_getN(1);
  @$pb.TagNumber(2)
  set watermark($5.Watermark value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasWatermark() => $_has(1);
  @$pb.TagNumber(2)
  void clearWatermark() => $_clearField(2);
  @$pb.TagNumber(2)
  $5.Watermark ensureWatermark() => $_ensure(1);

  /// Set exactly once, on the final frame of a successful query stream.
  @$pb.TagNumber(3)
  $5.QueryEnd get end => $_getN(2);
  @$pb.TagNumber(3)
  set end($5.QueryEnd value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasEnd() => $_has(2);
  @$pb.TagNumber(3)
  void clearEnd() => $_clearField(3);
  @$pb.TagNumber(3)
  $5.QueryEnd ensureEnd() => $_ensure(2);
}

/// Request message for LedgerService.ListEvents.
class ListEventsRequest extends $pb.GeneratedMessage {
  factory ListEventsRequest({
    $2.FieldMask? readMask,
    $fixnum.Int64? startCheckpoint,
    $fixnum.Int64? endCheckpoint,
    $10.EventFilter? filter,
    $5.QueryOptions? options,
    $fixnum.Int64? startTransactionIndex,
    $core.int? startEventIndex,
    $fixnum.Int64? endTransactionIndex,
    $core.int? endEventIndex,
  }) {
    final result = create();
    if (readMask != null) result.readMask = readMask;
    if (startCheckpoint != null) result.startCheckpoint = startCheckpoint;
    if (endCheckpoint != null) result.endCheckpoint = endCheckpoint;
    if (filter != null) result.filter = filter;
    if (options != null) result.options = options;
    if (startTransactionIndex != null)
      result.startTransactionIndex = startTransactionIndex;
    if (startEventIndex != null) result.startEventIndex = startEventIndex;
    if (endTransactionIndex != null)
      result.endTransactionIndex = endTransactionIndex;
    if (endEventIndex != null) result.endEventIndex = endEventIndex;
    return result;
  }

  ListEventsRequest._();

  factory ListEventsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListEventsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListEventsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..aOM<$2.FieldMask>(1, _omitFieldNames ? '' : 'readMask',
        subBuilder: $2.FieldMask.create)
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'startCheckpoint', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'endCheckpoint', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOM<$10.EventFilter>(4, _omitFieldNames ? '' : 'filter',
        subBuilder: $10.EventFilter.create)
    ..aOM<$5.QueryOptions>(5, _omitFieldNames ? '' : 'options',
        subBuilder: $5.QueryOptions.create)
    ..a<$fixnum.Int64>(
        6, _omitFieldNames ? '' : 'startTransactionIndex', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aI(7, _omitFieldNames ? '' : 'startEventIndex',
        fieldType: $pb.PbFieldType.OU3)
    ..a<$fixnum.Int64>(
        8, _omitFieldNames ? '' : 'endTransactionIndex', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aI(9, _omitFieldNames ? '' : 'endEventIndex',
        fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListEventsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListEventsRequest copyWith(void Function(ListEventsRequest) updates) =>
      super.copyWith((message) => updates(message as ListEventsRequest))
          as ListEventsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListEventsRequest create() => ListEventsRequest._();
  @$core.override
  ListEventsRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static ListEventsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListEventsRequest>(create);
  static ListEventsRequest? _defaultInstance;

  /// Optional. Mask for specifying which parts of the Event should be returned.
  @$pb.TagNumber(1)
  $2.FieldMask get readMask => $_getN(0);
  @$pb.TagNumber(1)
  set readMask($2.FieldMask value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasReadMask() => $_has(0);
  @$pb.TagNumber(1)
  void clearReadMask() => $_clearField(1);
  @$pb.TagNumber(1)
  $2.FieldMask ensureReadMask() => $_ensure(0);

  /// Optional. Start of the checkpoint range to query (inclusive). Defaults to
  /// genesis.
  @$pb.TagNumber(2)
  $fixnum.Int64 get startCheckpoint => $_getI64(1);
  @$pb.TagNumber(2)
  set startCheckpoint($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasStartCheckpoint() => $_has(1);
  @$pb.TagNumber(2)
  void clearStartCheckpoint() => $_clearField(2);

  /// Optional. End of the checkpoint range to query (exclusive). Defaults to the
  /// current indexed ledger tip.
  @$pb.TagNumber(3)
  $fixnum.Int64 get endCheckpoint => $_getI64(2);
  @$pb.TagNumber(3)
  set endCheckpoint($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasEndCheckpoint() => $_has(2);
  @$pb.TagNumber(3)
  void clearEndCheckpoint() => $_clearField(3);

  /// Optional. DNF filter over indexed dimensions.
  /// If absent, all events in the range are returned.
  @$pb.TagNumber(4)
  $10.EventFilter get filter => $_getN(3);
  @$pb.TagNumber(4)
  set filter($10.EventFilter value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasFilter() => $_has(3);
  @$pb.TagNumber(4)
  void clearFilter() => $_clearField(4);
  @$pb.TagNumber(4)
  $10.EventFilter ensureFilter() => $_ensure(3);

  /// Optional cursor-bounded query options. If unspecified, reads in ascending
  /// order with the default item limit. The server enforces a maximum item
  /// limit and silently coerces larger values down to it. To paginate, pass
  /// the last received `Watermark.cursor` as `options.after` (ascending) or
  /// `options.before` (descending) on the next request.
  @$pb.TagNumber(5)
  $5.QueryOptions get options => $_getN(4);
  @$pb.TagNumber(5)
  set options($5.QueryOptions value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasOptions() => $_has(4);
  @$pb.TagNumber(5)
  void clearOptions() => $_clearField(5);
  @$pb.TagNumber(5)
  $5.QueryOptions ensureOptions() => $_ensure(4);

  /// Optional. Transaction position within `start_checkpoint` at which the
  /// query starts (inclusive): within `start_checkpoint`, only events of
  /// transactions whose `Event.transaction_index` is at least this value are
  /// returned. Unset starts at the beginning of `start_checkpoint`. An index at
  /// or past the checkpoint's transaction count starts at the next checkpoint,
  /// ignoring `start_event_index`. Requires `start_checkpoint`. When this
  /// position leaves events of `start_checkpoint` out, a descending query does
  /// not report that checkpoint as covered in `Watermark.checkpoint`.
  ///
  /// Combines with `options.after` by intersection: the query starts at
  /// whichever of the two is later in ledger order.
  ///
  /// Servers that predate this field ignore it and start at the beginning of
  /// `start_checkpoint`, so clients must still drop events before this
  /// position themselves.
  @$pb.TagNumber(6)
  $fixnum.Int64 get startTransactionIndex => $_getI64(5);
  @$pb.TagNumber(6)
  set startTransactionIndex($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasStartTransactionIndex() => $_has(5);
  @$pb.TagNumber(6)
  void clearStartTransactionIndex() => $_clearField(6);

  /// Optional. Event position within the transaction at
  /// `start_transaction_index` at which the query starts (inclusive): within
  /// that transaction, only events whose `Event.event_index` is at least this
  /// value are returned. Unset starts at the transaction's first event. An
  /// index past the transaction's last event starts at the next transaction.
  /// Requires `start_transaction_index`.
  ///
  /// Servers that predate this field ignore it, as for
  /// `start_transaction_index`.
  @$pb.TagNumber(7)
  $core.int get startEventIndex => $_getIZ(6);
  @$pb.TagNumber(7)
  set startEventIndex($core.int value) => $_setUnsignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasStartEventIndex() => $_has(6);
  @$pb.TagNumber(7)
  void clearStartEventIndex() => $_clearField(7);

  /// Optional. Transaction position within the last checkpoint of the range,
  /// `end_checkpoint - 1`, at which the query ends (exclusive): within that
  /// checkpoint, only events of transactions whose `Event.transaction_index` is
  /// below this value are returned, plus, with `end_event_index`, the events
  /// of the transaction at this index that precede it. Unset ends after the
  /// whole checkpoint. An index at or past the checkpoint's transaction count
  /// ends after the whole checkpoint. Requires `end_checkpoint`. A query that
  /// stops at this position ends with `QUERY_END_REASON_CHECKPOINT_BOUND`.
  /// When this position leaves events of that checkpoint out, an ascending
  /// query does not report it as covered in `Watermark.checkpoint`.
  ///
  /// Combines with `options.before` by intersection: the query ends at
  /// whichever of the two is earlier in ledger order.
  ///
  /// Servers that predate this field ignore it and return the whole
  /// checkpoint, so clients must still drop events at or after this position
  /// themselves.
  @$pb.TagNumber(8)
  $fixnum.Int64 get endTransactionIndex => $_getI64(7);
  @$pb.TagNumber(8)
  set endTransactionIndex($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasEndTransactionIndex() => $_has(7);
  @$pb.TagNumber(8)
  void clearEndTransactionIndex() => $_clearField(8);

  /// Optional. Event position within the transaction at
  /// `end_transaction_index` at which the query ends (exclusive): events of
  /// that transaction whose `Event.event_index` is below this value are also
  /// returned. Unset, like 0, returns none of the transaction's events. An
  /// index past the transaction's last event returns all of them. Requires
  /// `end_transaction_index`.
  ///
  /// Servers that predate this field ignore it, as for
  /// `end_transaction_index`.
  @$pb.TagNumber(9)
  $core.int get endEventIndex => $_getIZ(8);
  @$pb.TagNumber(9)
  set endEventIndex($core.int value) => $_setUnsignedInt32(8, value);
  @$pb.TagNumber(9)
  $core.bool hasEndEventIndex() => $_has(8);
  @$pb.TagNumber(9)
  void clearEndEventIndex() => $_clearField(9);
}

/// Response message for LedgerService.ListEvents.
///
/// Every frame carries a `watermark` with a safe resume cursor. A frame
/// with `event` set delivers one matching item; a frame without it reports scan
/// progress or terminal completion. Watermarks never regress in the requested
/// ordering but may repeat.
///
/// `end` is set exactly once, on the final frame of a successful stream. For
/// `QUERY_END_REASON_ITEM_LIMIT`, that frame also carries the final item. For
/// every other end reason, the final frame has no `event` payload.
class ListEventsResponse extends $pb.GeneratedMessage {
  factory ListEventsResponse({
    $11.Event? event,
    $5.Watermark? watermark,
    $5.QueryEnd? end,
  }) {
    final result = create();
    if (event != null) result.event = event;
    if (watermark != null) result.watermark = watermark;
    if (end != null) result.end = end;
    return result;
  }

  ListEventsResponse._();

  factory ListEventsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListEventsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListEventsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..aOM<$11.Event>(1, _omitFieldNames ? '' : 'event',
        subBuilder: $11.Event.create)
    ..aOM<$5.Watermark>(2, _omitFieldNames ? '' : 'watermark',
        subBuilder: $5.Watermark.create)
    ..aOM<$5.QueryEnd>(3, _omitFieldNames ? '' : 'end',
        subBuilder: $5.QueryEnd.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListEventsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListEventsResponse copyWith(void Function(ListEventsResponse) updates) =>
      super.copyWith((message) => updates(message as ListEventsResponse))
          as ListEventsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListEventsResponse create() => ListEventsResponse._();
  @$core.override
  ListEventsResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static ListEventsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListEventsResponse>(create);
  static ListEventsResponse? _defaultInstance;

  /// One matching event. Its ledger position -- containing checkpoint,
  /// emitting transaction digest and offset, and index within that
  /// transaction's event list -- is reported by the corresponding fields on
  /// `Event`.
  @$pb.TagNumber(1)
  $11.Event get event => $_getN(0);
  @$pb.TagNumber(1)
  set event($11.Event value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasEvent() => $_has(0);
  @$pb.TagNumber(1)
  void clearEvent() => $_clearField(1);
  @$pb.TagNumber(1)
  $11.Event ensureEvent() => $_ensure(0);

  /// Progress watermark as of this frame. Present on every frame. A
  /// ScanLimit terminal watermark may repeat the previous frame's cursor when
  /// its authoritative scan frontier was already emitted.
  @$pb.TagNumber(2)
  $5.Watermark get watermark => $_getN(1);
  @$pb.TagNumber(2)
  set watermark($5.Watermark value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasWatermark() => $_has(1);
  @$pb.TagNumber(2)
  void clearWatermark() => $_clearField(2);
  @$pb.TagNumber(2)
  $5.Watermark ensureWatermark() => $_ensure(1);

  /// Set exactly once, on the final frame of a successful query stream.
  @$pb.TagNumber(3)
  $5.QueryEnd get end => $_getN(2);
  @$pb.TagNumber(3)
  set end($5.QueryEnd value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasEnd() => $_has(2);
  @$pb.TagNumber(3)
  void clearEnd() => $_clearField(3);
  @$pb.TagNumber(3)
  $5.QueryEnd ensureEnd() => $_ensure(2);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
