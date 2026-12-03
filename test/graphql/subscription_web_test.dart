@TestOn('browser')
library;

import 'dart:async';

import 'package:dio/dio.dart';
import 'package:sui_dart/sui.dart';
import 'package:test/test.dart';

void main() {
  late int port;
  late dynamic server;
  setUp(() async {
    server = spawnHybridUri('sse_server.dart');
    port = (await server.stream.first as num).toInt();
  });

  test('a subscription request matches the one Dio would send', () async {
    final dio =
        Dio(
            BaseOptions(
              baseUrl: 'http://localhost:$port/api',
              queryParameters: {'k': 'v'},
              headers: {'X-Key': 'a'},
            ),
          )
          ..interceptors.add(
            InterceptorsWrapper(
              onRequest: (options, handler) {
                options.headers['x-auth'] = 'token';
                handler.next(options);
              },
            ),
          );
    final client = SuiGraphQLClient(
      endpoint: '/graphql',
      subscriptionUrl: '/echo',
      dio: dio,
      headers: {'x-key': 'b'},
    );
    final data = (await client.subscribe('subscription { n }').first).data!;
    expect(data['uri'], '/api/echo?k=v');
    expect(data['headers']['x-auth'], 'token');
    expect(data['headers']['x-key'], 'b');
  });

  test('a subscription delivers each event as it arrives', () async {
    final server = spawnHybridUri('sse_server.dart');
    final port = (await server.stream.first as num).toInt();
    final client = SuiGraphQLClient(endpoint: 'http://localhost:$port/graphql');
    final events = StreamIterator(client.subscribe('subscription { n }'));

    // the server holds the response open until it hears back
    expect(await events.moveNext(), isTrue);
    expect(events.current.data, {'n': 1});
    server.sink.add('finish');
    expect(await events.moveNext(), isTrue);
    expect(events.current.data, {'n': 2});
    expect(await events.moveNext(), isFalse);
  }, timeout: const Timeout(Duration(seconds: 20)));
}
