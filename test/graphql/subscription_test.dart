import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:sui_dart/grpc/types.dart' show TransactionResponse;
import 'package:sui_dart/sui.dart';
import 'package:test/test.dart';

/// Answers queries with [query] and subscriptions with the next of [streams].
class _Adapter implements HttpClientAdapter {
  _Adapter({this.query, this.streams = const [], this.status = 200});

  final Map<String, dynamic> Function(Map body)? query;
  final List<Stream<String> Function()> streams;
  final int status;
  final subscriptions = <Map>[];
  final urls = <String>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final body = options.data as Map;
    urls.add(options.uri.toString());
    if (options.headers['accept'] == 'text/event-stream') {
      final next = streams[subscriptions.length];
      subscriptions.add(body);
      return ResponseBody(
        next().map((text) => Uint8List.fromList(utf8.encode(text))),
        status,
        headers: {
          Headers.contentTypeHeader: ['text/event-stream; charset=utf-8'],
        },
      );
    }
    return ResponseBody.fromString(
      jsonEncode(query!(body)),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

SuiGraphQLClient _client(_Adapter adapter) => SuiGraphQLClient(
  endpoint: 'https://example.test/graphql',
  dio: Dio()..httpClientAdapter = adapter,
);

String _event(Map<String, dynamic> payload) =>
    'event: next\ndata: ${jsonEncode(payload)}\n\n';

Map<String, dynamic> _transaction(int checkpoint, String cursor) => {
  'data': {
    'transactions': {
      'cursor': cursor,
      'node': {
        'digest': 'D$checkpoint',
        'sender': {'address': '0x1'},
        'signatures': [],
        'effects': {
          'status': 'SUCCESS',
          'timestamp': null,
          'checkpoint': {'sequenceNumber': checkpoint},
        },
      },
    },
  },
};

void main() {
  group('ServerSentEventParser', () {
    test('handles split lines, CRLF, comments and data-less events', () {
      final parser = ServerSentEventParser(1 << 20);
      final messages = [
        ...parser.feed(': keepalive\r'),
        ...parser.feed('\nevent: next\r\ndata: {"a"'),
        ...parser.feed(':1}\n\nevent: complete\n\n'),
      ];
      expect(messages.map((m) => m.event), ['next', 'complete']);
      expect(messages.first.data, '{"a":1}');
    });

    test('rejects a message over the size limit', () {
      final parser = ServerSentEventParser(8);
      expect(
        () => parser.feed('data: 0123456789').toList(),
        throwsA(isA<GraphQLRequestException>()),
      );
    });
  });

  group('SuiGraphQLClient.subscribe', () {
    test('yields responses until complete, at the subscriptions URL', () async {
      final adapter = _Adapter(
        streams: [
          () => Stream.fromIterable([
            _event({
              'data': {'x': 1},
            }),
            'data: {"errors":[{"message":"m","extensions":{"code":"C"}}]}\n\n',
            'event: complete\n\n',
            _event({
              'data': {'x': 2},
            }),
          ]),
        ],
      );
      final responses = await _client(
        adapter,
      ).subscribe('subscription { x }').toList();
      expect(responses, hasLength(2));
      expect(responses.first.data, {'x': 1});
      expect(responses.last.errors.single.extensions, {'code': 'C'});
      expect(adapter.urls.single, 'https://example.test/graphql/subscriptions');
    });

    test('transport failures carry a retry reason', () async {
      await expectLater(
        _client(
          _Adapter(streams: [() => const Stream.empty()], status: 503),
        ).subscribe('subscription { x }').toList(),
        throwsA(
          isA<GraphQLRequestException>().having(
            (e) => e.reason,
            'reason',
            RetryReason.unavailable,
          ),
        ),
      );
      await expectLater(
        _client(
          _Adapter(
            streams: [() => Stream.error(const FormatException('reset'))],
          ),
        ).subscribe('subscription { x }').toList(),
        throwsA(
          isA<GraphQLRequestException>()
              .having((e) => e.reason, 'reason', RetryReason.unavailable)
              .having((e) => e, 'is', isA<SuiClientError>()),
        ),
      );
    });

    test('a query network failure is a retryable request error', () async {
      final dio = Dio()..httpClientAdapter = _Failing();
      await expectLater(
        SuiGraphQLClient(
          endpoint: 'https://example.test/graphql',
          dio: dio,
        ).getChainIdentifier(),
        throwsA(
          isA<GraphQLRequestException>()
              .having((e) => e.reason, 'reason', RetryReason.unavailable)
              .having((e) => e.cause, 'cause', isA<DioException>()),
        ),
      );
    });

    test('URLs must be absolute http(s) or a path', () {
      expect(
        () => SuiGraphQLClient(endpoint: 'example.test'),
        throwsArgumentError,
      );
      expect(
        () => SuiGraphQLClient(endpoint: '/graphql', subscriptionUrl: 'ws://x'),
        throwsArgumentError,
      );
      expect(
        SuiGraphQLClient(
          endpoint: 'https://a.test/graphql?k=1',
        ).subscriptionUrl,
        'https://a.test/graphql/subscriptions?k=1',
      );
    });
  });

  test(
    'streamTransactions resumes a dropped subscription after its cursor',
    () async {
      final adapter = _Adapter(
        query: (_) => {
          'data': {
            'chainIdentifier': 'chain',
            'checkpoint': {'sequenceNumber': 3},
          },
        },
        streams: [
          () => Stream.fromIterable([
            _event({
              'data': {
                'transactions': {'cursor': 'p1', 'node': null},
              },
            }),
            _event(_transaction(4, 'c4')),
          ]),
          () {
            final controller = StreamController<String>();
            controller.add(_event(_transaction(5, 'c5')));
            return controller.stream;
          },
        ],
      );
      final frames = await _client(adapter)
          .streamTransactions(
            options: const LedgerStreamOptions(
              startCheckpoint: 4,
              retry: StreamRetryOptions(
                initialDelay: Duration(milliseconds: 1),
              ),
            ),
          )
          .take(2)
          .toList();

      expect(
        frames.whereType<StreamItem<TransactionResponse>>().map(
          (f) => f.item.digest,
        ),
        ['D4', 'D5'],
      );
      expect(adapter.subscriptions.first['variables']['filter'], {
        'afterCheckpoint': 3,
      });
      expect(adapter.subscriptions.last['variables']['after'], 'c4');
    },
  );

  group('stream failures', () {
    _Adapter tip() => _Adapter(
      query: (_) => {
        'data': {
          'chainIdentifier': 'chain',
          'checkpoint': {'sequenceNumber': 3},
        },
      },
      streams: [
        () => Stream.fromIterable([
          _event({
            'data': {
              'events': {
                'cursor': 'c1',
                'node': {
                  'sequenceNumber': 0,
                  'sender': {'address': '0x2'},
                  'transactionModule': {
                    'name': 'm',
                    'package': {'address': '0x2'},
                  },
                  'contents': {
                    'type': {'repr': '0x2::m::E'},
                    'json': {},
                    'bcs': '',
                  },
                  'transaction': {
                    'digest': 'D1',
                    'effects': {'checkpoint': null},
                  },
                },
              },
            },
          }),
        ]),
      ],
    );

    test('a live event without a checkpoint is a protocol error', () async {
      await expectLater(
        _client(tip())
            .streamEvents(
              options: const LedgerStreamOptions(startCheckpoint: 4),
            )
            .toList(),
        throwsA(
          isA<SuiStreamError>()
              .having((e) => e.code, 'code', SuiStreamErrorCode.protocol)
              .having(
                (e) => e.message,
                'message',
                'Live events item has no checkpoint',
              ),
        ),
      );
    });

    test(
      'an onStatus callback that throws on Connected ends the stream',
      () async {
        await expectLater(
          _client(tip())
              .streamEvents(
                options: LedgerStreamOptions(
                  startCheckpoint: 4,
                  onStatus: (status) {
                    if (status is StreamConnected) throw StateError('callback');
                  },
                ),
              )
              .toList()
              .timeout(const Duration(seconds: 2)),
          throwsStateError,
        );
      },
    );

    test(
      'a malformed body is not retryable; bad variables fail first',
      () async {
        final dio = Dio()..httpClientAdapter = _Body('{not json');
        final client = SuiGraphQLClient(
          endpoint: 'https://example.test/graphql',
          dio: dio,
        );
        await expectLater(
          client.query('{ x }'),
          throwsA(
            isA<GraphQLRequestException>()
                .having((e) => e.message, 'message', 'Invalid GraphQL response')
                .having((e) => e.reason, 'reason', isNull),
          ),
        );
        await expectLater(
          client.query('{ x }', variables: {'v': Object()}),
          throwsA(isA<JsonUnsupportedObjectError>()),
        );
      },
    );
  });
}

class _Body implements HttpClientAdapter {
  _Body(this.body);
  final String body;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async => ResponseBody.fromString(
    body,
    200,
    headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    },
  );

  @override
  void close({bool force = false}) {}
}

class _Failing implements HttpClientAdapter {
  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) => throw DioException.connectionError(
    requestOptions: options,
    reason: 'refused',
  );

  @override
  void close({bool force = false}) {}
}
