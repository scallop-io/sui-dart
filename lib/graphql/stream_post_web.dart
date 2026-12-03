import 'dart:async';
import 'dart:js_interop';
import 'dart:typed_data';

import 'package:dio/browser.dart' show BrowserHttpClientAdapter;
import 'package:dio/dio.dart';
import 'package:web/web.dart' as web;

/// Dio's browser adapter buffers the whole body, so a subscription runs on a
/// copy of [dio] (same options and interceptors) whose adapter reads the
/// `fetch` body as it arrives. A custom adapter is kept as is.
Dio streamingDio(Dio dio) {
  if (dio.httpClientAdapter is! BrowserHttpClientAdapter) return dio;
  return Dio(dio.options)
    ..httpClientAdapter = _FetchAdapter()
    ..interceptors.clear(keepImplyContentTypeInterceptor: false)
    ..interceptors.addAll(dio.interceptors);
}

class _FetchAdapter implements HttpClientAdapter {
  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final abort = web.AbortController();
    cancelFuture?.then((_) => abort.abort());
    final sent = web.Headers();
    options.headers.forEach((key, value) {
      if (value != null) sent.append(key, '$value');
    });
    final body = requestStream == null
        ? null
        : (await requestStream.expand((chunk) => chunk).toList());
    final response = await web.window
        .fetch(
          options.uri.toString().toJS,
          web.RequestInit(
            method: options.method,
            headers: sent,
            body: body == null ? null : Uint8List.fromList(body).toJS,
            signal: abort.signal,
          ),
        )
        .toDart;
    final type = response.headers.get(Headers.contentTypeHeader);
    return ResponseBody(
      _read(response.body, abort.signal),
      response.status,
      headers: {
        if (type != null) Headers.contentTypeHeader: [type],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

Stream<Uint8List> _read(
  web.ReadableStream? body,
  web.AbortSignal signal,
) async* {
  if (body == null) return;
  final reader = body.getReader() as web.ReadableStreamDefaultReader;
  while (true) {
    final web.ReadableStreamReadResult chunk;
    try {
      chunk = await reader.read().toDart;
    } catch (_) {
      // a cancelled subscription ends quietly
      if (signal.aborted) return;
      rethrow;
    }
    if (chunk.done) return;
    yield (chunk.value as JSUint8Array).toDart;
  }
}
