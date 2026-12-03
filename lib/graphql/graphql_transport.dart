import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:sui_dart/graphql/stream_post.dart'
    if (dart.library.js_interop) 'package:sui_dart/graphql/stream_post_web.dart';
import 'package:sui_dart/types/framework.dart';
import 'package:sui_dart/utils/error.dart'
    show RetryReason, SuiClientError, httpStatusReason;

/// GraphQL-over-HTTP transport for Sui queries.
class GraphQLTransport {
  GraphQLTransport(this.endpoint, {Dio? dio, this.headers = const {}})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              connectTimeout: const Duration(seconds: 30),
              sendTimeout: const Duration(seconds: 30),
              receiveTimeout: const Duration(seconds: 30),
            ),
          );

  final String endpoint;
  final Map<String, String> headers;
  final Dio _dio;

  /// Executes [document] without discarding partial data or structured errors.
  Future<GraphQLResponse> request(
    String document, {
    Map<String, dynamic>? variables,
    String? operationName,
    Map<String, dynamic>? extensions,
    CancelToken? cancelToken,
  }) async {
    final data = {
      'query': document,
      'variables': ?variables,
      'operationName': ?operationName,
      'extensions': ?extensions,
    };
    // encoding errors throw here, before the request, so they never retry
    jsonEncode(data);
    late Response<dynamic> response;
    try {
      response = await _dio.post<dynamic>(
        endpoint,
        data: data,
        cancelToken: cancelToken,
        options: Options(
          contentType: Headers.jsonContentType,
          // decoded here, so a malformed body is not a network failure
          responseType: ResponseType.plain,
          headers: {
            'accept': Headers.jsonContentType,
            // request headers beat the Dio's own, so don't mask a caller's
            if (!_dio.options.headers.containsKey(
              CLIENT_PROTOCOL_VERSION_HEADER,
            ))
              CLIENT_PROTOCOL_VERSION_HEADER: '$MAX_PROTOCOL_VERSION',
            ...headers,
          },
          validateStatus: (_) => true,
        ),
      );
    } on DioException catch (error) {
      throw requestFailure(error);
    }

    final statusCode = response.statusCode;
    if (statusCode == null || statusCode < 200 || statusCode >= 300) {
      throw GraphQLRequestException(
        'GraphQL request failed (HTTP ${statusCode ?? 'unknown'})',
        statusCode: statusCode,
        reason: statusCode == null ? null : httpStatusReason(statusCode),
      );
    }

    dynamic rawBody = response.data;
    if (rawBody is String) {
      try {
        rawBody = jsonDecode(rawBody);
      } on FormatException catch (cause) {
        // a protocol error, not a transport failure: no retry reason
        throw GraphQLRequestException('Invalid GraphQL response', cause: cause);
      }
    }
    if (rawBody is! Map) {
      throw const GraphQLRequestException('Invalid GraphQL response');
    }

    final body = Map<String, dynamic>.from(rawBody);
    final rawData = body['data'];
    final rawErrors = body['errors'];
    return GraphQLResponse(
      data: rawData is Map ? Map<String, dynamic>.from(rawData) : null,
      errors: rawErrors is List
          ? rawErrors
                .map(GraphQLError.fromJson)
                .whereType<GraphQLError>()
                .toList()
          : const [],
      extensions: body['extensions'] is Map
          ? Map<String, dynamic>.from(body['extensions'] as Map)
          : null,
    );
  }

  /// Does not reconnect; transport failures are [GraphQLRequestException]s.
  /// Cancelling closes the request. [onOpen] runs once the stream opens.
  Stream<GraphQLResponse> subscribe(
    String url,
    String document, {
    Map<String, dynamic>? variables,
    String? operationName,
    Map<String, dynamic>? extensions,
    void Function()? onOpen,
  }) {
    final cancel = CancelToken();
    late StreamController<GraphQLResponse> controller;
    StreamSubscription<Uint8List>? body;

    Future<void> run() async {
      final data = {
        'query': document,
        'variables': ?variables,
        'operationName': ?operationName,
        'extensions': ?extensions,
      };
      final Response<ResponseBody> response;
      try {
        jsonEncode(data);
        response = await streamingDio(_dio).post<ResponseBody>(
          url,
          data: data,
          cancelToken: cancel,
          options: Options(
            contentType: Headers.jsonContentType,
            responseType: ResponseType.stream,
            headers: {
              'accept': 'text/event-stream',
              if (!_dio.options.headers.containsKey(
                CLIENT_PROTOCOL_VERSION_HEADER,
              ))
                CLIENT_PROTOCOL_VERSION_HEADER: '$MAX_PROTOCOL_VERSION',
              ...headers,
            },
            validateStatus: (_) => true,
          ),
        );
      } on DioException catch (error) {
        if (!cancel.isCancelled) controller.addError(requestFailure(error));
        await controller.close();
        return;
      } catch (error, stack) {
        controller.addError(error, stack);
        await controller.close();
        return;
      }
      if (cancel.isCancelled) return;

      final status = response.statusCode ?? 0;
      final type = response.headers
          .value(Headers.contentTypeHeader)
          ?.split(';')
          .first
          .trim()
          .toLowerCase();
      final GraphQLRequestException? failure = status < 200 || status >= 300
          ? GraphQLRequestException(
              'GraphQL subscription failed (HTTP $status)',
              statusCode: status,
              reason: httpStatusReason(status),
            )
          : type != 'text/event-stream' || response.data == null
          ? const GraphQLRequestException(
              'GraphQL subscription requires a text/event-stream response',
            )
          : null;
      if (failure != null) {
        cancel.cancel();
        controller.addError(failure);
        await controller.close();
        return;
      }

      try {
        onOpen?.call();
      } catch (error, stack) {
        cancel.cancel();
        controller.addError(error, stack);
        await controller.close();
        return;
      }
      final parser = ServerSentEventParser(16 * 1024 * 1024);
      final decoder = const Utf8Decoder(allowMalformed: true)
          .startChunkedConversion(
            _SseSink((text) {
              try {
                for (final message in parser.feed(text)) {
                  if (message.event == 'complete') {
                    cancel.cancel();
                    controller.close();
                    return;
                  }
                  if (message.event.isNotEmpty &&
                      message.event != 'next' &&
                      message.event != 'message') {
                    continue;
                  }
                  controller.add(_parseResponse(message.data));
                }
              } on GraphQLRequestException catch (error) {
                cancel.cancel();
                controller.addError(error);
                controller.close();
              }
            }),
          );
      body = response.data!.stream.listen(
        (chunk) {
          if (!controller.isClosed) decoder.add(chunk);
        },
        onError: (Object cause) {
          if (controller.isClosed || cancel.isCancelled) return;
          controller.addError(
            GraphQLRequestException(
              'GraphQL subscription body could not be read',
              reason: RetryReason.unavailable,
              cause: cause,
            ),
          );
          controller.close();
        },
        // Sui closes a finished subscription without a `complete` event.
        onDone: () {
          if (!controller.isClosed) controller.close();
        },
        cancelOnError: true,
      );
    }

    controller = StreamController<GraphQLResponse>(
      onListen: run,
      onPause: () => body?.pause(),
      onResume: () => body?.resume(),
      onCancel: () async {
        cancel.cancel();
        await body?.cancel();
      },
    );
    return controller.stream;
  }

  static GraphQLResponse _parseResponse(String data) {
    final Object? json;
    try {
      json = jsonDecode(data);
    } on FormatException catch (cause) {
      throw GraphQLRequestException(
        'Invalid GraphQL subscription response',
        cause: cause,
      );
    }
    if (json is! Map) {
      throw const GraphQLRequestException(
        'Invalid GraphQL subscription response',
      );
    }
    final rawErrors = json['errors'];
    return GraphQLResponse(
      data: json['data'] is Map
          ? Map<String, dynamic>.from(json['data'] as Map)
          : null,
      errors: rawErrors is List
          ? rawErrors
                .map(GraphQLError.fromJson)
                .whereType<GraphQLError>()
                .toList()
          : const [],
      extensions: json['extensions'] is Map
          ? Map<String, dynamic>.from(json['extensions'] as Map)
          : null,
    );
  }

  /// Executes [document] and returns its `data`, throwing on GraphQL errors.
  Future<Map<String, dynamic>> query(
    String document, {
    Map<String, dynamic>? variables,
    String? operationName,
    Map<String, dynamic>? extensions,
    CancelToken? cancelToken,
  }) async {
    final response = await request(
      document,
      variables: variables,
      operationName: operationName,
      extensions: extensions,
      cancelToken: cancelToken,
    );
    if (response.errors.isNotEmpty) {
      throw GraphQLException(response.errors);
    }
    if (response.data == null) {
      throw const GraphQLRequestException('GraphQL response missing "data"');
    }
    return response.data!;
  }
}

class GraphQLResponse {
  const GraphQLResponse({
    required this.data,
    required this.errors,
    this.extensions,
  });

  final Map<String, dynamic>? data;
  final List<GraphQLError> errors;
  final Map<String, dynamic>? extensions;

  bool get hasErrors => errors.isNotEmpty;
}

class GraphQLError {
  const GraphQLError({
    required this.message,
    this.locations = const [],
    this.path,
    this.extensions,
  });

  final String message;
  final List<GraphQLErrorLocation> locations;
  final List<dynamic>? path;
  final Map<String, dynamic>? extensions;

  static GraphQLError? fromJson(dynamic value) {
    if (value is! Map) return null;
    final json = Map<String, dynamic>.from(value);
    return GraphQLError(
      message: json['message']?.toString() ?? 'Unknown GraphQL error',
      locations: json['locations'] is List
          ? (json['locations'] as List)
                .map(GraphQLErrorLocation.fromJson)
                .whereType<GraphQLErrorLocation>()
                .toList()
          : const [],
      path: json['path'] is List
          ? List<dynamic>.from(json['path'] as List)
          : null,
      extensions: json['extensions'] is Map
          ? Map<String, dynamic>.from(json['extensions'] as Map)
          : null,
    );
  }
}

class GraphQLErrorLocation {
  const GraphQLErrorLocation({required this.line, required this.column});

  final int line;
  final int column;

  static GraphQLErrorLocation? fromJson(dynamic value) {
    if (value is! Map || value['line'] is! num || value['column'] is! num) {
      return null;
    }
    return GraphQLErrorLocation(
      line: (value['line'] as num).toInt(),
      column: (value['column'] as num).toInt(),
    );
  }
}

/// A transport failure of a GraphQL query or subscription, or a malformed
/// response. GraphQL errors in a response body are [GraphQLException]s.
class GraphQLRequestException extends SuiClientError {
  const GraphQLRequestException(
    super.message, {
    this.statusCode,
    this.isCancelled = false,
    this.reason,
    super.cause,
  });

  final int? statusCode;
  final bool isCancelled;

  /// Why repeating the same request may succeed; null when it can't.
  final RetryReason? reason;
}

/// A Dio failure as a request error: a network failure or an unreadable body
/// is retryable as unavailable, an HTTP status by its code.
GraphQLRequestException requestFailure(DioException error) {
  final status = error.response?.statusCode;
  final cancelled = error.type == DioExceptionType.cancel;
  return GraphQLRequestException(
    cancelled
        ? 'GraphQL request cancelled'
        : 'GraphQL request failed${error.message == null ? '' : ': ${error.message}'}',
    statusCode: status,
    isCancelled: cancelled,
    reason: cancelled
        ? null
        : status != null && error.type == DioExceptionType.badResponse
        ? httpStatusReason(status)
        : RetryReason.unavailable,
    cause: error,
  );
}

/// Rejects a URL that fails every request: it must be an absolute http(s)
/// URL or a path starting with `/`.
void assertClientUrl(String url, String name) {
  if (url.startsWith('/')) return;
  final uri = Uri.tryParse(url);
  if (uri != null &&
      (uri.scheme == 'http' || uri.scheme == 'https') &&
      uri.host.isNotEmpty) {
    return;
  }
  throw ArgumentError(
    '$name must be an absolute http(s) URL or a path starting with "/"',
  );
}

class GraphQLException implements Exception {
  GraphQLException(this.errors)
    : message = errors.map((error) => error.message).join('; ');

  final String message;
  final List<GraphQLError> errors;

  @override
  String toString() => 'GraphQLException: $message';
}

class _SseSink implements Sink<String> {
  _SseSink(this._onText);
  final void Function(String text) _onText;

  @override
  void add(String data) => _onText(data);

  @override
  void close() {}
}

class ServerSentEvent {
  const ServerSentEvent(this.event, this.data);

  /// The `event` field, or empty when the message has none.
  final String event;

  /// The `data` lines joined with a newline.
  final String data;
}

/// Incremental `text/event-stream` parser over decoded text. Unlike
/// `EventSource`, it dispatches data-less events so `event: complete` is
/// seen, and ignores `id` and `retry`.
class ServerSentEventParser {
  ServerSentEventParser(this._maxMessageSize);

  final int _maxMessageSize;
  final _line = StringBuffer();
  bool _comment = false;

  /// A CRLF split across chunks ends one line, not two.
  bool _skipLF = false;
  String _event = '';
  final List<String> _data = [];
  int _size = 0;

  Iterable<ServerSentEvent> feed(String chunk) sync* {
    var start = 0;
    if (_skipLF && chunk.isNotEmpty) {
      _skipLF = false;
      if (chunk[0] == '\n') start = 1;
    }
    while (start < chunk.length) {
      if (_line.isEmpty && chunk[start] == ':') _comment = true;
      var end = start;
      while (end < chunk.length && chunk[end] != '\n' && chunk[end] != '\r') {
        end++;
      }
      if (!_comment) _line.write(chunk.substring(start, end));
      if (end == chunk.length) {
        _checkSize();
        return;
      }
      final line = _line.toString();
      final comment = _comment;
      _line.clear();
      _comment = false;
      start = end + 1;
      if (chunk[end] == '\r') {
        if (start == chunk.length) {
          _skipLF = true;
        } else if (chunk[start] == '\n') {
          start++;
        }
      }
      if (comment) continue; // e.g. a keepalive
      final message = _processLine(line);
      if (message != null) yield message;
    }
  }

  ServerSentEvent? _processLine(String line) {
    if (line.isEmpty) {
      final message = _data.isNotEmpty || _event.isNotEmpty
          ? ServerSentEvent(_event, _data.join('\n'))
          : null;
      _event = '';
      _data.clear();
      _size = 0;
      return message;
    }
    _size += line.length + 1;
    _checkSize();
    final colon = line.indexOf(':');
    final field = colon == -1 ? line : line.substring(0, colon);
    var value = colon == -1 ? '' : line.substring(colon + 1);
    if (value.startsWith(' ')) value = value.substring(1);
    if (field == 'event') {
      _event = value;
    } else if (field == 'data') {
      _data.add(value);
    }
    return null;
  }

  // counts the unterminated line too, so a huge line fails early
  void _checkSize() {
    if (_size + _line.length > _maxMessageSize) {
      throw const GraphQLRequestException('GraphQL SSE message is too large');
    }
  }
}
