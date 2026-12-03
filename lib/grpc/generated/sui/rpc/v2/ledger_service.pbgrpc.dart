// This is a generated file - do not edit.
//
// Generated from sui/rpc/v2/ledger_service.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:grpc/service_api.dart' as $grpc;
import 'package:protobuf/protobuf.dart' as $pb;

import 'ledger_service.pb.dart' as $0;

export 'ledger_service.pb.dart';

@$pb.GrpcServiceName('sui.rpc.v2.LedgerService')
class LedgerServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  LedgerServiceClient(super.channel, {super.options, super.interceptors});

  /// Query the service for general information about its current state.
  $grpc.ResponseFuture<$0.GetServiceInfoResponse> getServiceInfo(
    $0.GetServiceInfoRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getServiceInfo, request, options: options);
  }

  $grpc.ResponseFuture<$0.GetObjectResponse> getObject(
    $0.GetObjectRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getObject, request, options: options);
  }

  $grpc.ResponseFuture<$0.BatchGetObjectsResponse> batchGetObjects(
    $0.BatchGetObjectsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$batchGetObjects, request, options: options);
  }

  /// List one object's history: its live versions and the versions at which it
  /// was deleted or wrapped, in ascending or descending version order, one per
  /// response frame, paged by cursor.
  ///
  /// Servers that prune history, such as fullnodes, list the versions they
  /// retain; see `ListObjectVersionsRequest`.
  $grpc.ResponseStream<$0.ListObjectVersionsResponse> listObjectVersions(
    $0.ListObjectVersionsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(
        _$listObjectVersions, $async.Stream.fromIterable([request]),
        options: options);
  }

  $grpc.ResponseFuture<$0.GetTransactionResponse> getTransaction(
    $0.GetTransactionRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getTransaction, request, options: options);
  }

  $grpc.ResponseFuture<$0.BatchGetTransactionsResponse> batchGetTransactions(
    $0.BatchGetTransactionsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$batchGetTransactions, request, options: options);
  }

  $grpc.ResponseFuture<$0.GetCheckpointResponse> getCheckpoint(
    $0.GetCheckpointRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getCheckpoint, request, options: options);
  }

  $grpc.ResponseFuture<$0.GetEpochResponse> getEpoch(
    $0.GetEpochRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getEpoch, request, options: options);
  }

  /// Get the protocol config of a protocol version.
  ///
  /// With `version` unset, it returns the config of the current protocol
  /// version: on fullnodes, the version of their live system state; on kv-rpc,
  /// the version in force at the highest checkpoint it has indexed. A
  /// `version` above the current one fails with `NOT_FOUND`. kv-rpc also
  /// answers `NOT_FOUND` for a version the chain skipped: a protocol upgrade
  /// can advance the version by more than one, and a skipped version has no
  /// config. Fullnodes compute configs from their own binary and serve every
  /// version up to the current one.
  ///
  /// A server not set up to serve this method fails with `UNIMPLEMENTED` and
  /// reason `NOT_SERVED_HERE`.
  $grpc.ResponseFuture<$0.GetProtocolConfigResponse> getProtocolConfig(
    $0.GetProtocolConfigRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getProtocolConfig, request, options: options);
  }

  /// List checkpoints matching the provided filters.
  ///
  /// Checkpoints are returned in ascending or descending checkpoint sequence
  /// number order according to the query options ordering.
  /// A checkpoint matches if any transaction it contains satisfies the filter.
  $grpc.ResponseStream<$0.ListCheckpointsResponse> listCheckpoints(
    $0.ListCheckpointsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(
        _$listCheckpoints, $async.Stream.fromIterable([request]),
        options: options);
  }

  /// List transactions matching the provided filters.
  ///
  /// Transactions are returned in ascending or descending transaction sequence
  /// order according to the query options ordering.
  $grpc.ResponseStream<$0.ListTransactionsResponse> listTransactions(
    $0.ListTransactionsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(
        _$listTransactions, $async.Stream.fromIterable([request]),
        options: options);
  }

  /// List events matching the provided filters.
  ///
  /// Events are returned in ascending or descending packed event sequence order
  /// according to the query options ordering.
  $grpc.ResponseStream<$0.ListEventsResponse> listEvents(
    $0.ListEventsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(
        _$listEvents, $async.Stream.fromIterable([request]),
        options: options);
  }

  // method descriptors

  static final _$getServiceInfo =
      $grpc.ClientMethod<$0.GetServiceInfoRequest, $0.GetServiceInfoResponse>(
          '/sui.rpc.v2.LedgerService/GetServiceInfo',
          ($0.GetServiceInfoRequest value) => value.writeToBuffer(),
          $0.GetServiceInfoResponse.fromBuffer);
  static final _$getObject =
      $grpc.ClientMethod<$0.GetObjectRequest, $0.GetObjectResponse>(
          '/sui.rpc.v2.LedgerService/GetObject',
          ($0.GetObjectRequest value) => value.writeToBuffer(),
          $0.GetObjectResponse.fromBuffer);
  static final _$batchGetObjects =
      $grpc.ClientMethod<$0.BatchGetObjectsRequest, $0.BatchGetObjectsResponse>(
          '/sui.rpc.v2.LedgerService/BatchGetObjects',
          ($0.BatchGetObjectsRequest value) => value.writeToBuffer(),
          $0.BatchGetObjectsResponse.fromBuffer);
  static final _$listObjectVersions = $grpc.ClientMethod<
          $0.ListObjectVersionsRequest, $0.ListObjectVersionsResponse>(
      '/sui.rpc.v2.LedgerService/ListObjectVersions',
      ($0.ListObjectVersionsRequest value) => value.writeToBuffer(),
      $0.ListObjectVersionsResponse.fromBuffer);
  static final _$getTransaction =
      $grpc.ClientMethod<$0.GetTransactionRequest, $0.GetTransactionResponse>(
          '/sui.rpc.v2.LedgerService/GetTransaction',
          ($0.GetTransactionRequest value) => value.writeToBuffer(),
          $0.GetTransactionResponse.fromBuffer);
  static final _$batchGetTransactions = $grpc.ClientMethod<
          $0.BatchGetTransactionsRequest, $0.BatchGetTransactionsResponse>(
      '/sui.rpc.v2.LedgerService/BatchGetTransactions',
      ($0.BatchGetTransactionsRequest value) => value.writeToBuffer(),
      $0.BatchGetTransactionsResponse.fromBuffer);
  static final _$getCheckpoint =
      $grpc.ClientMethod<$0.GetCheckpointRequest, $0.GetCheckpointResponse>(
          '/sui.rpc.v2.LedgerService/GetCheckpoint',
          ($0.GetCheckpointRequest value) => value.writeToBuffer(),
          $0.GetCheckpointResponse.fromBuffer);
  static final _$getEpoch =
      $grpc.ClientMethod<$0.GetEpochRequest, $0.GetEpochResponse>(
          '/sui.rpc.v2.LedgerService/GetEpoch',
          ($0.GetEpochRequest value) => value.writeToBuffer(),
          $0.GetEpochResponse.fromBuffer);
  static final _$getProtocolConfig = $grpc.ClientMethod<
          $0.GetProtocolConfigRequest, $0.GetProtocolConfigResponse>(
      '/sui.rpc.v2.LedgerService/GetProtocolConfig',
      ($0.GetProtocolConfigRequest value) => value.writeToBuffer(),
      $0.GetProtocolConfigResponse.fromBuffer);
  static final _$listCheckpoints =
      $grpc.ClientMethod<$0.ListCheckpointsRequest, $0.ListCheckpointsResponse>(
          '/sui.rpc.v2.LedgerService/ListCheckpoints',
          ($0.ListCheckpointsRequest value) => value.writeToBuffer(),
          $0.ListCheckpointsResponse.fromBuffer);
  static final _$listTransactions = $grpc.ClientMethod<
          $0.ListTransactionsRequest, $0.ListTransactionsResponse>(
      '/sui.rpc.v2.LedgerService/ListTransactions',
      ($0.ListTransactionsRequest value) => value.writeToBuffer(),
      $0.ListTransactionsResponse.fromBuffer);
  static final _$listEvents =
      $grpc.ClientMethod<$0.ListEventsRequest, $0.ListEventsResponse>(
          '/sui.rpc.v2.LedgerService/ListEvents',
          ($0.ListEventsRequest value) => value.writeToBuffer(),
          $0.ListEventsResponse.fromBuffer);
}

@$pb.GrpcServiceName('sui.rpc.v2.LedgerService')
abstract class LedgerServiceBase extends $grpc.Service {
  $core.String get $name => 'sui.rpc.v2.LedgerService';

  LedgerServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.GetServiceInfoRequest,
            $0.GetServiceInfoResponse>(
        'GetServiceInfo',
        getServiceInfo_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.GetServiceInfoRequest.fromBuffer(value),
        ($0.GetServiceInfoResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.GetObjectRequest, $0.GetObjectResponse>(
        'GetObject',
        getObject_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.GetObjectRequest.fromBuffer(value),
        ($0.GetObjectResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.BatchGetObjectsRequest,
            $0.BatchGetObjectsResponse>(
        'BatchGetObjects',
        batchGetObjects_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.BatchGetObjectsRequest.fromBuffer(value),
        ($0.BatchGetObjectsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ListObjectVersionsRequest,
            $0.ListObjectVersionsResponse>(
        'ListObjectVersions',
        listObjectVersions_Pre,
        false,
        true,
        ($core.List<$core.int> value) =>
            $0.ListObjectVersionsRequest.fromBuffer(value),
        ($0.ListObjectVersionsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.GetTransactionRequest,
            $0.GetTransactionResponse>(
        'GetTransaction',
        getTransaction_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.GetTransactionRequest.fromBuffer(value),
        ($0.GetTransactionResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.BatchGetTransactionsRequest,
            $0.BatchGetTransactionsResponse>(
        'BatchGetTransactions',
        batchGetTransactions_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.BatchGetTransactionsRequest.fromBuffer(value),
        ($0.BatchGetTransactionsResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.GetCheckpointRequest, $0.GetCheckpointResponse>(
            'GetCheckpoint',
            getCheckpoint_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.GetCheckpointRequest.fromBuffer(value),
            ($0.GetCheckpointResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.GetEpochRequest, $0.GetEpochResponse>(
        'GetEpoch',
        getEpoch_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.GetEpochRequest.fromBuffer(value),
        ($0.GetEpochResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.GetProtocolConfigRequest,
            $0.GetProtocolConfigResponse>(
        'GetProtocolConfig',
        getProtocolConfig_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.GetProtocolConfigRequest.fromBuffer(value),
        ($0.GetProtocolConfigResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ListCheckpointsRequest,
            $0.ListCheckpointsResponse>(
        'ListCheckpoints',
        listCheckpoints_Pre,
        false,
        true,
        ($core.List<$core.int> value) =>
            $0.ListCheckpointsRequest.fromBuffer(value),
        ($0.ListCheckpointsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ListTransactionsRequest,
            $0.ListTransactionsResponse>(
        'ListTransactions',
        listTransactions_Pre,
        false,
        true,
        ($core.List<$core.int> value) =>
            $0.ListTransactionsRequest.fromBuffer(value),
        ($0.ListTransactionsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ListEventsRequest, $0.ListEventsResponse>(
        'ListEvents',
        listEvents_Pre,
        false,
        true,
        ($core.List<$core.int> value) => $0.ListEventsRequest.fromBuffer(value),
        ($0.ListEventsResponse value) => value.writeToBuffer()));
  }

  $async.Future<$0.GetServiceInfoResponse> getServiceInfo_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.GetServiceInfoRequest> $request) async {
    return getServiceInfo($call, await $request);
  }

  $async.Future<$0.GetServiceInfoResponse> getServiceInfo(
      $grpc.ServiceCall call, $0.GetServiceInfoRequest request);

  $async.Future<$0.GetObjectResponse> getObject_Pre($grpc.ServiceCall $call,
      $async.Future<$0.GetObjectRequest> $request) async {
    return getObject($call, await $request);
  }

  $async.Future<$0.GetObjectResponse> getObject(
      $grpc.ServiceCall call, $0.GetObjectRequest request);

  $async.Future<$0.BatchGetObjectsResponse> batchGetObjects_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.BatchGetObjectsRequest> $request) async {
    return batchGetObjects($call, await $request);
  }

  $async.Future<$0.BatchGetObjectsResponse> batchGetObjects(
      $grpc.ServiceCall call, $0.BatchGetObjectsRequest request);

  $async.Stream<$0.ListObjectVersionsResponse> listObjectVersions_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ListObjectVersionsRequest> $request) async* {
    yield* listObjectVersions($call, await $request);
  }

  $async.Stream<$0.ListObjectVersionsResponse> listObjectVersions(
      $grpc.ServiceCall call, $0.ListObjectVersionsRequest request);

  $async.Future<$0.GetTransactionResponse> getTransaction_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.GetTransactionRequest> $request) async {
    return getTransaction($call, await $request);
  }

  $async.Future<$0.GetTransactionResponse> getTransaction(
      $grpc.ServiceCall call, $0.GetTransactionRequest request);

  $async.Future<$0.BatchGetTransactionsResponse> batchGetTransactions_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.BatchGetTransactionsRequest> $request) async {
    return batchGetTransactions($call, await $request);
  }

  $async.Future<$0.BatchGetTransactionsResponse> batchGetTransactions(
      $grpc.ServiceCall call, $0.BatchGetTransactionsRequest request);

  $async.Future<$0.GetCheckpointResponse> getCheckpoint_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.GetCheckpointRequest> $request) async {
    return getCheckpoint($call, await $request);
  }

  $async.Future<$0.GetCheckpointResponse> getCheckpoint(
      $grpc.ServiceCall call, $0.GetCheckpointRequest request);

  $async.Future<$0.GetEpochResponse> getEpoch_Pre($grpc.ServiceCall $call,
      $async.Future<$0.GetEpochRequest> $request) async {
    return getEpoch($call, await $request);
  }

  $async.Future<$0.GetEpochResponse> getEpoch(
      $grpc.ServiceCall call, $0.GetEpochRequest request);

  $async.Future<$0.GetProtocolConfigResponse> getProtocolConfig_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.GetProtocolConfigRequest> $request) async {
    return getProtocolConfig($call, await $request);
  }

  $async.Future<$0.GetProtocolConfigResponse> getProtocolConfig(
      $grpc.ServiceCall call, $0.GetProtocolConfigRequest request);

  $async.Stream<$0.ListCheckpointsResponse> listCheckpoints_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ListCheckpointsRequest> $request) async* {
    yield* listCheckpoints($call, await $request);
  }

  $async.Stream<$0.ListCheckpointsResponse> listCheckpoints(
      $grpc.ServiceCall call, $0.ListCheckpointsRequest request);

  $async.Stream<$0.ListTransactionsResponse> listTransactions_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ListTransactionsRequest> $request) async* {
    yield* listTransactions($call, await $request);
  }

  $async.Stream<$0.ListTransactionsResponse> listTransactions(
      $grpc.ServiceCall call, $0.ListTransactionsRequest request);

  $async.Stream<$0.ListEventsResponse> listEvents_Pre($grpc.ServiceCall $call,
      $async.Future<$0.ListEventsRequest> $request) async* {
    yield* listEvents($call, await $request);
  }

  $async.Stream<$0.ListEventsResponse> listEvents(
      $grpc.ServiceCall call, $0.ListEventsRequest request);
}
