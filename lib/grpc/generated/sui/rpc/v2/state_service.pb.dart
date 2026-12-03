// This is a generated file - do not edit.
//
// Generated from sui/rpc/v2/state_service.proto.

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

import 'bcs.pb.dart' as $5;
import 'filter.pb.dart' as $3;
import 'object.pb.dart' as $4;
import 'owner.pbenum.dart' as $6;
import 'query_options.pb.dart' as $1;
import 'state_service.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'state_service.pbenum.dart';

/// Request message for `NodeService.GetCoinInfo`.
class GetCoinInfoRequest extends $pb.GeneratedMessage {
  factory GetCoinInfoRequest({
    $core.String? coinType,
  }) {
    final result = create();
    if (coinType != null) result.coinType = coinType;
    return result;
  }

  GetCoinInfoRequest._();

  factory GetCoinInfoRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetCoinInfoRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetCoinInfoRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'coinType')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetCoinInfoRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetCoinInfoRequest copyWith(void Function(GetCoinInfoRequest) updates) =>
      super.copyWith((message) => updates(message as GetCoinInfoRequest))
          as GetCoinInfoRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetCoinInfoRequest create() => GetCoinInfoRequest._();
  @$core.override
  GetCoinInfoRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GetCoinInfoRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetCoinInfoRequest>(create);
  static GetCoinInfoRequest? _defaultInstance;

  /// The coin type to request information about
  @$pb.TagNumber(1)
  $core.String get coinType => $_getSZ(0);
  @$pb.TagNumber(1)
  set coinType($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCoinType() => $_has(0);
  @$pb.TagNumber(1)
  void clearCoinType() => $_clearField(1);
}

/// Response message for `NodeService.GetCoinInfo`.
class GetCoinInfoResponse extends $pb.GeneratedMessage {
  factory GetCoinInfoResponse({
    $core.String? coinType,
    CoinMetadata? metadata,
    CoinTreasury? treasury,
    RegulatedCoinMetadata? regulatedMetadata,
  }) {
    final result = create();
    if (coinType != null) result.coinType = coinType;
    if (metadata != null) result.metadata = metadata;
    if (treasury != null) result.treasury = treasury;
    if (regulatedMetadata != null) result.regulatedMetadata = regulatedMetadata;
    return result;
  }

  GetCoinInfoResponse._();

  factory GetCoinInfoResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetCoinInfoResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetCoinInfoResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'coinType')
    ..aOM<CoinMetadata>(2, _omitFieldNames ? '' : 'metadata',
        subBuilder: CoinMetadata.create)
    ..aOM<CoinTreasury>(3, _omitFieldNames ? '' : 'treasury',
        subBuilder: CoinTreasury.create)
    ..aOM<RegulatedCoinMetadata>(4, _omitFieldNames ? '' : 'regulatedMetadata',
        subBuilder: RegulatedCoinMetadata.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetCoinInfoResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetCoinInfoResponse copyWith(void Function(GetCoinInfoResponse) updates) =>
      super.copyWith((message) => updates(message as GetCoinInfoResponse))
          as GetCoinInfoResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetCoinInfoResponse create() => GetCoinInfoResponse._();
  @$core.override
  GetCoinInfoResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GetCoinInfoResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetCoinInfoResponse>(create);
  static GetCoinInfoResponse? _defaultInstance;

  /// Required. The coin type.
  @$pb.TagNumber(1)
  $core.String get coinType => $_getSZ(0);
  @$pb.TagNumber(1)
  set coinType($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCoinType() => $_has(0);
  @$pb.TagNumber(1)
  void clearCoinType() => $_clearField(1);

  /// This field will be populated with information about this coin
  /// type's `0x2::coin::CoinMetadata` if it exists and has not been wrapped.
  @$pb.TagNumber(2)
  CoinMetadata get metadata => $_getN(1);
  @$pb.TagNumber(2)
  set metadata(CoinMetadata value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasMetadata() => $_has(1);
  @$pb.TagNumber(2)
  void clearMetadata() => $_clearField(2);
  @$pb.TagNumber(2)
  CoinMetadata ensureMetadata() => $_ensure(1);

  /// This field will be populated with information about this coin
  /// type's `0x2::coin::TreasuryCap` if it exists and has not been wrapped.
  @$pb.TagNumber(3)
  CoinTreasury get treasury => $_getN(2);
  @$pb.TagNumber(3)
  set treasury(CoinTreasury value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasTreasury() => $_has(2);
  @$pb.TagNumber(3)
  void clearTreasury() => $_clearField(3);
  @$pb.TagNumber(3)
  CoinTreasury ensureTreasury() => $_ensure(2);

  /// If this coin type is a regulated coin, this field will be
  /// populated with information either from its Currency object
  /// in the CoinRegistry, or from its `0x2::coin::RegulatedCoinMetadata`
  /// object for coins that have not been migrated to the CoinRegistry
  ///
  /// If this coin is not known to be regulated, only the
  /// coin_regulated_state field will be populated.
  @$pb.TagNumber(4)
  RegulatedCoinMetadata get regulatedMetadata => $_getN(3);
  @$pb.TagNumber(4)
  set regulatedMetadata(RegulatedCoinMetadata value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasRegulatedMetadata() => $_has(3);
  @$pb.TagNumber(4)
  void clearRegulatedMetadata() => $_clearField(4);
  @$pb.TagNumber(4)
  RegulatedCoinMetadata ensureRegulatedMetadata() => $_ensure(3);
}

/// Metadata for a coin type
class CoinMetadata extends $pb.GeneratedMessage {
  factory CoinMetadata({
    $core.String? id,
    $core.int? decimals,
    $core.String? name,
    $core.String? symbol,
    $core.String? description,
    $core.String? iconUrl,
    $core.String? metadataCapId,
    CoinMetadata_MetadataCapState? metadataCapState,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (decimals != null) result.decimals = decimals;
    if (name != null) result.name = name;
    if (symbol != null) result.symbol = symbol;
    if (description != null) result.description = description;
    if (iconUrl != null) result.iconUrl = iconUrl;
    if (metadataCapId != null) result.metadataCapId = metadataCapId;
    if (metadataCapState != null) result.metadataCapState = metadataCapState;
    return result;
  }

  CoinMetadata._();

  factory CoinMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CoinMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CoinMetadata',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aI(2, _omitFieldNames ? '' : 'decimals', fieldType: $pb.PbFieldType.OU3)
    ..aOS(3, _omitFieldNames ? '' : 'name')
    ..aOS(4, _omitFieldNames ? '' : 'symbol')
    ..aOS(5, _omitFieldNames ? '' : 'description')
    ..aOS(6, _omitFieldNames ? '' : 'iconUrl')
    ..aOS(7, _omitFieldNames ? '' : 'metadataCapId')
    ..aE<CoinMetadata_MetadataCapState>(
        8, _omitFieldNames ? '' : 'metadataCapState',
        enumValues: CoinMetadata_MetadataCapState.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CoinMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CoinMetadata copyWith(void Function(CoinMetadata) updates) =>
      super.copyWith((message) => updates(message as CoinMetadata))
          as CoinMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CoinMetadata create() => CoinMetadata._();
  @$core.override
  CoinMetadata createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static CoinMetadata getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CoinMetadata>(create);
  static CoinMetadata? _defaultInstance;

  /// ObjectId of the `0x2::coin::CoinMetadata` object or
  /// 0x2::sui::coin_registry::Currency object (when registered with CoinRegistry).
  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  /// Number of decimal places to coin uses.
  @$pb.TagNumber(2)
  $core.int get decimals => $_getIZ(1);
  @$pb.TagNumber(2)
  set decimals($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDecimals() => $_has(1);
  @$pb.TagNumber(2)
  void clearDecimals() => $_clearField(2);

  /// Name for the token
  @$pb.TagNumber(3)
  $core.String get name => $_getSZ(2);
  @$pb.TagNumber(3)
  set name($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasName() => $_has(2);
  @$pb.TagNumber(3)
  void clearName() => $_clearField(3);

  /// Symbol for the token
  @$pb.TagNumber(4)
  $core.String get symbol => $_getSZ(3);
  @$pb.TagNumber(4)
  set symbol($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSymbol() => $_has(3);
  @$pb.TagNumber(4)
  void clearSymbol() => $_clearField(4);

  /// Description of the token
  @$pb.TagNumber(5)
  $core.String get description => $_getSZ(4);
  @$pb.TagNumber(5)
  set description($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasDescription() => $_has(4);
  @$pb.TagNumber(5)
  void clearDescription() => $_clearField(5);

  /// URL for the token logo
  @$pb.TagNumber(6)
  $core.String get iconUrl => $_getSZ(5);
  @$pb.TagNumber(6)
  set iconUrl($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasIconUrl() => $_has(5);
  @$pb.TagNumber(6)
  void clearIconUrl() => $_clearField(6);

  /// The MetadataCap ID if it has been claimed for this coin type.
  /// This capability allows updating the coin's metadata fields.
  /// Only populated when metadata is from CoinRegistry.
  @$pb.TagNumber(7)
  $core.String get metadataCapId => $_getSZ(6);
  @$pb.TagNumber(7)
  set metadataCapId($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasMetadataCapId() => $_has(6);
  @$pb.TagNumber(7)
  void clearMetadataCapId() => $_clearField(7);

  /// State of the MetadataCap for this coin type.
  @$pb.TagNumber(8)
  CoinMetadata_MetadataCapState get metadataCapState => $_getN(7);
  @$pb.TagNumber(8)
  set metadataCapState(CoinMetadata_MetadataCapState value) =>
      $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasMetadataCapState() => $_has(7);
  @$pb.TagNumber(8)
  void clearMetadataCapState() => $_clearField(8);
}

/// Information about a coin type's `0x2::coin::TreasuryCap` and its total available supply
class CoinTreasury extends $pb.GeneratedMessage {
  factory CoinTreasury({
    $core.String? id,
    $fixnum.Int64? totalSupply,
    CoinTreasury_SupplyState? supplyState,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (totalSupply != null) result.totalSupply = totalSupply;
    if (supplyState != null) result.supplyState = supplyState;
    return result;
  }

  CoinTreasury._();

  factory CoinTreasury.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CoinTreasury.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CoinTreasury',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'totalSupply', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aE<CoinTreasury_SupplyState>(3, _omitFieldNames ? '' : 'supplyState',
        enumValues: CoinTreasury_SupplyState.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CoinTreasury clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CoinTreasury copyWith(void Function(CoinTreasury) updates) =>
      super.copyWith((message) => updates(message as CoinTreasury))
          as CoinTreasury;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CoinTreasury create() => CoinTreasury._();
  @$core.override
  CoinTreasury createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static CoinTreasury getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CoinTreasury>(create);
  static CoinTreasury? _defaultInstance;

  /// ObjectId of the `0x2::coin::TreasuryCap` object.
  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  /// Total available supply for this coin type.
  @$pb.TagNumber(2)
  $fixnum.Int64 get totalSupply => $_getI64(1);
  @$pb.TagNumber(2)
  set totalSupply($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTotalSupply() => $_has(1);
  @$pb.TagNumber(2)
  void clearTotalSupply() => $_clearField(2);

  /// Supply state indicating if the supply is fixed or can still be minted
  @$pb.TagNumber(3)
  CoinTreasury_SupplyState get supplyState => $_getN(2);
  @$pb.TagNumber(3)
  set supplyState(CoinTreasury_SupplyState value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasSupplyState() => $_has(2);
  @$pb.TagNumber(3)
  void clearSupplyState() => $_clearField(3);
}

/// Information about a regulated coin, which indicates that it makes use of the transfer deny list.
class RegulatedCoinMetadata extends $pb.GeneratedMessage {
  factory RegulatedCoinMetadata({
    $core.String? id,
    $core.String? coinMetadataObject,
    $core.String? denyCapObject,
    $core.bool? allowGlobalPause,
    $core.int? variant,
    RegulatedCoinMetadata_CoinRegulatedState? coinRegulatedState,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (coinMetadataObject != null)
      result.coinMetadataObject = coinMetadataObject;
    if (denyCapObject != null) result.denyCapObject = denyCapObject;
    if (allowGlobalPause != null) result.allowGlobalPause = allowGlobalPause;
    if (variant != null) result.variant = variant;
    if (coinRegulatedState != null)
      result.coinRegulatedState = coinRegulatedState;
    return result;
  }

  RegulatedCoinMetadata._();

  factory RegulatedCoinMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RegulatedCoinMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RegulatedCoinMetadata',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'coinMetadataObject')
    ..aOS(3, _omitFieldNames ? '' : 'denyCapObject')
    ..aOB(4, _omitFieldNames ? '' : 'allowGlobalPause')
    ..aI(5, _omitFieldNames ? '' : 'variant', fieldType: $pb.PbFieldType.OU3)
    ..aE<RegulatedCoinMetadata_CoinRegulatedState>(
        6, _omitFieldNames ? '' : 'coinRegulatedState',
        enumValues: RegulatedCoinMetadata_CoinRegulatedState.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RegulatedCoinMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RegulatedCoinMetadata copyWith(
          void Function(RegulatedCoinMetadata) updates) =>
      super.copyWith((message) => updates(message as RegulatedCoinMetadata))
          as RegulatedCoinMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RegulatedCoinMetadata create() => RegulatedCoinMetadata._();
  @$core.override
  RegulatedCoinMetadata createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static RegulatedCoinMetadata getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RegulatedCoinMetadata>(create);
  static RegulatedCoinMetadata? _defaultInstance;

  /// ObjectId of the `0x2::coin::RegulatedCoinMetadata` object.
  /// Only present for coins that have not been migrated to CoinRegistry.
  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  /// The ID of the coin's `CoinMetadata` or `CoinData` object.
  @$pb.TagNumber(2)
  $core.String get coinMetadataObject => $_getSZ(1);
  @$pb.TagNumber(2)
  set coinMetadataObject($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCoinMetadataObject() => $_has(1);
  @$pb.TagNumber(2)
  void clearCoinMetadataObject() => $_clearField(2);

  /// The ID of the coin's `DenyCap` object.
  @$pb.TagNumber(3)
  $core.String get denyCapObject => $_getSZ(2);
  @$pb.TagNumber(3)
  set denyCapObject($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDenyCapObject() => $_has(2);
  @$pb.TagNumber(3)
  void clearDenyCapObject() => $_clearField(3);

  /// Whether the coin can be globally paused
  @$pb.TagNumber(4)
  $core.bool get allowGlobalPause => $_getBF(3);
  @$pb.TagNumber(4)
  set allowGlobalPause($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasAllowGlobalPause() => $_has(3);
  @$pb.TagNumber(4)
  void clearAllowGlobalPause() => $_clearField(4);

  /// Variant of the regulated coin metadata
  @$pb.TagNumber(5)
  $core.int get variant => $_getIZ(4);
  @$pb.TagNumber(5)
  set variant($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasVariant() => $_has(4);
  @$pb.TagNumber(5)
  void clearVariant() => $_clearField(5);

  /// Indicates the coin's regulated state.
  @$pb.TagNumber(6)
  RegulatedCoinMetadata_CoinRegulatedState get coinRegulatedState => $_getN(5);
  @$pb.TagNumber(6)
  set coinRegulatedState(RegulatedCoinMetadata_CoinRegulatedState value) =>
      $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasCoinRegulatedState() => $_has(5);
  @$pb.TagNumber(6)
  void clearCoinRegulatedState() => $_clearField(6);
}

/// Request message for `LiveDataService.GetBalance`.
class GetBalanceRequest extends $pb.GeneratedMessage {
  factory GetBalanceRequest({
    $core.String? owner,
    $core.String? coinType,
    $fixnum.Int64? atCheckpoint,
  }) {
    final result = create();
    if (owner != null) result.owner = owner;
    if (coinType != null) result.coinType = coinType;
    if (atCheckpoint != null) result.atCheckpoint = atCheckpoint;
    return result;
  }

  GetBalanceRequest._();

  factory GetBalanceRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetBalanceRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetBalanceRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'owner')
    ..aOS(2, _omitFieldNames ? '' : 'coinType')
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'atCheckpoint', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBalanceRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBalanceRequest copyWith(void Function(GetBalanceRequest) updates) =>
      super.copyWith((message) => updates(message as GetBalanceRequest))
          as GetBalanceRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetBalanceRequest create() => GetBalanceRequest._();
  @$core.override
  GetBalanceRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GetBalanceRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetBalanceRequest>(create);
  static GetBalanceRequest? _defaultInstance;

  /// Required. The owner's Sui address.
  @$pb.TagNumber(1)
  $core.String get owner => $_getSZ(0);
  @$pb.TagNumber(1)
  set owner($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasOwner() => $_has(0);
  @$pb.TagNumber(1)
  void clearOwner() => $_clearField(1);

  /// Required. The type names for the coin (e.g., 0x2::sui::SUI).
  @$pb.TagNumber(2)
  $core.String get coinType => $_getSZ(1);
  @$pb.TagNumber(2)
  set coinType($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCoinType() => $_has(1);
  @$pb.TagNumber(2)
  void clearCoinType() => $_clearField(2);

  /// Optional. Read the balance at the end of this checkpoint, within the
  /// checkpoints the server retains for state reads. When unset, reads current
  /// state.
  ///
  /// Refusals:
  /// - Below the server's retained checkpoint range for state reads:
  ///   `OUT_OF_RANGE` with reason `BELOW_EARLIEST_AVAILABLE`.
  /// - Within the retained checkpoint range, but not yet servable on this
  ///   replica (for example while refilling after a restart): `UNAVAILABLE`
  ///   with reason `NOT_READY` (`cause`: `"checkpoint_unavailable"`); retry,
  ///   preferably on another replica.
  /// - Above the highest checkpoint the server can serve for state reads:
  ///   `OUT_OF_RANGE` with reason `ABOVE_LATEST_AVAILABLE` (`bound`:
  ///   `"at_checkpoint"`).
  /// - Server not set up for checkpoint-pinned state reads: `UNIMPLEMENTED`
  ///   with reason `NOT_SERVED_HERE`.
  /// - Before the server's state indexes have any checkpoint ready:
  ///   `UNAVAILABLE` with reason `NOT_READY` (`cause`: `"index_empty"`).
  @$pb.TagNumber(3)
  $fixnum.Int64 get atCheckpoint => $_getI64(2);
  @$pb.TagNumber(3)
  set atCheckpoint($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAtCheckpoint() => $_has(2);
  @$pb.TagNumber(3)
  void clearAtCheckpoint() => $_clearField(3);
}

/// Response message for `LiveDataService.GetBalance`.
/// Return the total coin balance for one coin type, owned by the address owner.
class GetBalanceResponse extends $pb.GeneratedMessage {
  factory GetBalanceResponse({
    Balance? balance,
  }) {
    final result = create();
    if (balance != null) result.balance = balance;
    return result;
  }

  GetBalanceResponse._();

  factory GetBalanceResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetBalanceResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetBalanceResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..aOM<Balance>(1, _omitFieldNames ? '' : 'balance',
        subBuilder: Balance.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBalanceResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBalanceResponse copyWith(void Function(GetBalanceResponse) updates) =>
      super.copyWith((message) => updates(message as GetBalanceResponse))
          as GetBalanceResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetBalanceResponse create() => GetBalanceResponse._();
  @$core.override
  GetBalanceResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GetBalanceResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetBalanceResponse>(create);
  static GetBalanceResponse? _defaultInstance;

  /// The balance information for the requested coin type.
  @$pb.TagNumber(1)
  Balance get balance => $_getN(0);
  @$pb.TagNumber(1)
  set balance(Balance value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasBalance() => $_has(0);
  @$pb.TagNumber(1)
  void clearBalance() => $_clearField(1);
  @$pb.TagNumber(1)
  Balance ensureBalance() => $_ensure(0);
}

/// Request message for `StateService.BatchGetBalances`.
class BatchGetBalancesRequest extends $pb.GeneratedMessage {
  factory BatchGetBalancesRequest({
    $core.Iterable<GetBalanceRequest>? requests,
  }) {
    final result = create();
    if (requests != null) result.requests.addAll(requests);
    return result;
  }

  BatchGetBalancesRequest._();

  factory BatchGetBalancesRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory BatchGetBalancesRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BatchGetBalancesRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..pPM<GetBalanceRequest>(1, _omitFieldNames ? '' : 'requests',
        subBuilder: GetBalanceRequest.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BatchGetBalancesRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BatchGetBalancesRequest copyWith(
          void Function(BatchGetBalancesRequest) updates) =>
      super.copyWith((message) => updates(message as BatchGetBalancesRequest))
          as BatchGetBalancesRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static BatchGetBalancesRequest create() => BatchGetBalancesRequest._();
  @$core.override
  BatchGetBalancesRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static BatchGetBalancesRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BatchGetBalancesRequest>(create);
  static BatchGetBalancesRequest? _defaultInstance;

  /// The balance requests to look up. Each request carries its own
  /// `at_checkpoint`, so a batch may read balances at one checkpoint, across
  /// different checkpoints, or from current state (when unset).
  ///
  /// Servers accept at least `200` requests per batch and reject any batch
  /// above their configured limit with `INVALID_ARGUMENT`. A malformed `owner`
  /// or `coin_type`, or any per-item `at_checkpoint` refusal (see
  /// `GetBalanceRequest.at_checkpoint`), fails the whole batch.
  @$pb.TagNumber(1)
  $pb.PbList<GetBalanceRequest> get requests => $_getList(0);
}

/// Response message for `StateService.BatchGetBalances`.
class BatchGetBalancesResponse extends $pb.GeneratedMessage {
  factory BatchGetBalancesResponse({
    $core.Iterable<Balance>? balances,
  }) {
    final result = create();
    if (balances != null) result.balances.addAll(balances);
    return result;
  }

  BatchGetBalancesResponse._();

  factory BatchGetBalancesResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory BatchGetBalancesResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BatchGetBalancesResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..pPM<Balance>(1, _omitFieldNames ? '' : 'balances',
        subBuilder: Balance.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BatchGetBalancesResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BatchGetBalancesResponse copyWith(
          void Function(BatchGetBalancesResponse) updates) =>
      super.copyWith((message) => updates(message as BatchGetBalancesResponse))
          as BatchGetBalancesResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static BatchGetBalancesResponse create() => BatchGetBalancesResponse._();
  @$core.override
  BatchGetBalancesResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static BatchGetBalancesResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BatchGetBalancesResponse>(create);
  static BatchGetBalancesResponse? _defaultInstance;

  /// One balance entry per element of `BatchGetBalancesRequest.requests`, in
  /// request order. Keys with no balance are returned with zero amounts.
  @$pb.TagNumber(1)
  $pb.PbList<Balance> get balances => $_getList(0);
}

/// Request message for `LiveDataService.ListBalances`.
class ListBalancesRequest extends $pb.GeneratedMessage {
  factory ListBalancesRequest({
    $core.String? owner,
    $core.int? pageSize,
    $core.List<$core.int>? pageToken,
    $1.QueryOptions? options,
    $fixnum.Int64? atCheckpoint,
  }) {
    final result = create();
    if (owner != null) result.owner = owner;
    if (pageSize != null) result.pageSize = pageSize;
    if (pageToken != null) result.pageToken = pageToken;
    if (options != null) result.options = options;
    if (atCheckpoint != null) result.atCheckpoint = atCheckpoint;
    return result;
  }

  ListBalancesRequest._();

  factory ListBalancesRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListBalancesRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListBalancesRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'owner')
    ..aI(2, _omitFieldNames ? '' : 'pageSize', fieldType: $pb.PbFieldType.OU3)
    ..a<$core.List<$core.int>>(
        3, _omitFieldNames ? '' : 'pageToken', $pb.PbFieldType.OY)
    ..aOM<$1.QueryOptions>(4, _omitFieldNames ? '' : 'options',
        subBuilder: $1.QueryOptions.create)
    ..a<$fixnum.Int64>(
        5, _omitFieldNames ? '' : 'atCheckpoint', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListBalancesRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListBalancesRequest copyWith(void Function(ListBalancesRequest) updates) =>
      super.copyWith((message) => updates(message as ListBalancesRequest))
          as ListBalancesRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListBalancesRequest create() => ListBalancesRequest._();
  @$core.override
  ListBalancesRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static ListBalancesRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListBalancesRequest>(create);
  static ListBalancesRequest? _defaultInstance;

  /// Required. The owner's Sui address.
  @$pb.TagNumber(1)
  $core.String get owner => $_getSZ(0);
  @$pb.TagNumber(1)
  set owner($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasOwner() => $_has(0);
  @$pb.TagNumber(1)
  void clearOwner() => $_clearField(1);

  /// The maximum number of balance entries to return. The service may return fewer than this value.
  /// If unspecified, at most `50` entries will be returned.
  /// The maximum value is `1000`; values above `1000` will be coerced to `1000`.
  ///
  /// Must be unset when `options` is set (`INVALID_ARGUMENT` otherwise).
  @$pb.TagNumber(2)
  $core.int get pageSize => $_getIZ(1);
  @$pb.TagNumber(2)
  set pageSize($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPageSize() => $_has(1);
  @$pb.TagNumber(2)
  void clearPageSize() => $_clearField(2);

  /// A page token, received from a previous `ListBalances` call.
  /// Provide this to retrieve the subsequent page.
  ///
  /// When paginating, all other parameters provided to `ListBalances` must
  /// match the call that provided the page token. A checkpoint-pinned page
  /// token carries its checkpoint; setting `at_checkpoint` to a different
  /// checkpoint fails with `INVALID_ARGUMENT`.
  ///
  /// Must be unset when `options` is set (`INVALID_ARGUMENT` otherwise).
  @$pb.TagNumber(3)
  $core.List<$core.int> get pageToken => $_getN(2);
  @$pb.TagNumber(3)
  set pageToken($core.List<$core.int> value) => $_setBytes(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPageToken() => $_has(2);
  @$pb.TagNumber(3)
  void clearPageToken() => $_clearField(3);

  /// Optional. Cursor paging (see `QueryOptions`). `page_size` and `page_token`
  /// must be unset when `options` is set (`INVALID_ARGUMENT` otherwise). Every
  /// response in cursor paging sets `cursors` and `end` and never sets
  /// `next_page_token`.
  ///
  /// Canonical order is ascending by `coin_type`, ordered by the BCS encoding
  /// of its Move `TypeTag` (not its string form). With `options.ordering` set
  /// to `ORDERING_DESCENDING`, items are returned in reverse order. `limit`
  /// defaults to `50` and is coerced to at most `1000`. Resume from the last
  /// item's entry in `ListBalancesResponse.cursors`, as `after` when ascending
  /// or `before` when descending.
  ///
  /// Every cursor records the checkpoint of the listing's first page, so every
  /// page of one listing reads the state as of the same checkpoint. A cursor
  /// whose checkpoint differs from `at_checkpoint`, `after` and `before`
  /// cursors from different checkpoints, a malformed cursor, or a cursor from
  /// another listing or owner fails with `INVALID_ARGUMENT`.
  @$pb.TagNumber(4)
  $1.QueryOptions get options => $_getN(3);
  @$pb.TagNumber(4)
  set options($1.QueryOptions value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasOptions() => $_has(3);
  @$pb.TagNumber(4)
  void clearOptions() => $_clearField(4);
  @$pb.TagNumber(4)
  $1.QueryOptions ensureOptions() => $_ensure(3);

  /// Optional. Read balances at the end of this checkpoint, within the
  /// checkpoints the server retains for state reads. When `options` is set
  /// without `at_checkpoint` or a cursor, the server reads as of the highest
  /// checkpoint it can serve for state reads (or, when reading under a
  /// checkpoint floor, the admitted checkpoint) and records that checkpoint in
  /// the returned cursors. When `at_checkpoint`, `options`, and a
  /// checkpoint-pinned `page_token` are all unset, reads current state.
  ///
  /// Refusals for `at_checkpoint` or a cursor's checkpoint:
  /// - Below the server's retained checkpoint range for state reads:
  ///   `OUT_OF_RANGE` with reason `BELOW_EARLIEST_AVAILABLE`.
  /// - Within the retained checkpoint range, but not yet servable on this
  ///   replica (for example while refilling after a restart): `UNAVAILABLE`
  ///   with reason `NOT_READY` (`cause`: `"checkpoint_unavailable"`); retry,
  ///   preferably on another replica.
  /// - Above the highest checkpoint the server can serve for state reads:
  ///   `OUT_OF_RANGE` with reason `ABOVE_LATEST_AVAILABLE` (`bound`:
  ///   `"at_checkpoint"` or `"cursor"`).
  /// - Server not set up for checkpoint-pinned state reads: `UNIMPLEMENTED`
  ///   with reason `NOT_SERVED_HERE`.
  /// - Before the server's state indexes have any checkpoint ready:
  ///   `UNAVAILABLE` with reason `NOT_READY` (`cause`: `"index_empty"`).
  @$pb.TagNumber(5)
  $fixnum.Int64 get atCheckpoint => $_getI64(4);
  @$pb.TagNumber(5)
  set atCheckpoint($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasAtCheckpoint() => $_has(4);
  @$pb.TagNumber(5)
  void clearAtCheckpoint() => $_clearField(5);
}

/// Response message for `LiveDataService.ListBalances`.
/// Return the total coin balance for all coin types, owned by the address owner.
class ListBalancesResponse extends $pb.GeneratedMessage {
  factory ListBalancesResponse({
    $core.Iterable<Balance>? balances,
    $core.List<$core.int>? nextPageToken,
    $core.Iterable<$core.List<$core.int>>? cursors,
    $1.QueryEnd? end,
  }) {
    final result = create();
    if (balances != null) result.balances.addAll(balances);
    if (nextPageToken != null) result.nextPageToken = nextPageToken;
    if (cursors != null) result.cursors.addAll(cursors);
    if (end != null) result.end = end;
    return result;
  }

  ListBalancesResponse._();

  factory ListBalancesResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListBalancesResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListBalancesResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..pPM<Balance>(1, _omitFieldNames ? '' : 'balances',
        subBuilder: Balance.create)
    ..a<$core.List<$core.int>>(
        2, _omitFieldNames ? '' : 'nextPageToken', $pb.PbFieldType.OY)
    ..p<$core.List<$core.int>>(
        3, _omitFieldNames ? '' : 'cursors', $pb.PbFieldType.PY)
    ..aOM<$1.QueryEnd>(4, _omitFieldNames ? '' : 'end',
        subBuilder: $1.QueryEnd.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListBalancesResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListBalancesResponse copyWith(void Function(ListBalancesResponse) updates) =>
      super.copyWith((message) => updates(message as ListBalancesResponse))
          as ListBalancesResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListBalancesResponse create() => ListBalancesResponse._();
  @$core.override
  ListBalancesResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static ListBalancesResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListBalancesResponse>(create);
  static ListBalancesResponse? _defaultInstance;

  /// The list of coin types and their respective balances, in canonical order
  /// (see `ListBalancesRequest.options`), or in reverse when `options.ordering`
  /// is `ORDERING_DESCENDING`.
  @$pb.TagNumber(1)
  $pb.PbList<Balance> get balances => $_getList(0);

  /// A token, which can be sent as `page_token` to retrieve the next page.
  /// If this field is omitted, there are no subsequent pages. Never set when
  /// `ListBalancesRequest.options` is set.
  @$pb.TagNumber(2)
  $core.List<$core.int> get nextPageToken => $_getN(1);
  @$pb.TagNumber(2)
  set nextPageToken($core.List<$core.int> value) => $_setBytes(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNextPageToken() => $_has(1);
  @$pb.TagNumber(2)
  void clearNextPageToken() => $_clearField(2);

  /// Opaque cursor for each entry in `balances`, in matching index order, for
  /// use as `ListBalancesRequest.options.after` or `options.before`. Set only
  /// when `ListBalancesRequest.options` is set.
  @$pb.TagNumber(3)
  $pb.PbList<$core.List<$core.int>> get cursors => $_getList(2);

  /// Set on every response when `ListBalancesRequest.options` is set, and never
  /// otherwise. A full page ends with `QUERY_END_REASON_ITEM_LIMIT`; a shorter
  /// page, the last, with:
  ///
  /// - `QUERY_END_REASON_CHECKPOINT_BOUND`: reached the end of the owner's
  ///   balances.
  /// - `QUERY_END_REASON_CURSOR_BOUND`: reached the far cursor (`before`
  ///   ascending, `after` descending).
  @$pb.TagNumber(4)
  $1.QueryEnd get end => $_getN(3);
  @$pb.TagNumber(4)
  set end($1.QueryEnd value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasEnd() => $_has(3);
  @$pb.TagNumber(4)
  void clearEnd() => $_clearField(4);
  @$pb.TagNumber(4)
  $1.QueryEnd ensureEnd() => $_ensure(3);
}

/// Balance information for a specific coin type.
class Balance extends $pb.GeneratedMessage {
  factory Balance({
    $core.String? coinType,
    $fixnum.Int64? balance,
    $fixnum.Int64? addressBalance,
    $fixnum.Int64? coinBalance,
  }) {
    final result = create();
    if (coinType != null) result.coinType = coinType;
    if (balance != null) result.balance = balance;
    if (addressBalance != null) result.addressBalance = addressBalance;
    if (coinBalance != null) result.coinBalance = coinBalance;
    return result;
  }

  Balance._();

  factory Balance.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Balance.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Balance',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'coinType')
    ..a<$fixnum.Int64>(3, _omitFieldNames ? '' : 'balance', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        4, _omitFieldNames ? '' : 'addressBalance', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        5, _omitFieldNames ? '' : 'coinBalance', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Balance clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Balance copyWith(void Function(Balance) updates) =>
      super.copyWith((message) => updates(message as Balance)) as Balance;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Balance create() => Balance._();
  @$core.override
  Balance createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static Balance getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Balance>(create);
  static Balance? _defaultInstance;

  /// The type of the coin (e.g., 0x2::sui::SUI).
  @$pb.TagNumber(1)
  $core.String get coinType => $_getSZ(0);
  @$pb.TagNumber(1)
  set coinType($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCoinType() => $_has(0);
  @$pb.TagNumber(1)
  void clearCoinType() => $_clearField(1);

  /// The total balance of `coin_type` in its smallest unit.
  /// This is the sum of all spendable amounts of `coin_type` (`address_balance`
  /// and `coin_balance`).
  @$pb.TagNumber(3)
  $fixnum.Int64 get balance => $_getI64(1);
  @$pb.TagNumber(3)
  set balance($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(3)
  $core.bool hasBalance() => $_has(1);
  @$pb.TagNumber(3)
  void clearBalance() => $_clearField(3);

  /// The balance of `Balance<T>` in this address's Address Balance.
  @$pb.TagNumber(4)
  $fixnum.Int64 get addressBalance => $_getI64(2);
  @$pb.TagNumber(4)
  set addressBalance($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(4)
  $core.bool hasAddressBalance() => $_has(2);
  @$pb.TagNumber(4)
  void clearAddressBalance() => $_clearField(4);

  /// The balance of all `Coin<T>` objects owned by this address.
  @$pb.TagNumber(5)
  $fixnum.Int64 get coinBalance => $_getI64(3);
  @$pb.TagNumber(5)
  set coinBalance($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(5)
  $core.bool hasCoinBalance() => $_has(3);
  @$pb.TagNumber(5)
  void clearCoinBalance() => $_clearField(5);
}

/// Request message for `NodeService.ListDynamicFields`
class ListDynamicFieldsRequest extends $pb.GeneratedMessage {
  factory ListDynamicFieldsRequest({
    $core.String? parent,
    $core.int? pageSize,
    $core.List<$core.int>? pageToken,
    $2.FieldMask? readMask,
    $3.DynamicFieldFilter? filter,
    $1.QueryOptions? options,
    $fixnum.Int64? atCheckpoint,
  }) {
    final result = create();
    if (parent != null) result.parent = parent;
    if (pageSize != null) result.pageSize = pageSize;
    if (pageToken != null) result.pageToken = pageToken;
    if (readMask != null) result.readMask = readMask;
    if (filter != null) result.filter = filter;
    if (options != null) result.options = options;
    if (atCheckpoint != null) result.atCheckpoint = atCheckpoint;
    return result;
  }

  ListDynamicFieldsRequest._();

  factory ListDynamicFieldsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListDynamicFieldsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListDynamicFieldsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'parent')
    ..aI(2, _omitFieldNames ? '' : 'pageSize', fieldType: $pb.PbFieldType.OU3)
    ..a<$core.List<$core.int>>(
        3, _omitFieldNames ? '' : 'pageToken', $pb.PbFieldType.OY)
    ..aOM<$2.FieldMask>(4, _omitFieldNames ? '' : 'readMask',
        subBuilder: $2.FieldMask.create)
    ..aOM<$3.DynamicFieldFilter>(5, _omitFieldNames ? '' : 'filter',
        subBuilder: $3.DynamicFieldFilter.create)
    ..aOM<$1.QueryOptions>(6, _omitFieldNames ? '' : 'options',
        subBuilder: $1.QueryOptions.create)
    ..a<$fixnum.Int64>(
        7, _omitFieldNames ? '' : 'atCheckpoint', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListDynamicFieldsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListDynamicFieldsRequest copyWith(
          void Function(ListDynamicFieldsRequest) updates) =>
      super.copyWith((message) => updates(message as ListDynamicFieldsRequest))
          as ListDynamicFieldsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListDynamicFieldsRequest create() => ListDynamicFieldsRequest._();
  @$core.override
  ListDynamicFieldsRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static ListDynamicFieldsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListDynamicFieldsRequest>(create);
  static ListDynamicFieldsRequest? _defaultInstance;

  /// Required. The `UID` of the parent, which owns the collections of dynamic fields.
  @$pb.TagNumber(1)
  $core.String get parent => $_getSZ(0);
  @$pb.TagNumber(1)
  set parent($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasParent() => $_has(0);
  @$pb.TagNumber(1)
  void clearParent() => $_clearField(1);

  /// The maximum number of dynamic fields to return. The service may return fewer than this value.
  /// If unspecified, at most `50` entries will be returned.
  /// The maximum value is `1000`; values above `1000` will be coerced to `1000`.
  ///
  /// Must be unset when `options` is set (`INVALID_ARGUMENT` otherwise).
  @$pb.TagNumber(2)
  $core.int get pageSize => $_getIZ(1);
  @$pb.TagNumber(2)
  set pageSize($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPageSize() => $_has(1);
  @$pb.TagNumber(2)
  void clearPageSize() => $_clearField(2);

  /// A page token, received from a previous `ListDynamicFields` call.
  /// Provide this to retrieve the subsequent page.
  ///
  /// When paginating, all other parameters provided to `ListDynamicFields` must
  /// match the call that provided the page token. A checkpoint-pinned page
  /// token carries its checkpoint; setting `at_checkpoint` to a different
  /// checkpoint fails with `INVALID_ARGUMENT`.
  ///
  /// Must be unset when `options` is set (`INVALID_ARGUMENT` otherwise).
  @$pb.TagNumber(3)
  $core.List<$core.int> get pageToken => $_getN(2);
  @$pb.TagNumber(3)
  set pageToken($core.List<$core.int> value) => $_setBytes(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPageToken() => $_has(2);
  @$pb.TagNumber(3)
  void clearPageToken() => $_clearField(3);

  /// Mask specifying which fields to read.
  /// If no mask is specified, defaults to `parent,field_id`.
  @$pb.TagNumber(4)
  $2.FieldMask get readMask => $_getN(3);
  @$pb.TagNumber(4)
  set readMask($2.FieldMask value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasReadMask() => $_has(3);
  @$pb.TagNumber(4)
  void clearReadMask() => $_clearField(4);
  @$pb.TagNumber(4)
  $2.FieldMask ensureReadMask() => $_ensure(3);

  /// Optional. DNF filter over the parent's dynamic fields, e.g. a single
  /// `name_type` literal `0x2::kiosk::Item` lists only the items in a kiosk.
  /// Matching fields are returned in the same order as without a filter. If
  /// absent, all dynamic fields of the parent are returned.
  ///
  /// The service rejects a filter with more literals in total than it allows
  /// with `INVALID_ARGUMENT`.
  @$pb.TagNumber(5)
  $3.DynamicFieldFilter get filter => $_getN(4);
  @$pb.TagNumber(5)
  set filter($3.DynamicFieldFilter value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasFilter() => $_has(4);
  @$pb.TagNumber(5)
  void clearFilter() => $_clearField(5);
  @$pb.TagNumber(5)
  $3.DynamicFieldFilter ensureFilter() => $_ensure(4);

  /// Optional. Cursor paging (see `QueryOptions`). `page_size` and `page_token`
  /// must be unset when `options` is set (`INVALID_ARGUMENT` otherwise). Every
  /// response in cursor paging sets `cursors` and `end` and never sets
  /// `next_page_token`.
  ///
  /// Canonical order is ascending by the field object's Move type
  /// (`0x2::dynamic_field::Field<Name, Value>`), ordered by the BCS encoding of
  /// its `StructTag` (not its string form), then by the field object's
  /// `ObjectId` bytes. With `options.ordering` set to `ORDERING_DESCENDING`,
  /// items are returned in reverse order. `limit` defaults to `50` and is
  /// coerced to at most `1000`. Resume from the last item's entry in
  /// `ListDynamicFieldsResponse.cursors`, as `after` when ascending or `before`
  /// when descending.
  ///
  /// Every cursor records the checkpoint of the listing's first page, so every
  /// page of one listing reads the state as of the same checkpoint. A cursor
  /// whose checkpoint differs from `at_checkpoint`, `after` and `before`
  /// cursors from different checkpoints, a malformed cursor, or a cursor from
  /// another listing or parent fails with `INVALID_ARGUMENT`.
  @$pb.TagNumber(6)
  $1.QueryOptions get options => $_getN(5);
  @$pb.TagNumber(6)
  set options($1.QueryOptions value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasOptions() => $_has(5);
  @$pb.TagNumber(6)
  void clearOptions() => $_clearField(6);
  @$pb.TagNumber(6)
  $1.QueryOptions ensureOptions() => $_ensure(5);

  /// Optional. Read dynamic fields at the end of this checkpoint, within the
  /// checkpoints the server retains for state reads. When `options` is set
  /// without `at_checkpoint` or a cursor, the server reads as of the highest
  /// checkpoint it can serve for state reads (or, when reading under a
  /// checkpoint floor, the admitted checkpoint) and records that checkpoint in
  /// the returned cursors. When the read is pinned to a checkpoint
  /// (`at_checkpoint`, `options`, or a checkpoint-pinned `page_token`), the
  /// field object and any dynamic object field's child object are loaded at the
  /// exact versions as of that checkpoint. When none of these is set, reads
  /// current state, where an entry whose object is removed between the index
  /// read and the object load may be skipped.
  ///
  /// Refusals for `at_checkpoint` or a cursor's checkpoint:
  /// - Below the server's retained checkpoint range for state reads or object
  ///   pruning floor: `OUT_OF_RANGE` with reason `BELOW_EARLIEST_AVAILABLE`.
  /// - Within the retained checkpoint range, but not yet servable on this
  ///   replica (for example while refilling after a restart): `UNAVAILABLE`
  ///   with reason `NOT_READY` (`cause`: `"checkpoint_unavailable"`); retry,
  ///   preferably on another replica.
  /// - Indexed object version missing during a checkpoint-pinned read:
  ///   `UNAVAILABLE` with reason `NOT_READY` (`cause`: `"pruning_race"`, never
  ///   silently skipped).
  /// - Above the highest checkpoint the server can serve for state reads:
  ///   `OUT_OF_RANGE` with reason `ABOVE_LATEST_AVAILABLE` (`bound`:
  ///   `"at_checkpoint"` or `"cursor"`).
  /// - Server not set up for checkpoint-pinned state reads: `UNIMPLEMENTED`
  ///   with reason `NOT_SERVED_HERE`.
  /// - Before the server's state indexes have any checkpoint ready:
  ///   `UNAVAILABLE` with reason `NOT_READY` (`cause`: `"index_empty"`).
  @$pb.TagNumber(7)
  $fixnum.Int64 get atCheckpoint => $_getI64(6);
  @$pb.TagNumber(7)
  set atCheckpoint($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasAtCheckpoint() => $_has(6);
  @$pb.TagNumber(7)
  void clearAtCheckpoint() => $_clearField(7);
}

/// Response message for `NodeService.ListDynamicFields`
class ListDynamicFieldsResponse extends $pb.GeneratedMessage {
  factory ListDynamicFieldsResponse({
    $core.Iterable<DynamicField>? dynamicFields,
    $core.List<$core.int>? nextPageToken,
    $core.Iterable<$core.List<$core.int>>? cursors,
    $1.QueryEnd? end,
  }) {
    final result = create();
    if (dynamicFields != null) result.dynamicFields.addAll(dynamicFields);
    if (nextPageToken != null) result.nextPageToken = nextPageToken;
    if (cursors != null) result.cursors.addAll(cursors);
    if (end != null) result.end = end;
    return result;
  }

  ListDynamicFieldsResponse._();

  factory ListDynamicFieldsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListDynamicFieldsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListDynamicFieldsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..pPM<DynamicField>(1, _omitFieldNames ? '' : 'dynamicFields',
        subBuilder: DynamicField.create)
    ..a<$core.List<$core.int>>(
        2, _omitFieldNames ? '' : 'nextPageToken', $pb.PbFieldType.OY)
    ..p<$core.List<$core.int>>(
        3, _omitFieldNames ? '' : 'cursors', $pb.PbFieldType.PY)
    ..aOM<$1.QueryEnd>(4, _omitFieldNames ? '' : 'end',
        subBuilder: $1.QueryEnd.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListDynamicFieldsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListDynamicFieldsResponse copyWith(
          void Function(ListDynamicFieldsResponse) updates) =>
      super.copyWith((message) => updates(message as ListDynamicFieldsResponse))
          as ListDynamicFieldsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListDynamicFieldsResponse create() => ListDynamicFieldsResponse._();
  @$core.override
  ListDynamicFieldsResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static ListDynamicFieldsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListDynamicFieldsResponse>(create);
  static ListDynamicFieldsResponse? _defaultInstance;

  /// Page of dynamic fields owned by the specified parent, in canonical order
  /// (see `ListDynamicFieldsRequest.options`), or in reverse when
  /// `options.ordering` is `ORDERING_DESCENDING`.
  @$pb.TagNumber(1)
  $pb.PbList<DynamicField> get dynamicFields => $_getList(0);

  /// A token, which can be sent as `page_token` to retrieve the next page.
  /// If this field is omitted, there are no subsequent pages. Never set when
  /// `ListDynamicFieldsRequest.options` is set.
  @$pb.TagNumber(2)
  $core.List<$core.int> get nextPageToken => $_getN(1);
  @$pb.TagNumber(2)
  set nextPageToken($core.List<$core.int> value) => $_setBytes(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNextPageToken() => $_has(1);
  @$pb.TagNumber(2)
  void clearNextPageToken() => $_clearField(2);

  /// Opaque cursor for each entry in `dynamic_fields`, in matching index order,
  /// for use as `ListDynamicFieldsRequest.options.after` or `options.before`.
  /// Set only when `ListDynamicFieldsRequest.options` is set.
  @$pb.TagNumber(3)
  $pb.PbList<$core.List<$core.int>> get cursors => $_getList(2);

  /// Set on every response when `ListDynamicFieldsRequest.options` is set, and
  /// never otherwise. A page that stops at `options.limit` or the server's
  /// response-size limit ends with `QUERY_END_REASON_ITEM_LIMIT` (so a page
  /// shorter than `options.limit` can still end with
  /// `QUERY_END_REASON_ITEM_LIMIT`). A page that exhausts its interval ends
  /// with:
  ///
  /// - `QUERY_END_REASON_CHECKPOINT_BOUND`: reached the end of the matching
  ///   dynamic fields.
  /// - `QUERY_END_REASON_CURSOR_BOUND`: reached the far cursor (`before`
  ///   ascending, `after` descending).
  @$pb.TagNumber(4)
  $1.QueryEnd get end => $_getN(3);
  @$pb.TagNumber(4)
  set end($1.QueryEnd value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasEnd() => $_has(3);
  @$pb.TagNumber(4)
  void clearEnd() => $_clearField(4);
  @$pb.TagNumber(4)
  $1.QueryEnd ensureEnd() => $_ensure(3);
}

class DynamicField extends $pb.GeneratedMessage {
  factory DynamicField({
    DynamicField_DynamicFieldKind? kind,
    $core.String? parent,
    $core.String? fieldId,
    $4.Object? fieldObject,
    $5.Bcs? name,
    $5.Bcs? value,
    $core.String? valueType,
    $core.String? childId,
    $4.Object? childObject,
  }) {
    final result = create();
    if (kind != null) result.kind = kind;
    if (parent != null) result.parent = parent;
    if (fieldId != null) result.fieldId = fieldId;
    if (fieldObject != null) result.fieldObject = fieldObject;
    if (name != null) result.name = name;
    if (value != null) result.value = value;
    if (valueType != null) result.valueType = valueType;
    if (childId != null) result.childId = childId;
    if (childObject != null) result.childObject = childObject;
    return result;
  }

  DynamicField._();

  factory DynamicField.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DynamicField.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DynamicField',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..aE<DynamicField_DynamicFieldKind>(1, _omitFieldNames ? '' : 'kind',
        enumValues: DynamicField_DynamicFieldKind.values)
    ..aOS(2, _omitFieldNames ? '' : 'parent')
    ..aOS(3, _omitFieldNames ? '' : 'fieldId')
    ..aOM<$4.Object>(4, _omitFieldNames ? '' : 'fieldObject',
        subBuilder: $4.Object.create)
    ..aOM<$5.Bcs>(5, _omitFieldNames ? '' : 'name', subBuilder: $5.Bcs.create)
    ..aOM<$5.Bcs>(6, _omitFieldNames ? '' : 'value', subBuilder: $5.Bcs.create)
    ..aOS(7, _omitFieldNames ? '' : 'valueType')
    ..aOS(8, _omitFieldNames ? '' : 'childId')
    ..aOM<$4.Object>(9, _omitFieldNames ? '' : 'childObject',
        subBuilder: $4.Object.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DynamicField clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DynamicField copyWith(void Function(DynamicField) updates) =>
      super.copyWith((message) => updates(message as DynamicField))
          as DynamicField;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DynamicField create() => DynamicField._();
  @$core.override
  DynamicField createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static DynamicField getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DynamicField>(create);
  static DynamicField? _defaultInstance;

  @$pb.TagNumber(1)
  DynamicField_DynamicFieldKind get kind => $_getN(0);
  @$pb.TagNumber(1)
  set kind(DynamicField_DynamicFieldKind value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasKind() => $_has(0);
  @$pb.TagNumber(1)
  void clearKind() => $_clearField(1);

  /// ObjectId of this dynamic field's parent.
  @$pb.TagNumber(2)
  $core.String get parent => $_getSZ(1);
  @$pb.TagNumber(2)
  set parent($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasParent() => $_has(1);
  @$pb.TagNumber(2)
  void clearParent() => $_clearField(2);

  /// ObjectId of this dynamic field.
  @$pb.TagNumber(3)
  $core.String get fieldId => $_getSZ(2);
  @$pb.TagNumber(3)
  set fieldId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasFieldId() => $_has(2);
  @$pb.TagNumber(3)
  void clearFieldId() => $_clearField(3);

  /// The field object itself
  @$pb.TagNumber(4)
  $4.Object get fieldObject => $_getN(3);
  @$pb.TagNumber(4)
  set fieldObject($4.Object value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasFieldObject() => $_has(3);
  @$pb.TagNumber(4)
  void clearFieldObject() => $_clearField(4);
  @$pb.TagNumber(4)
  $4.Object ensureFieldObject() => $_ensure(3);

  /// The dynamic field's "name"
  @$pb.TagNumber(5)
  $5.Bcs get name => $_getN(4);
  @$pb.TagNumber(5)
  set name($5.Bcs value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasName() => $_has(4);
  @$pb.TagNumber(5)
  void clearName() => $_clearField(5);
  @$pb.TagNumber(5)
  $5.Bcs ensureName() => $_ensure(4);

  /// The dynamic field's "value"
  @$pb.TagNumber(6)
  $5.Bcs get value => $_getN(5);
  @$pb.TagNumber(6)
  set value($5.Bcs value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasValue() => $_has(5);
  @$pb.TagNumber(6)
  void clearValue() => $_clearField(6);
  @$pb.TagNumber(6)
  $5.Bcs ensureValue() => $_ensure(5);

  /// The type of the dynamic field "value".
  ///
  /// If this is a dynamic object field then this is the type of the object
  /// itself (which is a child of this field), otherwise this is the type of the
  /// value of this field.
  @$pb.TagNumber(7)
  $core.String get valueType => $_getSZ(6);
  @$pb.TagNumber(7)
  set valueType($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasValueType() => $_has(6);
  @$pb.TagNumber(7)
  void clearValueType() => $_clearField(7);

  /// The ObjectId of the child object when a child is a dynamic
  /// object field.
  ///
  /// The presence or absence of this field can be used to determine if a child
  /// is a dynamic field or a dynamic child object
  @$pb.TagNumber(8)
  $core.String get childId => $_getSZ(7);
  @$pb.TagNumber(8)
  set childId($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasChildId() => $_has(7);
  @$pb.TagNumber(8)
  void clearChildId() => $_clearField(8);

  /// The object itself when a child is a dynamic object field.
  @$pb.TagNumber(9)
  $4.Object get childObject => $_getN(8);
  @$pb.TagNumber(9)
  set childObject($4.Object value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasChildObject() => $_has(8);
  @$pb.TagNumber(9)
  void clearChildObject() => $_clearField(9);
  @$pb.TagNumber(9)
  $4.Object ensureChildObject() => $_ensure(8);
}

class ListOwnedObjectsRequest extends $pb.GeneratedMessage {
  factory ListOwnedObjectsRequest({
    $core.String? owner,
    $core.int? pageSize,
    $core.List<$core.int>? pageToken,
    $2.FieldMask? readMask,
    $core.String? objectType,
    $3.ObjectFilter? filter,
    $1.QueryOptions? options,
    $fixnum.Int64? atCheckpoint,
    $6.Owner_OwnerKind? ownerKind,
  }) {
    final result = create();
    if (owner != null) result.owner = owner;
    if (pageSize != null) result.pageSize = pageSize;
    if (pageToken != null) result.pageToken = pageToken;
    if (readMask != null) result.readMask = readMask;
    if (objectType != null) result.objectType = objectType;
    if (filter != null) result.filter = filter;
    if (options != null) result.options = options;
    if (atCheckpoint != null) result.atCheckpoint = atCheckpoint;
    if (ownerKind != null) result.ownerKind = ownerKind;
    return result;
  }

  ListOwnedObjectsRequest._();

  factory ListOwnedObjectsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListOwnedObjectsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListOwnedObjectsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'owner')
    ..aI(2, _omitFieldNames ? '' : 'pageSize', fieldType: $pb.PbFieldType.OU3)
    ..a<$core.List<$core.int>>(
        3, _omitFieldNames ? '' : 'pageToken', $pb.PbFieldType.OY)
    ..aOM<$2.FieldMask>(4, _omitFieldNames ? '' : 'readMask',
        subBuilder: $2.FieldMask.create)
    ..aOS(5, _omitFieldNames ? '' : 'objectType')
    ..aOM<$3.ObjectFilter>(6, _omitFieldNames ? '' : 'filter',
        subBuilder: $3.ObjectFilter.create)
    ..aOM<$1.QueryOptions>(7, _omitFieldNames ? '' : 'options',
        subBuilder: $1.QueryOptions.create)
    ..a<$fixnum.Int64>(
        8, _omitFieldNames ? '' : 'atCheckpoint', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aE<$6.Owner_OwnerKind>(9, _omitFieldNames ? '' : 'ownerKind',
        enumValues: $6.Owner_OwnerKind.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListOwnedObjectsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListOwnedObjectsRequest copyWith(
          void Function(ListOwnedObjectsRequest) updates) =>
      super.copyWith((message) => updates(message as ListOwnedObjectsRequest))
          as ListOwnedObjectsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListOwnedObjectsRequest create() => ListOwnedObjectsRequest._();
  @$core.override
  ListOwnedObjectsRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static ListOwnedObjectsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListOwnedObjectsRequest>(create);
  static ListOwnedObjectsRequest? _defaultInstance;

  /// The address of the account (when `owner_kind` is unset or `ADDRESS`) or
  /// parent `ObjectId` (when `owner_kind` is `OBJECT`) that owns the objects.
  /// Required for `ADDRESS` and `OBJECT`; must be unset for `SHARED` and
  /// `IMMUTABLE` (`INVALID_ARGUMENT` otherwise).
  @$pb.TagNumber(1)
  $core.String get owner => $_getSZ(0);
  @$pb.TagNumber(1)
  set owner($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasOwner() => $_has(0);
  @$pb.TagNumber(1)
  void clearOwner() => $_clearField(1);

  /// The maximum number of entries return. The service may return fewer than this value.
  /// If unspecified, at most `50` entries will be returned.
  /// The maximum value is `1000`; values above `1000` will be coerced to `1000`.
  ///
  /// Must be unset when `options` is set (`INVALID_ARGUMENT` otherwise).
  @$pb.TagNumber(2)
  $core.int get pageSize => $_getIZ(1);
  @$pb.TagNumber(2)
  set pageSize($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPageSize() => $_has(1);
  @$pb.TagNumber(2)
  void clearPageSize() => $_clearField(2);

  /// A page token, received from a previous `ListOwnedObjects` call.
  /// Provide this to retrieve the subsequent page.
  ///
  /// When paginating, all other parameters provided to `ListOwnedObjects` must
  /// match the call that provided the page token. A checkpoint-pinned page
  /// token carries its checkpoint; setting `at_checkpoint` to a different
  /// checkpoint fails with `INVALID_ARGUMENT`.
  ///
  /// Must be unset when `options` is set (`INVALID_ARGUMENT` otherwise).
  @$pb.TagNumber(3)
  $core.List<$core.int> get pageToken => $_getN(2);
  @$pb.TagNumber(3)
  set pageToken($core.List<$core.int> value) => $_setBytes(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPageToken() => $_has(2);
  @$pb.TagNumber(3)
  void clearPageToken() => $_clearField(3);

  /// Mask specifying which fields to read.
  /// If no mask is specified, defaults to `object_id,version,object_type`.
  @$pb.TagNumber(4)
  $2.FieldMask get readMask => $_getN(3);
  @$pb.TagNumber(4)
  set readMask($2.FieldMask value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasReadMask() => $_has(3);
  @$pb.TagNumber(4)
  void clearReadMask() => $_clearField(4);
  @$pb.TagNumber(4)
  $2.FieldMask ensureReadMask() => $_ensure(3);

  /// Optional type filter to limit the types of objects listed, accepting the
  /// specificity levels of `ObjectTypeFilter`:
  ///
  ///   "0xaddr"                       -> objects whose type is defined at this address
  ///   "0xaddr::module"               -> objects whose type is in this module
  ///   "0xaddr::module::Name"         -> objects with this type name (any instantiation)
  ///   "0xaddr::module::Name<T1, T2>" -> objects with this exact generic instantiation
  ///
  /// Equivalent to a `filter` with a single `object_type` literal. Must not be
  /// set together with `filter`.
  @$pb.TagNumber(5)
  $core.String get objectType => $_getSZ(4);
  @$pb.TagNumber(5)
  set objectType($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasObjectType() => $_has(4);
  @$pb.TagNumber(5)
  void clearObjectType() => $_clearField(5);

  /// Optional. DNF filter over the owner's objects, e.g. a single term with
  /// the negated `object_type` literals `0x2::coin::Coin` and
  /// `0x2::kiosk::KioskOwnerCap` lists everything except coins and kiosk owner
  /// caps. Matching objects are returned in the same order as without a
  /// filter. If absent, all objects of the owner are returned. Must not be set
  /// together with `object_type`.
  ///
  /// The service rejects a filter with more literals in total than it allows
  /// with `INVALID_ARGUMENT`.
  @$pb.TagNumber(6)
  $3.ObjectFilter get filter => $_getN(5);
  @$pb.TagNumber(6)
  set filter($3.ObjectFilter value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasFilter() => $_has(5);
  @$pb.TagNumber(6)
  void clearFilter() => $_clearField(6);
  @$pb.TagNumber(6)
  $3.ObjectFilter ensureFilter() => $_ensure(5);

  /// Optional. Cursor paging (see `QueryOptions`). `page_size` and `page_token`
  /// must be unset when `options` is set (`INVALID_ARGUMENT` otherwise). Every
  /// response in cursor paging sets `cursors` and `end` and never sets
  /// `next_page_token`.
  ///
  /// Canonical order is ascending by owner (`owner_kind` and `owner`), then by
  /// Move type (ordered by the BCS encoding of its `StructTag`, not its string
  /// form), then for coin objects (`0x2::coin::Coin<T>`) by balance descending,
  /// then by `ObjectId` bytes. With `options.ordering` set to
  /// `ORDERING_DESCENDING`, items are returned in reverse order. `limit`
  /// defaults to `50` and is coerced to at most `1000`. Resume from the last
  /// item's entry in `ListOwnedObjectsResponse.cursors`, as `after` when
  /// ascending or `before` when descending.
  ///
  /// Every cursor records the checkpoint of the listing's first page, so every
  /// page of one listing reads the state as of the same checkpoint. A cursor
  /// whose checkpoint differs from `at_checkpoint`, `after` and `before`
  /// cursors from different checkpoints, a malformed cursor, or a cursor from
  /// another listing or owner fails with `INVALID_ARGUMENT`.
  @$pb.TagNumber(7)
  $1.QueryOptions get options => $_getN(6);
  @$pb.TagNumber(7)
  set options($1.QueryOptions value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasOptions() => $_has(6);
  @$pb.TagNumber(7)
  void clearOptions() => $_clearField(7);
  @$pb.TagNumber(7)
  $1.QueryOptions ensureOptions() => $_ensure(6);

  /// Optional. Read objects at the end of this checkpoint, within the
  /// checkpoints the server retains for state reads. When `options` is set
  /// without `at_checkpoint` or a cursor, the server reads as of the highest
  /// checkpoint it can serve for state reads (or, when reading under a
  /// checkpoint floor, the admitted checkpoint) and records that checkpoint in
  /// the returned cursors. When the read is pinned to a checkpoint
  /// (`at_checkpoint`, `options`, or a checkpoint-pinned `page_token`), each
  /// object is loaded at the exact version as of that checkpoint. When none of
  /// these is set, reads current state, where an entry whose object is removed
  /// between the index read and the object load may be skipped.
  ///
  /// Refusals for `at_checkpoint` or a cursor's checkpoint:
  /// - Below the server's retained checkpoint range for state reads or object
  ///   pruning floor: `OUT_OF_RANGE` with reason `BELOW_EARLIEST_AVAILABLE`.
  /// - Within the retained checkpoint range, but not yet servable on this
  ///   replica (for example while refilling after a restart): `UNAVAILABLE`
  ///   with reason `NOT_READY` (`cause`: `"checkpoint_unavailable"`); retry,
  ///   preferably on another replica.
  /// - Indexed object version missing during a checkpoint-pinned read:
  ///   `UNAVAILABLE` with reason `NOT_READY` (`cause`: `"pruning_race"`, never
  ///   silently skipped).
  /// - Above the highest checkpoint the server can serve for state reads:
  ///   `OUT_OF_RANGE` with reason `ABOVE_LATEST_AVAILABLE` (`bound`:
  ///   `"at_checkpoint"` or `"cursor"`).
  /// - Server not set up for checkpoint-pinned state reads: `UNIMPLEMENTED`
  ///   with reason `NOT_SERVED_HERE`.
  /// - Before the server's state indexes have any checkpoint ready:
  ///   `UNAVAILABLE` with reason `NOT_READY` (`cause`: `"index_empty"`).
  @$pb.TagNumber(8)
  $fixnum.Int64 get atCheckpoint => $_getI64(7);
  @$pb.TagNumber(8)
  set atCheckpoint($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasAtCheckpoint() => $_has(7);
  @$pb.TagNumber(8)
  void clearAtCheckpoint() => $_clearField(8);

  /// Optional. Ownership category to list. When unset, defaults to
  /// `Owner.OwnerKind.ADDRESS`.
  ///
  /// Supported values:
  /// - `ADDRESS`: objects owned by the `owner` address, including
  ///   consensus-address-owned (`CONSENSUS_ADDRESS`) objects. Requires `owner`.
  /// - `OBJECT`: objects owned by the `owner` parent `ObjectId` (usable with
  ///   `object_type` or `filter`). Requires `owner`.
  /// - `SHARED`: shared objects. `owner` must be unset.
  /// - `IMMUTABLE`: immutable objects. `owner` must be unset.
  ///
  /// `OBJECT`, `SHARED`, and `IMMUTABLE` require `options`, `at_checkpoint`, or
  /// a checkpoint-pinned `page_token`; plain `page_size` / `page_token` paging
  /// for those kinds fails with `INVALID_ARGUMENT`.
  ///
  /// `OWNER_KIND_UNKNOWN` and `CONSENSUS_ADDRESS` fail with `INVALID_ARGUMENT`
  /// (`ADDRESS` already includes consensus-address-owned objects).
  @$pb.TagNumber(9)
  $6.Owner_OwnerKind get ownerKind => $_getN(8);
  @$pb.TagNumber(9)
  set ownerKind($6.Owner_OwnerKind value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasOwnerKind() => $_has(8);
  @$pb.TagNumber(9)
  void clearOwnerKind() => $_clearField(9);
}

class ListOwnedObjectsResponse extends $pb.GeneratedMessage {
  factory ListOwnedObjectsResponse({
    $core.Iterable<$4.Object>? objects,
    $core.List<$core.int>? nextPageToken,
    $core.Iterable<$core.List<$core.int>>? cursors,
    $1.QueryEnd? end,
  }) {
    final result = create();
    if (objects != null) result.objects.addAll(objects);
    if (nextPageToken != null) result.nextPageToken = nextPageToken;
    if (cursors != null) result.cursors.addAll(cursors);
    if (end != null) result.end = end;
    return result;
  }

  ListOwnedObjectsResponse._();

  factory ListOwnedObjectsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListOwnedObjectsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListOwnedObjectsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..pPM<$4.Object>(1, _omitFieldNames ? '' : 'objects',
        subBuilder: $4.Object.create)
    ..a<$core.List<$core.int>>(
        2, _omitFieldNames ? '' : 'nextPageToken', $pb.PbFieldType.OY)
    ..p<$core.List<$core.int>>(
        3, _omitFieldNames ? '' : 'cursors', $pb.PbFieldType.PY)
    ..aOM<$1.QueryEnd>(4, _omitFieldNames ? '' : 'end',
        subBuilder: $1.QueryEnd.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListOwnedObjectsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListOwnedObjectsResponse copyWith(
          void Function(ListOwnedObjectsResponse) updates) =>
      super.copyWith((message) => updates(message as ListOwnedObjectsResponse))
          as ListOwnedObjectsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListOwnedObjectsResponse create() => ListOwnedObjectsResponse._();
  @$core.override
  ListOwnedObjectsResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static ListOwnedObjectsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListOwnedObjectsResponse>(create);
  static ListOwnedObjectsResponse? _defaultInstance;

  /// Page of matching objects, in canonical order (see
  /// `ListOwnedObjectsRequest.options`), or in reverse when `options.ordering`
  /// is `ORDERING_DESCENDING`.
  @$pb.TagNumber(1)
  $pb.PbList<$4.Object> get objects => $_getList(0);

  /// A token, which can be sent as `page_token` to retrieve the next page.
  /// If this field is omitted, there are no subsequent pages. Never set when
  /// `ListOwnedObjectsRequest.options` is set.
  @$pb.TagNumber(2)
  $core.List<$core.int> get nextPageToken => $_getN(1);
  @$pb.TagNumber(2)
  set nextPageToken($core.List<$core.int> value) => $_setBytes(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNextPageToken() => $_has(1);
  @$pb.TagNumber(2)
  void clearNextPageToken() => $_clearField(2);

  /// Opaque cursor for each entry in `objects`, in matching index order, for
  /// use as `ListOwnedObjectsRequest.options.after` or `options.before`. Set
  /// only when `ListOwnedObjectsRequest.options` is set.
  @$pb.TagNumber(3)
  $pb.PbList<$core.List<$core.int>> get cursors => $_getList(2);

  /// Set on every response when `ListOwnedObjectsRequest.options` is set, and
  /// never otherwise. A page that stops at `options.limit` or the server's
  /// response-size limit ends with `QUERY_END_REASON_ITEM_LIMIT` (so a page
  /// shorter than `options.limit` can still end with
  /// `QUERY_END_REASON_ITEM_LIMIT`). A page that exhausts its interval ends
  /// with:
  ///
  /// - `QUERY_END_REASON_CHECKPOINT_BOUND`: reached the end of the matching
  ///   objects.
  /// - `QUERY_END_REASON_CURSOR_BOUND`: reached the far cursor (`before`
  ///   ascending, `after` descending).
  @$pb.TagNumber(4)
  $1.QueryEnd get end => $_getN(3);
  @$pb.TagNumber(4)
  set end($1.QueryEnd value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasEnd() => $_has(3);
  @$pb.TagNumber(4)
  void clearEnd() => $_clearField(4);
  @$pb.TagNumber(4)
  $1.QueryEnd ensureEnd() => $_ensure(3);
}

/// Request message for `StateService.ListObjects`.
class ListObjectsRequest extends $pb.GeneratedMessage {
  factory ListObjectsRequest({
    $3.ObjectFilter? filter,
    $2.FieldMask? readMask,
    $1.QueryOptions? options,
    $fixnum.Int64? atCheckpoint,
    $core.String? owner,
    $6.Owner_OwnerKind? ownerKind,
  }) {
    final result = create();
    if (filter != null) result.filter = filter;
    if (readMask != null) result.readMask = readMask;
    if (options != null) result.options = options;
    if (atCheckpoint != null) result.atCheckpoint = atCheckpoint;
    if (owner != null) result.owner = owner;
    if (ownerKind != null) result.ownerKind = ownerKind;
    return result;
  }

  ListObjectsRequest._();

  factory ListObjectsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListObjectsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListObjectsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..aOM<$3.ObjectFilter>(1, _omitFieldNames ? '' : 'filter',
        subBuilder: $3.ObjectFilter.create)
    ..aOM<$2.FieldMask>(2, _omitFieldNames ? '' : 'readMask',
        subBuilder: $2.FieldMask.create)
    ..aOM<$1.QueryOptions>(3, _omitFieldNames ? '' : 'options',
        subBuilder: $1.QueryOptions.create)
    ..a<$fixnum.Int64>(
        4, _omitFieldNames ? '' : 'atCheckpoint', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(5, _omitFieldNames ? '' : 'owner')
    ..aE<$6.Owner_OwnerKind>(6, _omitFieldNames ? '' : 'ownerKind',
        enumValues: $6.Owner_OwnerKind.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListObjectsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListObjectsRequest copyWith(void Function(ListObjectsRequest) updates) =>
      super.copyWith((message) => updates(message as ListObjectsRequest))
          as ListObjectsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListObjectsRequest create() => ListObjectsRequest._();
  @$core.override
  ListObjectsRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static ListObjectsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListObjectsRequest>(create);
  static ListObjectsRequest? _defaultInstance;

  /// Optional. DNF filter over live Move struct objects (see `ObjectFilter`).
  /// Matching objects are returned in the same order as without a filter. If
  /// absent, all live Move struct objects (matching `owner` and `owner_kind`,
  /// if set) as of the checkpoint are listed (packages are not Move struct
  /// objects; use `MovePackageService.ListPackageVersions` for packages).
  ///
  /// The service rejects a filter with more literals in total than it allows
  /// with `INVALID_ARGUMENT`.
  @$pb.TagNumber(1)
  $3.ObjectFilter get filter => $_getN(0);
  @$pb.TagNumber(1)
  set filter($3.ObjectFilter value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasFilter() => $_has(0);
  @$pb.TagNumber(1)
  void clearFilter() => $_clearField(1);
  @$pb.TagNumber(1)
  $3.ObjectFilter ensureFilter() => $_ensure(0);

  /// Mask specifying which fields to read on each `Object`.
  /// If no mask is specified, defaults to `object_id,version,object_type`.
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

  /// Optional. Cursor paging (see `QueryOptions`).
  ///
  /// Canonical order depends on whether the request filters by owner:
  /// - When `owner` and `owner_kind` are both unset: ascending by Move type
  ///   (ordered by the BCS encoding of its `StructTag`, not its string form),
  ///   then by `ObjectId` bytes.
  /// - When `owner` or `owner_kind` is set: ascending by Move type (ordered by
  ///   the BCS encoding of its `StructTag`, not its string form), then for coin
  ///   objects (`0x2::coin::Coin<T>`) by balance descending, then by `ObjectId`
  ///   bytes.
  ///
  /// With `options.ordering` set to `ORDERING_DESCENDING`, items are returned
  /// in reverse order. `limit` defaults to `50` and is coerced to at most
  /// `1000`. Resume from the last item frame's `ListObjectsResponse.cursor`, as
  /// `after` when ascending or `before` when descending.
  ///
  /// Every cursor records the checkpoint of the listing's first page, so every
  /// page of one listing reads the state as of the same checkpoint. A cursor
  /// whose checkpoint differs from `at_checkpoint`, `after` and `before`
  /// cursors from different checkpoints, a malformed cursor, or a cursor from
  /// another listing or owner fails with `INVALID_ARGUMENT`.
  @$pb.TagNumber(3)
  $1.QueryOptions get options => $_getN(2);
  @$pb.TagNumber(3)
  set options($1.QueryOptions value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasOptions() => $_has(2);
  @$pb.TagNumber(3)
  void clearOptions() => $_clearField(3);
  @$pb.TagNumber(3)
  $1.QueryOptions ensureOptions() => $_ensure(2);

  /// Optional. Read objects at the end of this checkpoint, within the
  /// checkpoints the server retains for state reads. When unset on a first page
  /// without cursors, the server reads as of the highest checkpoint it can
  /// serve for state reads (or, when reading under a checkpoint floor, the
  /// admitted checkpoint) and records that checkpoint in the returned cursors.
  /// Each object is loaded at the exact version as of that checkpoint.
  ///
  /// Refusals for `at_checkpoint` or a cursor's checkpoint:
  /// - Below the server's retained checkpoint range for state reads or object
  ///   pruning floor: `OUT_OF_RANGE` with reason `BELOW_EARLIEST_AVAILABLE`.
  /// - Within the retained checkpoint range, but not yet servable on this
  ///   replica (for example while refilling after a restart): `UNAVAILABLE`
  ///   with reason `NOT_READY` (`cause`: `"checkpoint_unavailable"`); retry,
  ///   preferably on another replica.
  /// - Indexed object version missing during a checkpoint-pinned read:
  ///   `UNAVAILABLE` with reason `NOT_READY` (`cause`: `"pruning_race"`, never
  ///   silently skipped).
  /// - Above the highest checkpoint the server can serve for state reads:
  ///   `OUT_OF_RANGE` with reason `ABOVE_LATEST_AVAILABLE` (`bound`:
  ///   `"at_checkpoint"` or `"cursor"`).
  /// - Server not set up for checkpoint-pinned state reads: `UNIMPLEMENTED`
  ///   with reason `NOT_SERVED_HERE`.
  /// - Before the server's state indexes have any checkpoint ready:
  ///   `UNAVAILABLE` with reason `NOT_READY` (`cause`: `"index_empty"`).
  @$pb.TagNumber(4)
  $fixnum.Int64 get atCheckpoint => $_getI64(3);
  @$pb.TagNumber(4)
  set atCheckpoint($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasAtCheckpoint() => $_has(3);
  @$pb.TagNumber(4)
  void clearAtCheckpoint() => $_clearField(4);

  /// Optional. The address of the account (when `owner_kind` is unset or
  /// `ADDRESS`) or parent `ObjectId` (when `owner_kind` is `OBJECT`) that owns
  /// the objects. When `owner` is set and `owner_kind` is unset, `owner_kind`
  /// defaults to `ADDRESS`. Required when `owner_kind` is `ADDRESS` or
  /// `OBJECT`; must be unset when `owner_kind` is `SHARED` or `IMMUTABLE`
  /// (`INVALID_ARGUMENT` otherwise).
  @$pb.TagNumber(5)
  $core.String get owner => $_getSZ(4);
  @$pb.TagNumber(5)
  set owner($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasOwner() => $_has(4);
  @$pb.TagNumber(5)
  void clearOwner() => $_clearField(5);

  /// Optional. Ownership category to filter by. When both `owner` and
  /// `owner_kind` are unset, objects of all owners are listed.
  ///
  /// Supported values:
  /// - `ADDRESS`: objects owned by the `owner` address, including
  ///   consensus-address-owned (`CONSENSUS_ADDRESS`) objects. Requires `owner`.
  /// - `OBJECT`: objects owned by the `owner` parent `ObjectId`. Requires
  ///   `owner`.
  /// - `SHARED`: shared objects. `owner` must be unset.
  /// - `IMMUTABLE`: immutable objects. `owner` must be unset.
  ///
  /// `OWNER_KIND_UNKNOWN` and `CONSENSUS_ADDRESS` fail with `INVALID_ARGUMENT`
  /// (`ADDRESS` already includes consensus-address-owned objects).
  @$pb.TagNumber(6)
  $6.Owner_OwnerKind get ownerKind => $_getN(5);
  @$pb.TagNumber(6)
  set ownerKind($6.Owner_OwnerKind value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasOwnerKind() => $_has(5);
  @$pb.TagNumber(6)
  void clearOwnerKind() => $_clearField(6);
}

/// Response frame for `StateService.ListObjects`.
///
/// A frame that delivers an item sets `object` and `cursor`, in canonical order
/// (see `ListObjectsRequest.options`) or in reverse for `ORDERING_DESCENDING`.
/// `end` is set exactly once, on the final frame of a successful stream: with
/// `QUERY_END_REASON_ITEM_LIMIT` it rides on the last item's frame, and
/// otherwise the final frame leaves `object` and `cursor` unset. In this
/// listing:
///
/// - `QUERY_END_REASON_CHECKPOINT_BOUND`: reached the end of the matching
///   objects.
/// - `QUERY_END_REASON_CURSOR_BOUND`: reached the far cursor (`before`
///   ascending, `after` descending).
class ListObjectsResponse extends $pb.GeneratedMessage {
  factory ListObjectsResponse({
    $4.Object? object,
    $core.List<$core.int>? cursor,
    $1.QueryEnd? end,
  }) {
    final result = create();
    if (object != null) result.object = object;
    if (cursor != null) result.cursor = cursor;
    if (end != null) result.end = end;
    return result;
  }

  ListObjectsResponse._();

  factory ListObjectsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListObjectsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListObjectsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'sui.rpc.v2'),
      createEmptyInstance: create)
    ..aOM<$4.Object>(1, _omitFieldNames ? '' : 'object',
        subBuilder: $4.Object.create)
    ..a<$core.List<$core.int>>(
        2, _omitFieldNames ? '' : 'cursor', $pb.PbFieldType.OY)
    ..aOM<$1.QueryEnd>(3, _omitFieldNames ? '' : 'end',
        subBuilder: $1.QueryEnd.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListObjectsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListObjectsResponse copyWith(void Function(ListObjectsResponse) updates) =>
      super.copyWith((message) => updates(message as ListObjectsResponse))
          as ListObjectsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListObjectsResponse create() => ListObjectsResponse._();
  @$core.override
  ListObjectsResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static ListObjectsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListObjectsResponse>(create);
  static ListObjectsResponse? _defaultInstance;

  /// The matching object, with the fields selected by `read_mask`. Unset on a
  /// final frame that carries only `end`.
  @$pb.TagNumber(1)
  $4.Object get object => $_getN(0);
  @$pb.TagNumber(1)
  set object($4.Object value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasObject() => $_has(0);
  @$pb.TagNumber(1)
  void clearObject() => $_clearField(1);
  @$pb.TagNumber(1)
  $4.Object ensureObject() => $_ensure(0);

  /// Opaque position of this object in the listing, for use as
  /// `ListObjectsRequest.options.after` or `options.before`. Set on every frame
  /// that delivers an `object`; unset on a final frame without an `object`.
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
  $1.QueryEnd get end => $_getN(2);
  @$pb.TagNumber(3)
  set end($1.QueryEnd value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasEnd() => $_has(2);
  @$pb.TagNumber(3)
  void clearEnd() => $_clearField(3);
  @$pb.TagNumber(3)
  $1.QueryEnd ensureEnd() => $_ensure(2);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
