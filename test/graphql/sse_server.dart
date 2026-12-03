import 'dart:convert';
import 'dart:io';

/// An SSE endpoint for the browser test: one event, then a second one once
/// the test says so. A path ending in `/echo` answers with the request.
Future<void> hybridMain(dynamic channel) async {
  final server = await HttpServer.bind('localhost', 0);
  final Future<Object?> finish = channel.stream.first;
  server.listen((request) async {
    final response = request.response;
    response.headers
      ..set('access-control-allow-origin', '*')
      ..set('access-control-allow-headers', '*');
    if (request.method == 'OPTIONS') return response.close();
    await request.drain<void>();
    response
      ..bufferOutput = false
      ..headers.contentType = ContentType('text', 'event-stream');
    if (request.uri.path.endsWith('/echo')) {
      final headers = <String, String>{};
      request.headers.forEach(
        (name, values) => headers[name] = values.join('|'),
      );
      final data = {'uri': '${request.uri}', 'headers': headers};
      response.write('event: next\ndata: ${jsonEncode({'data': data})}\n\n');
      return response.close();
    }
    response.write('event: next\ndata: {"data":{"n":1}}\n\n');
    await response.flush();
    await finish;
    response.write(
      'event: next\ndata: {"data":{"n":2}}\n\nevent: complete\n\n',
    );
    await response.close();
  });
  channel.sink.add(server.port);
}
