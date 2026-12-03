import 'dart:convert';
import 'dart:typed_data';

import 'package:grpc/grpc.dart';
import 'package:sui_dart/grpc/sui_grpc_client.dart';
import 'package:sui_dart/sui.dart';
import 'package:test/test.dart';

Transaction _aliasCall() =>
    Transaction()
      ..moveCall('0x2::address_alias::add', arguments: [Uint8List(1)]);

final _restricted = throwsA(
  isA<StateError>().having(
    (e) => e.message,
    'message',
    contains(
      'command 0 calls ${normalizeSuiAddress('0x2')}::address_alias::add',
    ),
  ),
);

void main() {
  group('restrictedMoveCalls', () {
    test('building or serializing an address_alias call throws by default', () {
      expect(
        _aliasCall().build(BuildOptions(onlyTransactionKind: true)),
        _restricted,
      );
      expect(() => _aliasCall().toJson(), _restricted);
      expect(_aliasCall().toJsonAsync(), _restricted);
    });

    test('a per-call list takes precedence; [] allows all', () async {
      final client = SuiGraphQLClient(
        endpoint: 'https://example.test/graphql',
        restrictedMoveCalls: ['0x2::coin'],
      );
      await _aliasCall().build(
        BuildOptions(
          onlyTransactionKind: true,
          restrictedMoveCalls: [],
          client: client.core,
        ),
      );
      // the client's own list replaces the default
      await _aliasCall().build(
        BuildOptions(onlyTransactionKind: true, client: client.core),
      );
      expect(
        () => _aliasCall().toJson(
          SerializeTransactionOptions(restrictedMoveCalls: ['0x2']),
        ),
        throwsStateError,
      );
    });

    test('findRestrictedMoveCalls matches whole path segments', () {
      final data =
          (Transaction()
                ..moveCall('0x2::address_alias_x::f')
                ..moveCall('0x02::address_alias::remove'))
              .getData();
      final calls = findRestrictedMoveCalls(data);
      expect(calls.single.index, 1);
      expect(calls.single.matchedBy, '0x2::address_alias');
      expect(findRestrictedMoveCalls(data, []), isEmpty);
    });

    test('validateRestrictedMoveCalls rejects malformed entries', () {
      for (final entry in ['', '0x', '0x2::a::b::c', '0x2::1bad', 'zz']) {
        expect(
          () => validateRestrictedMoveCalls([entry]),
          throwsArgumentError,
          reason: entry,
        );
      }
      validateRestrictedMoveCalls(['0x2', '0x2::m', '0x2::m::f']);
      expect(
        () => SuiGraphQLClient(endpoint: '/g', restrictedMoveCalls: ['zz']),
        throwsArgumentError,
      );
    });
  });

  test('the restricted check runs before the missing-sender error', () {
    expect(_aliasCall().build(), _restricted);
  });

  test('a resolver cannot change the list the build checks', () async {
    final list = [...DEFAULT_RESTRICTED_MOVE_CALLS];
    final tx = _aliasCall()
      ..add({
        r'$kind': r'$Intent',
        r'$Intent': {'name': 'Clear', 'inputs': {}, 'data': {}},
      })
      ..addIntentResolver('Clear', (data, options, next) async {
        options.restrictedMoveCalls!.clear();
        data.commands.removeWhere((c) => c[r'$kind'] == r'$Intent');
        await next();
      });
    await expectLater(
      tx.build(
        BuildOptions(onlyTransactionKind: true, restrictedMoveCalls: list),
      ),
      _restricted,
    );
  });

  test('untyped pure values are rejected on gRPC', () async {
    final tx = Transaction.from(
      jsonEncode({
        'version': 2,
        'sender': '0x1',
        'expiration': null,
        'gasData': {
          'budget': null,
          'price': null,
          'owner': null,
          'payment': null,
        },
        'inputs': [
          {
            'UnresolvedPure': {'value': 5},
          },
        ],
        'commands': [
          {
            'MoveCall': {
              'package': '0x2',
              'module': 'example',
              'function': 'run',
              'typeArguments': [],
              'arguments': [
                {'Input': 0},
              ],
            },
          },
        ],
      }),
    );
    final client = SuiGrpcClient(
      SuiGrpcClientOptions(
        baseUrl: '127.0.0.1',
        port: 1,
        customChannel: ClientChannel(
          '127.0.0.1',
          port: 1,
          options: const ChannelOptions(
            credentials: ChannelCredentials.insecure(),
          ),
        ),
      ),
    );
    await expectLater(
      tx.build(BuildOptions(client: client.core)),
      throwsA(
        isA<ArgumentError>().having(
          (e) => e.message,
          'message',
          'Invalid input: untyped pure values are not supported',
        ),
      ),
    );
    await client.shutdown();
  });
}
