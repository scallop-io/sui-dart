import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:sui_dart/graphql/operations.graphql.dart' as generated;
import 'package:sui_dart/grpc/types.dart'
    show
        AbortDetail,
        EventFilter,
        MoveTypeMutableReference,
        MoveTypeParameter,
        MoveTypePrimitive,
        MoveTypeReference,
        MoveTypeStruct,
        MoveTypeVector,
        ObjectIncludeOptions,
        ObjectSuccess,
        ObjectError,
        ObjectErrorReason,
        QueryOrder,
        TransactionError,
        TransactionErrorReason,
        TransactionFilter,
        TransactionIncludeOptions;
import 'package:sui_dart/sui.dart';
import 'package:test/test.dart';

class _MockAdapter implements HttpClientAdapter {
  _MockAdapter(this.handler, {this.statusCode = 200});

  final Map<String, dynamic> Function(Map<String, dynamic> body) handler;
  final int statusCode;
  Map<String, dynamic>? lastBody;
  Map<String, dynamic>? lastHeaders;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    lastBody = Map<String, dynamic>.from(options.data as Map);
    lastHeaders = options.headers;
    return ResponseBody.fromString(
      jsonEncode(handler(lastBody!)),
      statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

Dio _dioWith(_MockAdapter adapter) => Dio()..httpClientAdapter = adapter;

/// `0xab` normalized, as the filters send it.
final _pkg = normalizeSuiAddress('0xab');

void main() {
  test('network endpoints and transport request shape', () async {
    expect(
      SuiUrls.graphql(SuiNetwork.mainnet),
      'https://graphql.mainnet.sui.io/graphql',
    );
    expect(
      SuiUrls.graphql(SuiNetwork.localnet),
      'http://127.0.0.1:9125/graphql',
    );

    final adapter = _MockAdapter(
      (_) => {
        'data': {'chainIdentifier': 'chain-id'},
      },
    );
    final client = SuiGraphQLClient(
      endpoint: 'https://example.test/graphql',
      dio: _dioWith(adapter),
      headers: const {'authorization': 'test-value'},
    );

    expect(await client.getChainIdentifier(), 'chain-id');
    expect(adapter.lastBody!['query'], contains('chainIdentifier'));
    expect(adapter.lastBody!.containsKey('variables'), isFalse);
    expect(adapter.lastHeaders!['authorization'], 'test-value');

    final response = await client.query(
      'query Chain { chainIdentifier }',
      operationName: 'Chain',
      extensions: const {'requestId': 'test'},
    );
    expect(response.data!['chainIdentifier'], 'chain-id');
    expect(adapter.lastBody!['operationName'], 'Chain');
    expect(adapter.lastBody!['extensions'], {'requestId': 'test'});
  });

  test('raw queries preserve partial data and structured errors', () async {
    final adapter = _MockAdapter(
      (_) => {
        'data': {'chainIdentifier': 'partial-chain-id'},
        'errors': [
          {
            'message': 'bad filter',
            'locations': [
              {'line': 1, 'column': 2},
            ],
            'path': ['chainIdentifier'],
            'extensions': {'code': 'BAD_FILTER'},
          },
        ],
        'extensions': {'service': 'sui'},
      },
    );
    final client = SuiGraphQLClient(
      endpoint: 'https://example.test/graphql',
      dio: _dioWith(adapter),
    );

    final response = await client.query('{ chainIdentifier }');
    expect(response.data!['chainIdentifier'], 'partial-chain-id');
    expect(response.errors.single.message, 'bad filter');
    expect(response.errors.single.locations.single.line, 1);
    expect(response.errors.single.path, ['chainIdentifier']);
    expect(response.errors.single.extensions!['code'], 'BAD_FILTER');
    expect(response.extensions!['service'], 'sui');

    await expectLater(
      client.getChainIdentifier(),
      throwsA(
        isA<GraphQLException>()
            .having((error) => error.errors, 'errors', hasLength(1))
            .having(
              (error) => error.message,
              'message',
              contains('bad filter'),
            ),
      ),
    );
  });

  test('generated operations return typed data and variables', () async {
    final adapter = _MockAdapter(
      (_) => {
        'data': {'chainIdentifier': 'typed-chain-id'},
      },
    );
    final client = SuiGraphQLClient(
      endpoint: 'https://example.test/graphql',
      dio: _dioWith(adapter),
    );
    final operation =
        GraphQLOperation<generated.Query$ChainIdentifier, GraphQLNoVariables>(
          document: generated.documentNodeQueryChainIdentifier,
          operationName: 'ChainIdentifier',
          decodeData: generated.Query$ChainIdentifier.fromJson,
          encodeVariables: (_) => const {},
        );

    final response = await client.execute(
      operation,
      const GraphQLNoVariables(),
    );

    expect(response.data!.chainIdentifier, 'typed-chain-id');
    expect(adapter.lastBody!['operationName'], 'ChainIdentifier');
    expect(adapter.lastBody!.containsKey('variables'), isFalse);
  });

  test('generated operation decoding failures are explicit', () async {
    final adapter = _MockAdapter(
      (_) => {
        'data': {'chainIdentifier': 42},
      },
    );
    final client = SuiGraphQLClient(
      endpoint: 'https://example.test/graphql',
      dio: _dioWith(adapter),
    );

    await expectLater(
      client.getChainIdentifier(),
      throwsA(isA<GraphQLResponseDecodingException>()),
    );
  });

  test('HTTP errors are rejected before response data is used', () async {
    final adapter = _MockAdapter(
      (_) => {
        'data': {'chainIdentifier': 'must-not-be-used'},
      },
      statusCode: 503,
    );
    final client = SuiGraphQLClient(
      endpoint: 'https://example.test/graphql',
      dio: _dioWith(adapter),
    );

    await expectLater(
      client.getChainIdentifier(),
      throwsA(
        isA<GraphQLRequestException>().having(
          (error) => error.statusCode,
          'statusCode',
          503,
        ),
      ),
    );
  });

  test('cancelled requests use the GraphQL request exception', () async {
    final adapter = _MockAdapter((_) => {'data': <String, dynamic>{}});
    final client = SuiGraphQLClient(
      endpoint: 'https://example.test/graphql',
      dio: _dioWith(adapter),
    );
    final cancelToken = CancelToken()..cancel();

    await expectLater(
      client.query('{ chainIdentifier }', cancelToken: cancelToken),
      throwsA(
        isA<GraphQLRequestException>().having(
          (error) => error.isCancelled,
          'isCancelled',
          isTrue,
        ),
      ),
    );
  });

  test('transaction history requests newest page and parses details', () async {
    final adapter = _MockAdapter((body) {
      expect(body['variables'], {
        'address': '0xabc',
        'first': 2,
        'before': 'older-cursor',
        'showBalanceChanges': true,
        'showObjectChanges': true,
      });
      return {
        'data': {
          'transactions': {
            'pageInfo': {'hasPreviousPage': true, 'startCursor': 'next-cursor'},
            'nodes': [
              {
                'digest': 'D1',
                'sender': {'address': '0xabc'},
                'kind': {
                  '__typename': 'ProgrammableTransaction',
                  'commands': {
                    'pageInfo': {'hasNextPage': true},
                    'nodes': [
                      {
                        '__typename': 'MoveCallCommand',
                        'function': {
                          'name': 'open_obligation',
                          'fullyQualifiedName':
                              '0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::open_obligation::open_obligation',
                        },
                      },
                      {'__typename': 'TransferObjectsCommand'},
                    ],
                  },
                },
                'effects': {
                  'timestamp': '2026-07-20T00:00:00Z',
                  'status': 'SUCCESS',
                  'gasEffects': {
                    'gasSummary': {
                      'computationCost': 1000,
                      'storageCost': 500,
                      'storageRebate': 300,
                    },
                  },
                  'balanceChanges': {
                    'pageInfo': {'hasNextPage': true},
                    'nodes': [
                      {
                        'owner': {'address': '0xabc'},
                        'amount': '-10',
                        'coinType': {'repr': '0x2::sui::SUI'},
                      },
                    ],
                  },
                  'objectChanges': {
                    'pageInfo': {'hasNextPage': false},
                    'nodes': [
                      {
                        'address': '0xobject',
                        'idCreated': false,
                        'idDeleted': false,
                        'inputState': {
                          'owner': {
                            '__typename': 'AddressOwner',
                            'address': {'address': '0xabc'},
                          },
                        },
                        'outputState': {
                          'owner': {
                            '__typename': 'AddressOwner',
                            'address': {'address': '0xdef'},
                          },
                          'asMoveObject': {
                            'contents': {
                              'type': {'repr': '0x1::nft::Nft'},
                            },
                          },
                        },
                      },
                    ],
                  },
                  'events': {
                    'nodes': [
                      {
                        'contents': {
                          'type': {
                            'repr':
                                '0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::mint::MintEvent',
                          },
                        },
                      },
                    ],
                  },
                },
              },
            ],
          },
        },
      };
    });
    final client = SuiGraphQLClient(
      endpoint: 'https://example.test/graphql',
      dio: _dioWith(adapter),
    );

    final page = await client.queryTransactionsByAddress(
      '0xabc',
      first: 2,
      after: 'older-cursor',
      options: const TransactionHistoryOptions(showObjectChanges: true),
    );

    final document = adapter.lastBody!['query'] as String;
    expect(document, contains('affectedAddress'));
    expect(document, contains(r'last: $first'));
    expect(document, contains(r'before: $before'));
    expect(document, contains('balanceChanges'));
    expect(document, contains('objectChanges'));
    expect(document, contains('balanceChanges(first: 50)'));
    expect(document, contains('objectChanges(first: 50)'));
    expect(document, contains('events(first: 50)'));
    expect(document, contains('MoveCallCommand'));
    expect(page.digests, ['D1']);
    expect(page.hasNextPage, isTrue);
    expect(page.endCursor, 'next-cursor');
    expect(page.transactions.single.success, isTrue);
    expect(page.transactions.single.senderAddress, '0xabc');
    expect(page.transactions.single.isProgrammableTransaction, isTrue);
    expect(page.transactions.single.commandTypes, [
      'MoveCallCommand',
      'TransferObjectsCommand',
    ]);
    expect(page.transactions.single.commandTypesTruncated, isTrue);
    expect(page.transactions.single.gasSummary?.netCost, BigInt.from(1200));
    expect(page.transactions.single.balanceChanges.single.amount, '-10');
    expect(page.transactions.single.balanceChangesTruncated, isTrue);
    expect(page.transactions.single.objectChangesTruncated, isFalse);
    expect(page.transactions.single.moveCallNames, ['open_obligation']);
    expect(page.transactions.single.moveCallPackages, [
      '0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf',
    ]);
    expect(page.transactions.single.moveCalls, [
      '0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::open_obligation::open_obligation',
    ]);
    expect(page.transactions.single.eventTypes, [
      '0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::mint::MintEvent',
    ]);
    expect(page.transactions.single.objectChanges.single.toJson(), {
      'objectId': '0xobject',
      'type': '0x1::nft::Nft',
      'kind': 'mutated',
      'from': '0xabc',
      'to': '0xdef',
    });
  });

  test('transaction gas summary is typed and forwards digest', () async {
    final adapter = _MockAdapter((body) {
      expect(body['variables'], {'digest': 'test-digest'});
      return {
        'data': {
          'transaction': {
            'effects': {
              'gasEffects': {
                'gasSummary': {
                  'computationCost': 100,
                  'storageCost': 200,
                  'storageRebate': 50,
                },
              },
            },
          },
        },
      };
    });
    final client = SuiGraphQLClient(
      endpoint: 'https://example.test/graphql',
      dio: _dioWith(adapter),
    );

    final summary = await client.getTransactionGasSummary('test-digest');

    expect(adapter.lastBody!['operationName'], 'TransactionGasSummary');
    expect(summary?.netCost, BigInt.from(250));
  });

  test('history pages come newest first', () async {
    final adapter = _MockAdapter(
      (_) => {
        'data': {
          'transactions': {
            'pageInfo': {'hasPreviousPage': false, 'startCursor': null},
            'nodes': [
              {'digest': 'older'},
              {'digest': 'newer'},
            ],
          },
        },
      },
    );
    final client = SuiGraphQLClient(
      endpoint: 'https://example.test/graphql',
      dio: _dioWith(adapter),
    );

    final page = await client.queryTransactionsBySender('0xabc');
    expect(page.transactions.map((t) => t.digest), ['newer', 'older']);
  });

  test('sender history uses sentAddress and validates page size', () async {
    final adapter = _MockAdapter(
      (_) => {
        'data': {
          'transactions': {
            'pageInfo': {'hasPreviousPage': false, 'startCursor': null},
            'nodes': <Map<String, dynamic>>[],
          },
        },
      },
    );
    final client = SuiGraphQLClient(
      endpoint: 'https://example.test/graphql',
      dio: _dioWith(adapter),
    );

    await client.queryTransactionsBySender('0xabc');
    expect(adapter.lastBody!['query'], contains('sentAddress'));
    await expectLater(
      client.queryTransactionsBySender('0xabc', first: 0),
      throwsRangeError,
    );
    await expectLater(
      client.queryTransactionsBySender('0xabc', first: 51),
      throwsRangeError,
    );
  });

  test('active validators paginate and parse metadata', () async {
    var request = 0;
    final adapter = _MockAdapter((body) {
      request++;
      expect(body['variables']['first'], 50);
      if (request == 2) expect(body['variables']['after'], 'page-2');
      return {
        'data': {
          'epoch': {
            'validatorSet': {
              'activeValidators': {
                'pageInfo': {
                  'hasNextPage': request == 1,
                  'endCursor': request == 1 ? 'page-2' : null,
                },
                'nodes': [
                  {
                    'contents': {
                      'json': {
                        'metadata': {
                          'name': 'Validator $request',
                          'sui_address': '0x$request',
                          'image_url': 'https://example.test/$request.png',
                        },
                        'voting_power': '100',
                        'commission_rate': '200',
                        'next_epoch_stake': '300',
                        'staking_pool': {
                          'id': '0xpool$request',
                          'sui_balance': '400',
                          'pool_token_balance': '500',
                          'activation_epoch': '6',
                        },
                      },
                    },
                  },
                ],
              },
            },
          },
        },
      };
    });
    final client = SuiGraphQLClient(
      endpoint: 'https://example.test/graphql',
      dio: _dioWith(adapter),
    );

    final validators = await client.getActiveValidators(pageSize: 50);
    expect(request, 2);
    expect(validators, hasLength(2));
    expect(validators.first.name, 'Validator 1');
    expect(validators.first.imageUrl, 'https://example.test/1.png');
    expect(validators.first.stakingPoolSuiBalance, BigInt.from(400));
  });

  test('active validator pagination rejects a repeated cursor', () async {
    final adapter = _MockAdapter(
      (_) => {
        'data': {
          'epoch': {
            'validatorSet': {
              'activeValidators': {
                'pageInfo': {'hasNextPage': true, 'endCursor': 'same'},
                'nodes': <Map<String, dynamic>>[],
              },
            },
          },
        },
      },
    );
    final client = SuiGraphQLClient(
      endpoint: 'https://example.test/graphql',
      dio: _dioWith(adapter),
    );

    await expectLater(client.getActiveValidators(), throwsStateError);
  });

  test('epoch, stakes, object history, and events parse results', () async {
    final adapter = _MockAdapter((body) {
      final document = body['query'] as String;
      if (document.contains('epoch(epochId')) {
        return {
          'data': {
            'epoch': {
              'epochId': 42,
              'referenceGasPrice': '1000',
              'totalTransactions': 12,
              'startTimestamp': '2026-07-20T00:00:00Z',
              'endTimestamp': null,
            },
          },
        };
      }
      if (document.contains('StakedSui')) {
        return {
          'data': {
            'address': {
              'objects': {
                'pageInfo': {'hasNextPage': true, 'endCursor': 'next-stake'},
                'nodes': [
                  {
                    'address': '0xstake',
                    'contents': {
                      'json': {
                        'pool_id': '0xpool',
                        'principal': {'value': '99'},
                        'stake_activation_epoch': '40',
                      },
                    },
                  },
                ],
              },
            },
          },
        };
      }
      if (document.contains('affectedObject')) {
        return {
          'data': {
            'transactions': {
              'pageInfo': {'hasNextPage': false, 'endCursor': null},
              'nodes': [
                {'digest': 'object-tx'},
              ],
            },
          },
        };
      }
      return {
        'data': {
          'events': {
            'pageInfo': {'hasNextPage': true, 'endCursor': 'next-event'},
            'nodes': [
              {
                'transactionModule': {'name': 'coin'},
                'sender': {'address': '0xsender'},
                'contents': {
                  'type': {'repr': '0x2::coin::Event'},
                  'json': {'value': 1},
                },
              },
            ],
          },
        },
      };
    });
    final client = SuiGraphQLClient(
      endpoint: 'https://example.test/graphql',
      dio: _dioWith(adapter),
    );

    final epoch = await client.getEpochSummary();
    expect(epoch.epochId, 42);
    expect(epoch.referenceGasPrice, BigInt.from(1000));

    final stakes = await client.getStakes('0xowner');
    expect(stakes.stakes.single.stakedSuiId, '0xstake');
    expect(stakes.stakes.single.principal, BigInt.from(99));
    expect(stakes.hasNextPage, isTrue);
    expect(stakes.endCursor, 'next-stake');

    final objectHistory = await client.queryTransactionsByObject('0xobject');
    expect(objectHistory.digests, ['object-tx']);

    final events = await client.queryEventsByModule('0x2', 'coin');
    expect(events.events.single.module, 'coin');
    expect(events.events.single.sender, '0xsender');
    expect(events.events.single.type, '0x2::coin::Event');
    expect(events.events.single.json, {'value': 1});
    expect(events.hasNextPage, isTrue);
    expect(events.endCursor, 'next-event');
  });

  test('listTransactions pages forward with a function filter', () async {
    final adapter = _MockAdapter((body) {
      expect(body['variables'], {
        'filter': {'function': '$_pkg::coin::mint', 'beforeCheckpoint': 900},
        'first': 2,
        'after': 'cursor-1',
      });
      return {
        'data': {
          'transactions': {
            'pageInfo': {
              'hasNextPage': true,
              'hasPreviousPage': true,
              'startCursor': 'page-start',
              'endCursor': 'page-end',
            },
            'edges': [
              {'cursor': 'c-D1'},
              {'cursor': 'c-D2'},
            ],
            'nodes': [
              {
                'digest': 'D1',
                'signatures': [],
                'effects': {
                  'status': 'SUCCESS',
                  'timestamp': '2026-07-20T00:00:00Z',
                },
              },
              {
                'digest': 'D2',
                'signatures': [],
                'effects': {'status': 'FAILURE', 'timestamp': null},
              },
            ],
          },
        },
      };
    });
    final client = SuiGraphQLClient(
      endpoint: 'https://example.test/graphql',
      dio: _dioWith(adapter),
    );

    final page = await client.listTransactions(
      filter: TransactionFilter(function: '0xab::coin::mint'),
      after: 'cursor-1',
      limit: 2,
      endCheckpoint: 900,
    );

    expect(page.data.map((tx) => tx.digest), ['D1', 'D2']);
    expect(page.data.first.status.success, isTrue);
    expect(page.data.last.status.success, isFalse);
    expect(page.hasNextPage, isTrue);
    expect(page.nextCursor, 'page-end');
    expect(page.startCursor, 'c-D1');
  });

  test('listTransactions reads back for a descending page', () async {
    final adapter = _MockAdapter((body) {
      expect((body['variables'] as Map)['last'], 2);
      expect((body['variables'] as Map)['before'], 'cursor-9');
      expect((body['variables'] as Map).containsKey('first'), isFalse);
      return {
        'data': {
          'transactions': {
            'pageInfo': {
              'hasNextPage': false,
              'hasPreviousPage': true,
              'startCursor': 'page-start',
              'endCursor': 'page-end',
            },
            'edges': [
              {'cursor': 'c-older'},
              {'cursor': 'c-newer'},
            ],
            'nodes': [
              {
                'digest': 'older',
                'signatures': [],
                'effects': {'status': 'SUCCESS', 'timestamp': null},
              },
              {
                'digest': 'newer',
                'signatures': [],
                'effects': {'status': 'SUCCESS', 'timestamp': null},
              },
            ],
          },
        },
      };
    });
    final client = SuiGraphQLClient(
      endpoint: 'https://example.test/graphql',
      dio: _dioWith(adapter),
    );

    final page = await client.listTransactions(before: 'cursor-9', limit: 2);

    // Backwards reads come back ascending; the page is newest first.
    expect(page.data.map((tx) => tx.digest), ['newer', 'older']);
    expect(page.hasNextPage, isTrue);
    expect(page.nextCursor, 'page-start');
    expect(page.startCursor, 'c-newer');
  });

  test('GraphQL page cursors match gRPC at the end of the list', () async {
    var nodes = <Map<String, dynamic>>[];
    final adapter = _MockAdapter(
      (_) => {
        'data': {
          'transactions': {
            'pageInfo': {
              'hasNextPage': false,
              'hasPreviousPage': true,
              'startCursor': 'server-start',
              'endCursor': 'server-end',
            },
            'edges': [
              for (final node in nodes) {'cursor': 'c-${node['digest']}'},
            ],
            'nodes': nodes,
          },
        },
      },
    );
    final client = SuiGraphQLClient(
      endpoint: 'https://example.test/graphql',
      dio: _dioWith(adapter),
    );

    final empty = await client.listTransactions();
    expect(empty.hasNextPage, isFalse);
    expect(empty.nextCursor, isNull);
    expect(empty.startCursor, isNull);

    nodes = [
      {
        'digest': 'D1',
        'signatures': [],
        'effects': {'status': 'SUCCESS', 'timestamp': null},
      },
    ];
    final last = await client.listTransactions();
    expect(last.hasNextPage, isFalse);
    expect(last.nextCursor, 'c-D1');
    expect(last.startCursor, 'c-D1');
  });

  test('listEvents maps event entries', () async {
    final adapter = _MockAdapter((body) {
      expect((body['variables'] as Map)['filter'], {'module': '$_pkg::coin'});
      return {
        'data': {
          'events': {
            'pageInfo': {
              'hasNextPage': false,
              'hasPreviousPage': false,
              'startCursor': 'e-start',
              'endCursor': 'e-end',
            },
            'edges': [
              {'cursor': 'e-1'},
            ],
            'nodes': [
              {
                'sequenceNumber': 3,
                'sender': {'address': '0xsender'},
                'transactionModule': {
                  'name': 'coin',
                  'package': {'address': '0xab'},
                },
                'contents': {
                  'type': {'repr': '0xab::coin::Minted'},
                  'json': {'amount': '5'},
                  'bcs': 'AQID',
                },
                'transaction': {
                  'digest': 'tx-1',
                  'effects': {
                    'checkpoint': {'sequenceNumber': 77},
                  },
                },
              },
            ],
          },
        },
      };
    });
    final client = SuiGraphQLClient(
      endpoint: 'https://example.test/graphql',
      dio: _dioWith(adapter),
    );

    final page = await client.listEvents(
      filter: EventFilter(emitModule: '0xab::coin'),
    );

    final event = page.data.single;
    expect(event.module, 'coin');
    expect(event.packageId, normalizeSuiAddress('0xab'));
    expect(event.sender, normalizeSuiAddress('0xsender'));
    expect(event.eventType, normalizeStructTagString('0xab::coin::Minted'));
    expect(event.bcs, [1, 2, 3]);
    expect(event.json, {'amount': '5'});
    expect(event.checkpoint, '77');
    expect(event.transactionDigest, 'tx-1');
    expect(event.eventIndex, 3);
    expect(page.hasNextPage, isFalse);
  });

  test('ledger queries take a window and any order', () async {
    final adapter = _MockAdapter(
      (_) => {
        'data': {
          'events': {
            'pageInfo': {'hasNextPage': false, 'hasPreviousPage': false},
            'edges': [],
            'nodes': [],
          },
          'transactions': {
            'pageInfo': {'hasNextPage': false, 'hasPreviousPage': false},
            'edges': [],
            'nodes': [],
          },
        },
      },
    );
    final client = SuiGraphQLClient(
      endpoint: 'https://example.test/graphql',
      dio: _dioWith(adapter),
    );

    await client.listEvents(after: 'a', before: 'b', limit: 5);
    expect(adapter.lastBody!['variables'], {
      'filter': <String, dynamic>{},
      'first': 5,
      'after': 'a',
      'before': 'b',
    });

    await client.listEvents(after: 'a', order: QueryOrder.descending, limit: 5);
    expect(adapter.lastBody!['variables'], {
      'filter': <String, dynamic>{},
      'last': 5,
      'after': 'a',
    });

    await client.listTransactions(
      filter: const TransactionFilter(function: '0xab'),
      after: 'a',
    );
    expect(adapter.lastBody!['variables']['filter'], {'function': _pkg});
  });

  test('filter predicates are ANDed as in TS', () async {
    final adapter = _MockAdapter(
      (_) => {
        'data': {
          'events': {
            'pageInfo': {'hasNextPage': false, 'hasPreviousPage': false},
            'edges': [],
            'nodes': [],
          },
          'transactions': {
            'pageInfo': {'hasNextPage': false, 'hasPreviousPage': false},
            'edges': [],
            'nodes': [],
          },
        },
      },
    );
    final client = SuiGraphQLClient(
      endpoint: 'https://example.test/graphql',
      dio: _dioWith(adapter),
    );

    await client.listTransactions(
      filter: const TransactionFilter(sender: '0x1', affectedObject: '0x2'),
    );
    expect(adapter.lastBody!['variables']['filter'], {
      'sentAddress': normalizeSuiAddress('0x1'),
      'affectedObject': normalizeSuiAddress('0x2'),
    });

    await client.listEvents(
      filter: const EventFilter(sender: '0x1', eventType: '0xab::coin::Coin'),
    );
    expect(adapter.lastBody!['variables']['filter'], {
      'sender': normalizeSuiAddress('0x1'),
      'type': '${normalizeSuiAddress('0xab')}::coin::Coin',
    });

    await client.listEvents(filter: const EventFilter(emitModule: '0xab'));
    expect(adapter.lastBody!['variables']['filter'], {'module': _pkg});

    expect(
      () => client.listTransactions(
        filter: const TransactionFilter(
          affectedAddress: '0x1',
          function: '0x2',
        ),
      ),
      throwsArgumentError,
    );
    expect(
      () => client.listEvents(
        filter: const EventFilter(emitModule: '0x2::m', eventType: '0x2::m::E'),
      ),
      throwsArgumentError,
    );
    expect(
      () =>
          client.listEvents(filter: const EventFilter(emitModule: '0x2::m::f')),
      throwsArgumentError,
    );
  });

  test('missing objects come back as typed lookup errors', () async {
    final adapter = _MockAdapter(
      (_) => {
        'data': {
          'multiGetObjects': [null],
        },
      },
    );
    final client = SuiGraphQLClient(
      endpoint: 'https://example.test/graphql',
      dio: _dioWith(adapter),
    );

    final results = await client.getObjects(['0x1']);
    final error = results.single as ObjectError;
    expect(error.reason, ObjectErrorReason.notFound);
    expect(error.code, 'notExists');
    expect(error.objectId, '0x1');
  });

  test('getTransaction keeps the error and honors include', () async {
    Map<String, dynamic> change(String amount) => {
      'owner': {'address': '0x1'},
      'coinType': {'repr': '0x2::sui::SUI'},
      'amount': amount,
    };
    final adapter = _MockAdapter((body) {
      final v = body['variables'] as Map;
      if (body['operationName'] == 'GetTransactionBalanceChanges') {
        expect(v['after'], 'bc-1');
        return {
          'data': {
            'transaction': {
              'effects': {
                'balanceChanges': {
                  'pageInfo': {'hasNextPage': false, 'endCursor': null},
                  'nodes': [change('7')],
                },
              },
            },
          },
        };
      }
      expect(v['includeEvents'], isTrue);
      expect(v['includeEffectsJson'], isTrue);
      expect(v['includeEffects'], isNot(isTrue));
      return {
        'data': {
          'transaction': {
            'digest': 'Dig1',
            'signatures': [
              {'signatureBytes': 'AAEC'},
            ],
            'effects': {
              'status': 'FAILURE',
              'timestamp': null,
              'epoch': {'epochId': 900},
              'executionError': {
                'message': 'InsufficientGas',
                'abortCode': null,
              },
              'effectsJson': {
                'changedObjects': [
                  {
                    'objectId': '0xc0',
                    'objectType': '0x2::coin::Coin<0x2::sui::SUI>',
                  },
                  {
                    'objectId': '0xd1',
                    'outputState': 'OUTPUT_OBJECT_STATE_DOES_NOT_EXIST',
                    'objectType': '0x2::foo::Gone',
                  },
                ],
              },
              'events': {
                'pageInfo': {'hasNextPage': false, 'endCursor': null},
                'nodes': [],
              },
              'balanceChanges': {
                'pageInfo': {'hasNextPage': true, 'endCursor': 'bc-1'},
                'nodes': [change('-5')],
              },
            },
          },
        },
      };
    });
    final client = SuiGraphQLClient(
      endpoint: 'https://example.test/graphql',
      dio: _dioWith(adapter),
    );

    final tx = await client.getTransaction(
      'Dig1',
      include: const TransactionIncludeOptions(
        events: true,
        balanceChanges: true,
        objectTypes: true,
      ),
    );

    expect(tx.status.success, isFalse);
    expect(tx.status.error!.message, 'InsufficientGas');
    expect(tx.epoch, '900');
    expect(tx.signatures, ['AAEC']);
    expect(tx.events, isEmpty);
    expect(tx.balanceChanges!.map((c) => c.amount), ['-5', '7']);
    expect(tx.objectTypes, {
      '0xc0': '0x2::coin::Coin<0x2::sui::SUI>',
      '0xd1': '0x2::foo::Gone',
    });
    expect(tx.effects, isNull);
  });

  test('getMoveFunction parses parameter and return signatures', () async {
    final adapter = _MockAdapter(
      (_) => {
        'data': {
          'package': {
            'module': {
              'function': {
                'name': 'split',
                'isEntry': false,
                'visibility': 'PUBLIC',
                'typeParameters': [
                  {'constraints': []},
                ],
                'parameters': [
                  {
                    'signature': {
                      'ref': '&mut',
                      'body': {
                        'datatype': {
                          'package': '0x2',
                          'module': 'coin',
                          'type': 'Coin',
                          'typeParameters': [
                            {'typeParameter': 0},
                          ],
                        },
                      },
                    },
                  },
                  {
                    'signature': {
                      'ref': null,
                      'body': {'vector': 'u64'},
                    },
                  },
                ],
                'return': [
                  {
                    'signature': {'ref': '&', 'body': 'bool'},
                  },
                ],
              },
            },
          },
        },
      },
    );
    final client = SuiGraphQLClient(
      endpoint: 'https://example.test/graphql',
      dio: _dioWith(adapter),
    );

    final fn = await client.getMoveFunction('0x2', 'coin', 'split');
    final coin = (fn.parameters[0] as MoveTypeMutableReference).body;
    expect((coin as MoveTypeStruct).address, normalizeSuiAddress('0x2'));
    expect((coin.typeArguments.single as MoveTypeParameter).index, 0);
    final vector = fn.parameters[1] as MoveTypeVector;
    expect((vector.element as MoveTypePrimitive).typeName, 'U64');
    final ret = (fn.returnTypes.single as MoveTypeReference).body;
    expect((ret as MoveTypePrimitive).typeName, 'Bool');
  });

  test('getObjects honors include and names packages', () async {
    final adapter = _MockAdapter((body) {
      final v = body['variables'] as Map;
      expect(v['includeContent'], isTrue);
      expect(v['includeObjectBcs'], isTrue);
      return {
        'data': {
          'multiGetObjects': [
            {
              'address': '0x6',
              'version': 5,
              'digest': 'D',
              'owner': null,
              'objectBcs': 'AQI=',
              'previousTransaction': {'digest': 'Prev'},
              'asMoveObject': {
                'contents': {
                  'type': {'repr': '0x2::clock::Clock'},
                  'json': {'timestamp_ms': '1'},
                  'bcs': 'Aw==',
                },
              },
              'asMovePackage': null,
            },
            {
              'address': '0x2',
              'version': 1,
              'digest': 'P',
              'owner': null,
              'asMoveObject': null,
              'asMovePackage': {'address': '0x2'},
            },
          ],
        },
      };
    });
    final client = SuiGraphQLClient(
      endpoint: 'https://example.test/graphql',
      dio: _dioWith(adapter),
    );

    final objects = await client.getObjects(
      ['0x6', '0x2'],
      include: const ObjectIncludeOptions(
        content: true,
        objectBcs: true,
        previousTransaction: true,
      ),
    );
    final clock = (objects[0] as ObjectSuccess).data;
    expect(clock.content, [3]);
    expect(clock.objectBcs, [1, 2]);
    expect(clock.previousTransaction, 'Prev');
    expect((objects[1] as ObjectSuccess).data.type, 'package');
  });

  test('a missing transaction throws TransactionError', () async {
    final adapter = _MockAdapter(
      (_) => {
        'data': {'transaction': null},
      },
    );
    final client = SuiGraphQLClient(
      endpoint: 'https://example.test/graphql',
      dio: _dioWith(adapter),
    );

    await expectLater(
      client.getTransaction('0xdead'),
      throwsA(
        isA<TransactionError>()
            .having((e) => e.reason, 'reason', TransactionErrorReason.notFound)
            .having((e) => e.digest, 'digest', '0xdead'),
      ),
    );
  });

  test('resolves a SuiNS name to an address', () async {
    final adapter = _MockAdapter(
      (_) => {
        'data': {
          'address': {'address': '0xabc'},
        },
      },
    );
    final client = SuiGraphQLClient(
      endpoint: 'https://example.test/graphql',
      dio: _dioWith(adapter),
    );

    expect(await client.resolveNameServiceAddress('example.sui'), '0xabc');
    expect(adapter.lastBody!['variables'], {'name': 'example.sui'});
  });

  test('unregistered SuiNS names resolve to null', () async {
    final adapter = _MockAdapter(
      (_) => {
        'data': {'address': null},
      },
    );
    final client = SuiGraphQLClient(
      endpoint: 'https://example.test/graphql',
      dio: _dioWith(adapter),
    );

    expect(await client.resolveNameServiceAddress('missing.sui'), isNull);
  });

  test('dynamic fields carry value bytes only when asked', () async {
    final adapter = _MockAdapter(
      (body) => {
        'data': {
          'address': {
            'dynamicFields': {
              'pageInfo': {'hasNextPage': false, 'endCursor': null},
              'nodes': [
                {
                  'address': '0x1',
                  'name': {
                    'type': {'repr': 'u64'},
                    'bcs': 'Bw==',
                  },
                  'value': {
                    '__typename': 'MoveValue',
                    'type': {'repr': 'bool'},
                    if (body['variables']['includeValue'] == true)
                      'bcs': 'AQ==',
                  },
                },
              ],
            },
          },
        },
      },
    );
    final client = SuiGraphQLClient(
      endpoint: 'https://example.test/graphql',
      dio: _dioWith(adapter),
    );

    final plain = await client.getDynamicFields('0xabc');
    expect(adapter.lastBody!['variables']['includeValue'], false);
    expect(plain.data.single.value, isNull);

    final withValue = await client.getDynamicFields(
      '0xabc',
      includeValue: true,
    );
    expect(withValue.data.single.value!.bcs, Uint8List.fromList([1]));
  });

  test('a dynamic field with no value has an undefined value type', () async {
    final adapter = _MockAdapter(
      (_) => {
        'data': {
          'address': {
            'dynamicFields': {
              'pageInfo': {'hasNextPage': false, 'endCursor': null},
              'nodes': [
                {
                  'address': '0x1',
                  'name': {
                    'type': {'repr': 'u64'},
                    'bcs': 'Bw==',
                  },
                  'value': null,
                },
              ],
            },
          },
        },
      },
    );
    final client = SuiGraphQLClient(
      endpoint: 'https://example.test/graphql',
      dio: _dioWith(adapter),
    );

    final field = (await client.getDynamicFields('0xabc')).data.single;
    expect(field.type, endsWith('::dynamic_field::Field<u64,undefined>'));
  });

  test('protocol config maps attributes and feature flags', () async {
    final adapter = _MockAdapter(
      (_) => {
        'data': {
          'protocolConfigs': {
            'protocolVersion': 92,
            'configs': [
              {'key': 'max_tx_gas', 'value': '50000000000'},
              {'key': 'unset_limit', 'value': null},
            ],
            'featureFlags': [
              {'key': 'enable_coin_registry', 'value': true},
            ],
          },
        },
      },
    );
    final client = SuiGraphQLClient(
      endpoint: 'https://example.test/graphql',
      dio: _dioWith(adapter),
    );

    final config = await client.getProtocolConfig();
    expect(config.protocolVersion, '92');
    expect(config.attributes['max_tx_gas'], '50000000000');
    expect(config.attributes.containsKey('unset_limit'), isTrue);
    expect(config.attributes['unset_limit'], isNull);
    expect(config.featureFlags['enable_coin_registry'], isTrue);
  });

  test('transaction events: 0x0 sender, required module', () async {
    Map<String, dynamic> reply(Map<String, dynamic>? module) => {
      'data': {
        'transaction': {
          'digest': 'D',
          'signatures': [],
          'effects': {
            'status': 'SUCCESS',
            'timestamp': null,
            'events': {
              'pageInfo': {'hasNextPage': false, 'endCursor': null},
              'nodes': [
                {
                  'sender': null,
                  'transactionModule': module,
                  'contents': {
                    'type': {'repr': '0x3::validator::E'},
                    'json': {},
                    'bcs': '',
                  },
                },
              ],
            },
          },
        },
      },
    };
    SuiGraphQLClient client(Map<String, dynamic>? module) => SuiGraphQLClient(
      endpoint: 'https://example.test/graphql',
      dio: _dioWith(_MockAdapter((_) => reply(module))),
    );
    const include = TransactionIncludeOptions(events: true);
    final tx = await client({
      'name': 'validator',
      'package': {'address': '0x3'},
    }).getTransaction('D', include: include);
    expect(tx.events!.single.sender, normalizeSuiAddress('0x0'));
    expect(tx.events!.single.packageId, normalizeSuiAddress('0x3'));

    await expectLater(
      client(null).getTransaction('D', include: include),
      throwsA(
        isA<StateError>().having(
          (e) => e.message,
          'message',
          'Transaction response is missing expected event fields',
        ),
      ),
    );
  });

  test('a missing connection is missing data, not an empty page', () async {
    final client = SuiGraphQLClient(
      endpoint: 'https://example.test/graphql',
      dio: _dioWith(
        _MockAdapter(
          (_) => {
            'data': {'transactions': null, 'events': null, 'checkpoints': null},
          },
        ),
      ),
    );
    final calls = <Future<Object?> Function()>[
      () => client.listTransactions(),
      () => client.listEvents(),
      () => client.listCheckpoints(),
    ];
    for (final call in calls) {
      await expectLater(
        call(),
        throwsA(
          isA<StateError>().having(
            (e) => e.message,
            'message',
            'Missing response data',
          ),
        ),
      );
    }
  });

  test(
    'simulate without a transaction fails; outputs only when asked',
    () async {
      var simulation = <String, dynamic>{};
      final adapter = _MockAdapter(
        (_) => {
          'data': {'simulateTransaction': simulation},
        },
      );
      final client = SuiGraphQLClient(
        endpoint: 'https://example.test/graphql',
        dio: _dioWith(adapter),
      );
      final tx = Transaction()..setSender('0x1');
      await expectLater(client.simulateTransaction(tx), throwsStateError);

      simulation = {
        'effects': {
          'transaction': {
            'digest': 'D',
            'signatures': [],
            'effects': {'status': 'FAILURE', 'timestamp': null},
          },
        },
        'outputs': [
          {
            'returnValues': [
              {'value': null},
            ],
            'mutatedReferences': [],
          },
        ],
      };
      final plain = await client.simulateTransaction(tx);
      expect(adapter.lastBody!['variables']['includeCommandResults'], isNull);
      expect(plain.commandResults, isNull);
      expect(plain.status.error!.message, 'Transaction failed');
      expect(plain.status.error!.kind, 'Unknown');
      final asked = await client.simulateTransaction(
        tx,
        include: const TransactionIncludeOptions(commandResults: true),
      );
      expect(asked.commandResults!.single.returnValues.single.bcs, isNull);
    },
  );

  test(
    'simulate requests gas selection only for an empty gas payment',
    () async {
      final adapter = _MockAdapter(
        (_) => {
          'data': {
            'simulateTransaction': {
              'effects': {
                'transaction': {
                  'digest': 'D',
                  'signatures': [],
                  'effects': {'status': 'SUCCESS', 'timestamp': null},
                },
              },
            },
          },
        },
      );
      final client = SuiGraphQLClient(
        endpoint: 'https://example.test/graphql',
        dio: _dioWith(adapter),
      );

      final tx = Transaction();
      tx.setSender(
        '0x000000000000000000000000000000000000000000000000000000000000aaaa',
      );

      await client.simulateTransaction(tx);
      var variables = adapter.lastBody!['variables'] as Map;
      expect(variables['doGasSelection'], isFalse);

      // An empty payment means gas comes from the sender's address balance.
      tx.setGasPayment([]);
      await client.simulateTransaction(tx);
      variables = adapter.lastBody!['variables'] as Map;
      expect(variables['doGasSelection'], isTrue);

      await client.simulateTransaction(tx, doGasSelection: false);
      variables = adapter.lastBody!['variables'] as Map;
      expect(variables['doGasSelection'], isFalse);
    },
  );

  test('getObjects batches ids and keeps them in order', () async {
    final batchSizes = <int>[];
    final adapter = _MockAdapter((body) {
      final keys = (body['variables'] as Map)['keys'] as List;
      batchSizes.add(keys.length);
      return {
        'data': {'multiGetObjects': List<dynamic>.filled(keys.length, null)},
      };
    });
    final client = SuiGraphQLClient(
      endpoint: 'https://example.test/graphql',
      dio: _dioWith(adapter),
    );

    final ids = [
      for (var i = 0; i < 90; i++) '0x${i.toString().padLeft(4, '0')}',
    ];
    final results = await client.getObjects(ids);

    expect(batchSizes, [40, 40, 10]);
    expect(results.map((r) => (r as ObjectError).objectId).toList(), ids);
  });

  test('a transaction carries its checkpoint and timestamp', () async {
    final adapter = _MockAdapter(
      (_) => {
        'data': {
          'transaction': {
            'digest': '0xabc',
            'signatures': [],
            'effects': {
              'status': 'SUCCESS',
              'timestamp': '2026-08-28T03:09:19.500Z',
              'checkpoint': {'sequenceNumber': 12345},
            },
          },
        },
      },
    );
    final client = SuiGraphQLClient(
      endpoint: 'https://example.test/graphql',
      dio: _dioWith(adapter),
    );

    final tx = await client.getTransaction('0xabc');

    expect(tx.checkpoint, '12345');
    expect(
      tx.timestampMs,
      DateTime.parse(
        '2026-08-28T03:09:19.500Z',
      ).millisecondsSinceEpoch.toString(),
    );
  });

  test('requests carry the client protocol version unless set', () async {
    final adapter = _MockAdapter(
      (_) => {
        'data': {'chainIdentifier': 'chain-id'},
      },
    );

    await SuiGraphQLClient(
      endpoint: 'https://example.test/graphql',
      dio: _dioWith(adapter),
    ).getChainIdentifier();
    expect(
      adapter.lastHeaders![CLIENT_PROTOCOL_VERSION_HEADER],
      '$MAX_PROTOCOL_VERSION',
    );

    await SuiGraphQLClient(
      endpoint: 'https://example.test/graphql',
      dio: _dioWith(adapter),
      headers: const {CLIENT_PROTOCOL_VERSION_HEADER: '1'},
    ).getChainIdentifier();
    expect(adapter.lastHeaders![CLIENT_PROTOCOL_VERSION_HEADER], '1');

    final dio = _dioWith(adapter)
      ..options.headers['X-Sui-Client-Protocol-Version'] = '2';
    await SuiGraphQLClient(
      endpoint: 'https://example.test/graphql',
      dio: dio,
    ).getChainIdentifier();
    expect(adapter.lastHeaders![CLIENT_PROTOCOL_VERSION_HEADER], '2');
  });

  test('simulate reports whether the node mocked the gas coin', () async {
    for (final (gasObject, mocked) in [
      (MOCKED_GAS_OBJECT_ID, true),
      (normalizeSuiAddress('0x5'), false),
    ]) {
      final adapter = _MockAdapter(
        (_) => {
          'data': {
            'simulateTransaction': {
              'effects': {
                'transaction': {
                  'digest': 'Sim1',
                  'signatures': [],
                  'effects': {
                    'status': 'SUCCESS',
                    'gasEffects': {
                      'gasObject': {'address': gasObject},
                    },
                  },
                },
              },
              'outputs': null,
            },
          },
        },
      );
      final client = SuiGraphQLClient(
        endpoint: 'https://example.test/graphql',
        dio: _dioWith(adapter),
      );

      final result = await client.core.simulateTransaction(
        Transaction()..setSender(normalizeSuiAddress('0xa')),
      );

      expect(adapter.lastBody!['query'], contains('gasObject'));
      expect(result.gasPaymentMocked, mocked);
    }
  });

  test('simulate parses a Move abort into a MoveAbort error', () async {
    final adapter = _MockAdapter(
      (_) => {
        'data': {
          'simulateTransaction': {
            'effects': {
              'transaction': {
                'digest': 'Sim2',
                'signatures': [],
                'effects': {
                  'status': 'FAILURE',
                  'executionError': {
                    'message': 'Error in 1st command, abort code: 7',
                    'abortCode': '7',
                    'instructionOffset': 3,
                    'module': {
                      'name': 'pool',
                      'package': {'address': _pkg},
                    },
                    'function': {'name': 'deposit'},
                  },
                },
              },
            },
            'outputs': null,
          },
        },
      },
    );
    final client = SuiGraphQLClient(
      endpoint: 'https://example.test/graphql',
      dio: _dioWith(adapter),
    );

    final result = await client.core.simulateTransaction(
      Transaction()..setSender(normalizeSuiAddress('0xa')),
    );

    final error = result.status.error!;
    expect(result.digest, 'Sim2');
    expect(result.status.success, isFalse);
    expect(error.kind, 'MoveAbort');
    expect(error.command, 0);
    expect(
      error.message,
      "MoveAbort in 1st command, abort code: 7, in '$_pkg::pool::deposit' "
      '(instruction 3)',
    );
    final abort = (error.detail as AbortDetail).abort;
    expect(abort.abortCode, '7');
    expect(abort.location!.functionName, 'deposit');
  });

  group('building over GraphQL', () {
    Transaction unfinished() => Transaction()
      ..setSender(normalizeSuiAddress('0xa'))
      ..setGasPrice(BigInt.from(1000));

    test('resolves through the dedicated query', () async {
      final finished = unfinished()
        ..setGasBudget(BigInt.from(5000000))
        ..setGasPayment([
          SuiObjectRef(
            '11111111111111111111111111111111',
            normalizeSuiAddress('0x5'),
            1,
          ),
        ]);
      final finishedBcs = base64Encode(await finished.build());
      final adapter = _MockAdapter(
        (_) => {
          'data': {
            'simulateTransaction': {
              'effects': {
                'transaction': {
                  'transactionBcs': finishedBcs,
                  'effects': {
                    'status': 'SUCCESS',
                    'epoch': {'epochId': 42},
                  },
                },
              },
            },
          },
        },
      );
      final client = SuiGraphQLClient(
        endpoint: 'https://example.test/graphql',
        dio: _dioWith(adapter),
      );

      final tx = unfinished();
      await tx.build(BuildOptions(client: client.core));

      expect(adapter.lastBody!['operationName'], 'ResolveTransaction');
      expect(adapter.lastBody!['query'], isNot(contains('events')));
      expect(adapter.lastBody!['variables']['doGasSelection'], isTrue);
      expect(tx.getData().gasData.budget, BigInt.from(5000000));
      expect(
        tx.getData().gasData.payment!.single.objectId,
        normalizeSuiAddress('0x5'),
      );
    });

    test('a failed resolution throws the parsed abort', () async {
      final adapter = _MockAdapter(
        (_) => {
          'data': {
            'simulateTransaction': {
              'effects': {
                'transaction': {
                  'transactionBcs': null,
                  'effects': {
                    'status': 'FAILURE',
                    'epoch': {'epochId': 42},
                    'executionError': {
                      'message': 'Error in 1st command, abort code: 7',
                      'abortCode': '7',
                    },
                  },
                },
              },
            },
          },
        },
      );
      final client = SuiGraphQLClient(
        endpoint: 'https://example.test/graphql',
        dio: _dioWith(adapter),
      );

      await expectLater(
        unfinished().build(BuildOptions(client: client.core)),
        throwsA(
          isA<SimulationError>().having(
            (e) => e.executionError?.kind,
            'kind',
            'MoveAbort',
          ),
        ),
      );
    });
  });

  group('3.0 parity', () {
    SuiGraphQLClient clientFor(Map<String, dynamic> Function(Map body) reply) =>
        SuiGraphQLClient(
          endpoint: 'https://example.test/graphql',
          dio: _dioWith(_MockAdapter((body) => reply(body))),
        );

    test('a clever abort reports its error code and line', () async {
      Map<String, dynamic> tx(String abortCode, int? line) => {
        'data': {
          'transaction': {
            'digest': 'D',
            'signatures': [],
            'effects': {
              'status': 'FAILURE',
              'timestamp': null,
              'executionError': {
                'message': 'MoveAbort',
                'abortCode': abortCode,
                'sourceLineNumber': line,
                'identifier': line == null ? null : 'EBad',
                'module': {
                  'name': 'm',
                  'package': {'address': '0x2'},
                },
              },
            },
          },
        },
      };

      var reply = tx('3', 12);
      final client = clientFor((_) => reply);
      var abort =
          ((await client.getTransaction('D')).status.error!.detail
                  as AbortDetail)
              .abort;
      expect(abort.cleverError!.errorCode, 3);
      expect(abort.cleverError!.lineNumber, 12);
      expect(abort.cleverError!.constantName, 'EBad');

      reply = tx('9223372036854775808', 12);
      abort =
          ((await client.getTransaction('D')).status.error!.detail
                  as AbortDetail)
              .abort;
      expect(abort.cleverError!.errorCode, isNull);
      expect(abort.cleverError!.lineNumber, 12);

      reply = tx('3', null);
      abort =
          ((await client.getTransaction('D')).status.error!.detail
                  as AbortDetail)
              .abort;
      expect(abort.cleverError, isNull);
    });

    test('a transaction has a sender; system ones report 0x0', () async {
      Map<String, dynamic>? sender = {'address': '0x7'};
      final client = clientFor(
        (_) => {
          'data': {
            'transaction': {
              'digest': 'D',
              'sender': sender,
              'signatures': [],
              'effects': {'status': 'SUCCESS', 'timestamp': null},
            },
          },
        },
      );
      expect(
        (await client.getTransaction('D')).sender,
        normalizeSuiAddress('0x7'),
      );
      sender = null;
      expect(
        (await client.getTransaction('D')).sender,
        normalizeSuiAddress('0x0'),
      );
    });

    test('listCheckpoints reads checkpoint summaries', () async {
      Map? variables;
      final client = clientFor((body) {
        variables = body['variables'] as Map;
        return {
          'data': {
            'checkpoints': {
              'pageInfo': {
                'hasNextPage': true,
                'hasPreviousPage': false,
                'startCursor': 's',
                'endCursor': 'e',
              },
              'edges': [
                {
                  'cursor': 'c10',
                  'node': {
                    'sequenceNumber': 10,
                    'digest': 'dig',
                    'timestamp': '1970-01-01T00:00:01.500Z',
                    'epoch': {'epochId': 2},
                  },
                },
              ],
            },
          },
        };
      });

      final page = await client.listCheckpoints(
        limit: 1,
        startCheckpoint: 10,
        endCheckpoint: 20,
      );
      expect(variables, {
        'filter': {'afterCheckpoint': 9, 'beforeCheckpoint': 20},
        'first': 1,
      });
      final cp = page.data.single;
      expect(cp.sequenceNumber, '10');
      expect(cp.timestampMs, '1500');
      expect(cp.epoch, '2');
      expect(page.hasNextPage, isTrue);
      expect(page.nextCursor, 'e');
      expect(page.startCursor, 'c10');
    });

    test('verifySignature maps bad user input to invalid', () async {
      Map? variables;
      var errors = <Map<String, dynamic>>[];
      final client = clientFor((body) {
        variables = body['variables'] as Map;
        return {
          'data': {
            'verifySignature': errors.isEmpty ? {'success': true} : null,
          },
          'errors': errors,
        };
      });

      final ok = await client.verifySignature(
        'AQI=',
        address: '0x5',
        transaction: Uint8List.fromList([9]),
      );
      expect(ok.isValid, isTrue);
      expect(variables, {
        'message': 'CQ==',
        'signature': 'AQI=',
        'intentScope': 'TRANSACTION_DATA',
        'author': normalizeSuiAddress('0x5'),
        'checkAddressAliases': true,
      });

      errors = [
        {
          'message': 'not an alias',
          'path': ['verifySignature'],
          'extensions': {'code': 'BAD_USER_INPUT'},
        },
      ];
      final bad = await client.verifySignature(
        'AQI=',
        address: '0x5',
        personalMessage: 'hi',
      );
      expect(bad.isValid, isFalse);
      expect(bad.reason, 'not an alias');
    });

    test('offline verification refuses zkLogin signatures', () async {
      final inner = Ed25519Keypair().signPersonalMessage(Uint8List(1));
      final zk = getZkLoginSignature(
        ZkLoginSignature(
          inputs: ZkLoginSignatureInputs(
            proofPoints: ProofPoints(
              a: ['1', '2', '1'],
              b: [
                ['1', '2'],
                ['3', '4'],
                ['1', '0'],
              ],
              c: ['1', '2', '1'],
            ),
            issBase64Details: Claim(
              value: 'yJpc3MiOiJodHRwczovL2FjY291bnRzLmdvb2dsZS5jb20iLC',
              indexMod4: 1,
            ),
            headerBase64: 'eyJhbGciOiJSUzI1NiJ9',
            addressSeed: '1',
          ),
          maxEpoch: 1,
          userSignature: base64Decode(inner.signature),
        ),
      );
      await expectLater(
        isValidPersonalMessageSignature('hi', zk, offline: true),
        throwsStateError,
      );
    });
  });
}
