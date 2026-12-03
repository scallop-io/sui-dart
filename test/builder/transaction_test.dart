import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:bcs_dart/utils.dart';
import 'package:test/test.dart';
import 'package:sui_dart/grpc/generated/sui/rpc/v2/transaction.pbenum.dart';
import 'package:sui_dart/grpc/types.dart'
    show
        ExecutionError,
        ExecutionStatus,
        SystemState,
        TransactionIncludeOptions,
        TransactionResponse;
import 'package:sui_dart/sui.dart' hide ExecutionStatus;

void main() {
  test(
    'a per-build restrictedMoveCalls reaches the resolver simulation',
    () async {
      final tx = Transaction()
        ..setSender('0x1')
        ..moveCall('0x2::address_alias::add', arguments: [Uint8List(1)]);
      await tx.build(
        BuildOptions(client: _StubCoreClient(), restrictedMoveCalls: []),
      );
    },
  );
  test('can construct and serialize an empty transaction', () {
    final tx = Transaction();
    expect(() => tx.serialize(), returnsNormally);
  });

  test('can construct a receiving transaction argument', () {
    final tx = Transaction();
    tx.object(Inputs.receivingRef(ref()));
    expect(() => tx.serialize(), returnsNormally);
  });

  test('receiving transaction argument different from object argument', () {
    final oref = ref();
    final rtx = Transaction();
    rtx.object(Inputs.receivingRef(oref));
    final otx = Transaction();
    otx.object(Inputs.objectRef(oref));
    expect(() => rtx.serialize(), returnsNormally);
    expect(() => otx.serialize(), returnsNormally);
    expect(otx.serialize(), isNot(equals(rtx.serialize())));
  });

  test(
    'can be serialized and deserialized to the same values with onlyTransactionKind',
    () async {
      final tx = Transaction();
      tx.add(Commands.splitCoins(tx.gas, [tx.pure.u64(BigInt.from(100))]));
      final bytes = await tx.build(BuildOptions(onlyTransactionKind: true));
      final tx2 = Transaction.fromKind(bytes);
      final bytes2 = await tx2.build(BuildOptions(onlyTransactionKind: true));
      expect(bytes, bytes2);
    },
  );

  test('can be serialized and deserialized to the same values', () {
    final tx = Transaction();
    tx.add(Commands.splitCoins(tx.gas, [tx.pure.u64(BigInt.from(100))]));
    final serialized = tx.serialize();
    final tx2 = Transaction.from(serialized);
    expect(serialized, equals(tx2.serialize()));
  });

  test('can be cloned through toJson', () {
    final tx = Transaction();
    final coin = tx.add(
      Commands.splitCoins(tx.gas, [tx.pure.u64(BigInt.from(100))]),
    );
    tx.add(Commands.transferObjects([coin], tx.object('0x2')));

    final json = tx.toJson();
    expect(Transaction.from(json).toJson(), equals(json));
  });

  test('does not resolve an object argument onto an existing pure input', () {
    final tx = Transaction();
    tx.pure.u64(BigInt.from(100));
    final arg = tx.object({'nonsense': true});

    // Both a pure input and an unrecognised value have no id, so matching on the
    // null would hand back the pure argument where an object is wanted.
    expect(arg['Input'], 1, reason: 'a new input, not the pure at index 0');
  });

  test('allows transfer with the result of split Commands', () {
    final tx = Transaction();
    final coin = tx.add(
      Commands.splitCoins(tx.gas, [tx.pure.u64(BigInt.from(100))]),
    );
    tx.add(Commands.transferObjects([coin], tx.object('0x2')));
  });

  test(
    'supports nested results through either array index or destructuring',
    () {
      final tx = Transaction();
      final registerResult = tx.add(
        Commands.moveCall({"target": '0x2::game::register'}),
      );

      final nft = registerResult[0];
      final account = registerResult[1];

      expect(nft, equals(registerResult[0]));
      expect(account, equals(registerResult[1]));
    },
  );

  group('offline build', () {
    test(
      'builds an empty transaction offline when provided sufficient data',
      () async {
        final tx = setup();
        await tx.build();
      },
    );

    test('supports epoch expiration', () async {
      final tx = setup();
      tx.setExpiration(1);
      await tx.build();
    });

    test('builds a split transaction', () async {
      final tx = setup();
      tx.add(Commands.splitCoins(tx.gas, [tx.pure.u64(BigInt.from(100))]));
      await tx.build();
    });

    test('breaks reference equality', () {
      final tx = setup();
      final tx2 = Transaction(tx);

      tx.setGasBudget(BigInt.from(999));

      expect(tx2.blockData, isNot(equals(tx.blockData)));

      expect(tx.blockData, isNot(same(tx.blockData)));
      expect(tx.blockData.gasConfig, isNot(same(tx.blockData.gasConfig)));
      // expect(tx.blockData.transactions, isNot(same(tx.blockData.transactions)));
      expect(tx.blockData.inputs, isNot(same(tx.blockData.inputs)));
    });

    test('can determine the type of inputs for built-in Commands', () async {
      final tx = setup();
      tx.splitCoins(tx.gas, [tx.pure.u64(BigInt.from(100))]);
      await tx.build();
    });

    test('supports pre-serialized inputs as Uint8List', () async {
      final tx = setup();
      final inputBytes = SuiBcs.U64.serialize(BigInt.from(100)).toBytes();
      // Use bytes directly in pure value:
      tx.add(Commands.splitCoins(tx.gas, [tx.pure(inputBytes)]));
      await tx.build();
    });

    test('builds a more complex interaction', () async {
      final tx = setup();
      final coin = tx.splitCoins(tx.gas, [tx.pure.u64(BigInt.from(100))]);
      tx.add(
        Commands.mergeCoins(tx.gas, [coin, tx.object(Inputs.objectRef(ref()))]),
      );
      tx.add(
        Commands.moveCall({
          "target": '0x2::devnet_nft::mint',
          "typeArguments": [],
          "arguments": [
            tx.pure.string('foo'),
            tx.pure.string('bar'),
            tx.pure.string('baz'),
          ],
        }),
      );
      await tx.build();
    });

    test('uses a receiving argument', () async {
      final tx = setup();
      tx.object(Inputs.objectRef(ref()));
      final coin = tx.splitCoins(tx.gas, [tx.pure.u64(BigInt.from(100))]);
      tx.add(
        Commands.mergeCoins(tx.gas, [coin, tx.object(Inputs.objectRef(ref()))]),
      );
      tx.add(
        Commands.moveCall({
          "target": '0x2::devnet_nft::mint',
          "typeArguments": [],
          "arguments": [
            tx.object(Inputs.objectRef(ref())),
            tx.object(Inputs.receivingRef(ref())),
          ],
        }),
      );

      final bytes = await tx.build();
      final tx2 = Transaction.fromBytes(bytes);
      final bytes2 = await tx2.build();

      expect(bytes, equals(bytes2));
    });

    test(
      'builds a more complex interaction and verifies consistency',
      () async {
        final tx = setup();
        final coin = tx.splitCoins(tx.gas, [tx.pure.u64(BigInt.from(100))]);
        tx.add(
          Commands.mergeCoins(tx.gas, [
            coin,
            tx.object(Inputs.objectRef(ref())),
          ]),
        );
        tx.add(
          Commands.moveCall({
            "target": '0x2::devnet_nft::mint',
            "typeArguments": [],
            "arguments": [
              tx.pure.string('foo'),
              tx.pure.string('bar'),
              tx.pure.string('baz'),
            ],
          }),
        );

        final bytes = await tx.build();
        final tx2 = Transaction.fromBytes(bytes);
        final bytes2 = await tx2.build();

        expect(bytes, equals(bytes2));
      },
    );
  });

  group('address-balance gas', () {
    test('gets a ValidDuring expiration', () async {
      final tx = Transaction();
      tx.setSender(normalizeSuiAddress('0xaaaa'));
      tx.setGasPrice(BigInt.from(1000));
      tx.setGasBudget(BigInt.from(2000000));
      // An empty payment pays gas from the sender's address balance.
      tx.setGasPayment([]);

      // The build also proves ValidDuring survives BCS encoding.
      final bytes = await tx.build(BuildOptions(client: _StubCoreClient()));
      expect(bytes, isNotEmpty);

      final validDuring = tx.getData().expiration!.validDuring!;
      expect(validDuring['minEpoch'], '42');
      expect(validDuring['maxEpoch'], '43');
      expect(validDuring['chain'], _StubCoreClient.chainId);
      expect(validDuring['nonce'], isA<int>());
    });

    test('leaves an expiration the caller already set', () async {
      final tx = Transaction();
      tx.setSender(normalizeSuiAddress('0xaaaa'));
      tx.setGasPrice(BigInt.from(1000));
      tx.setGasBudget(BigInt.from(2000000));
      tx.setGasPayment([]);
      tx.setExpiration(7);

      await tx.build(BuildOptions(client: _StubCoreClient()));

      expect(tx.getData().expiration!.epoch, BigInt.from(7));
      expect(tx.getData().expiration!.validDuring, isNull);
    });

    test('a funded gas payment keeps no expiration', () async {
      final tx = setup();

      await tx.build(BuildOptions(client: _StubCoreClient()));

      expect(tx.getData().expiration?.validDuring, isNull);
      expect(tx.getData().expiration?.epoch, isNull);
    });

    test('the node fills a missing budget and payment', () async {
      final tx = Transaction();
      tx.setSender(normalizeSuiAddress('0xaaaa'));
      tx.setGasPrice(BigInt.from(1000));

      final client = _StubCoreClient();
      await tx.build(BuildOptions(client: client));

      expect(client.simulateGasSelection, isTrue);
      expect(client.simulateChecks, isTrue);
      expect(tx.getData().gasData.budget, BigInt.from(5000000));
      expect(
        tx.getData().gasData.payment!.single.objectId,
        client.selectedPayment.single.objectId,
      );
      // real gas coins bound the transaction, so no window is added
      expect(tx.getData().expiration?.validDuring, isNull);
    });

    test('a kind-only build resolves objects without a sender', () async {
      final tx = Transaction();
      tx.transferObjects([tx.object(normalizeSuiAddress('0xb'))], '0xc');

      final client = _StubCoreClient();
      await tx.build(BuildOptions(client: client, onlyTransactionKind: true));

      expect(client.simulateGasSelection, isFalse);
      expect(client.simulateChecks, isFalse);
      expect(tx.getData().sender, isNull);
      expect(
        tx.getData().inputs!.first['Object']['ImmOrOwnedObject']['objectId'],
        normalizeSuiAddress('0xb'),
      );
    });

    test(
      'object arguments go to the node without a signature lookup',
      () async {
        final tx = Transaction();
        tx.moveCall(
          '0x2::foo::bar',
          arguments: [tx.object(normalizeSuiAddress('0xb'))],
        );

        // the stub has no getMoveFunction, so a lookup would throw
        await tx.build(
          BuildOptions(client: _StubCoreClient(), onlyTransactionKind: true),
        );

        expect(
          tx.getData().inputs!.first['Object']['ImmOrOwnedObject']['objectId'],
          normalizeSuiAddress('0xb'),
        );
      },
    );

    test('a resolved object that does not match throws', () async {
      final tx = Transaction();
      tx.transferObjects([tx.object(normalizeSuiAddress('0xb'))], '0xc');

      await expectLater(
        tx.build(
          BuildOptions(
            client: _StubCoreClient(resolveTo: normalizeSuiAddress('0xd')),
            onlyTransactionKind: true,
          ),
        ),
        throwsStateError,
      );
    });

    test('a failed resolution throws a SimulationError', () async {
      final tx = Transaction();
      tx.setSender(normalizeSuiAddress('0xaaaa'));

      await expectLater(
        tx.build(BuildOptions(client: _StubCoreClient(fail: true))),
        throwsA(
          isA<SimulationError>()
              .having((e) => e.message, 'message', contains('MoveAbort 7'))
              .having((e) => e.executionError?.kind, 'kind', 'MoveAbort'),
        ),
      );
    });

    test(
      'an explicit None expiry with an empty payment builds offline',
      () async {
        final tx = Transaction();
        tx.setSender(normalizeSuiAddress('0xaaaa'));
        tx.setGasPrice(BigInt.from(1000));
        tx.setGasBudget(BigInt.from(2000000));
        tx.setGasPayment([]);
        tx.setTransactionExpiration(TransactionExpiration());

        // None counts as set, so nothing asks the node for a window
        await tx.build();
        expect(tx.getData().expiration!.toJson(), {
          r'$kind': 'None',
          'None': true,
        });
      },
    );

    test('keeps a Validity the caller set', () async {
      final tx = Transaction();
      tx.setSender(normalizeSuiAddress('0xaaaa'));
      tx.setGasPrice(BigInt.from(1000));
      tx.setGasBudget(BigInt.from(2000000));
      tx.setGasPayment([]);
      tx.setTransactionExpiration(_validity());

      await tx.build(BuildOptions(client: _StubCoreClient()));

      expect(tx.getData().expiration!.validity, isNotNull);
      expect(tx.getData().expiration!.validDuring, isNull);
    });
  });

  group('windowed expiration', () {
    test('survives both JSON formats', () {
      for (final expiration in [
        _validity(),
        TransactionExpiration(validDuring: _window()),
      ]) {
        final tx = setup()..setTransactionExpiration(expiration);
        final expected = expiration.toJson();

        expect(
          Transaction.from(tx.serialize()).getData().expiration!.toJson(),
          expected,
        );
        expect(
          Transaction.from(tx.toJson()).getData().expiration!.toJson(),
          expected,
        );
      }
    });

    test('an unknown kind throws instead of reading as None', () {
      final v1 = jsonDecode(setup().serialize()) as Map<String, dynamic>;
      v1['expiration'] = {'Future': true};

      expect(() => Transaction.from(jsonEncode(v1)), throwsArgumentError);
    });

    test('serializes after a round trip through bytes', () async {
      final tx = setup()..setTransactionExpiration(_validity());
      final restored = Transaction.fromBytes(await tx.build());

      // BCS reads u64s back as BigInt, which plain jsonEncode rejects.
      final expiration = Transaction.from(
        restored.serialize(),
      ).getData().expiration!;
      expect(expiration.validity!['allowedProposers']['proposers'], [0, 2, 5]);
    });

    test('goes to gRPC with its timestamps and proposers', () {
      final tx = setup()..setTransactionExpiration(_validity());
      final expiration = tx.toGrpcTransaction().expiration;

      expect(
        expiration.kind,
        TransactionExpiration_TransactionExpirationKind.VALIDITY,
      );
      expect(expiration.minEpoch.toInt(), 1);
      expect(expiration.epoch.toInt(), 2);
      expect(expiration.minTimestamp.seconds.toInt(), 1700000000);
      expect(expiration.minTimestamp.nanos, 123000000);
      expect(expiration.hasMaxTimestamp(), isFalse);
      expect(expiration.allowedProposers.proposers, [0, 2, 5]);
    });

    test('gRPC rejects unsorted proposers', () {
      final tx = setup()
        ..setTransactionExpiration(_validity(proposers: [5, 2]));

      expect(() => tx.toGrpcTransaction(), throwsArgumentError);
    });

    test('a ValidDuring with no epochs goes to gRPC', () {
      final tx = setup()
        ..setTransactionExpiration(
          TransactionExpiration(
            validDuring: {..._window(), 'minEpoch': null, 'maxEpoch': null},
          ),
        );
      final expiration = tx.toGrpcTransaction().expiration;

      expect(
        expiration.kind,
        TransactionExpiration_TransactionExpirationKind.VALID_DURING,
      );
      expect(expiration.hasMinEpoch(), isFalse);
      expect(expiration.hasEpoch(), isFalse);
    });
  });

  group('error text', () {
    Map<String, dynamic> json() =>
        jsonDecode(setup().toJson()) as Map<String, dynamic>;
    Matcher says(String text) =>
        throwsA(predicate((e) => '$e'.endsWith(text), text));

    test('a custom intent needs its resolver when restored', () async {
      final data = json()
        ..['commands'] = [
          {
            r'$Intent': {'name': 'Foo', 'inputs': {}, 'data': {}},
          },
        ];
      expect(
        () => Transaction.from(jsonEncode(data)),
        says('or call `prepareForSerialization` before copying.'),
      );
      final tx = Transaction.from(
        jsonEncode(data),
        intentResolvers: {
          'Foo': (data, options, next) async {
            data.replaceCommand(0, []);
            await next();
          },
        },
      );
      await tx.build();
    });

    test('a bad gas budget', () {
      final data = json()..['gasData']['budget'] = 'abc';
      expect(() => Transaction.from(jsonEncode(data)), says('Invalid u64'));
    });

    test('an unknown withdrawal source', () {
      final data = json()
        ..['inputs'] = [
          {
            'FundsWithdrawal': {
              'reservation': {'MaxAmountU64': '1'},
              'typeArg': {'Balance': '0x2::sui::SUI'},
              'withdrawFrom': {'Other': true},
            },
          },
        ];
      expect(
        () => Transaction.from(jsonEncode(data)),
        says(
          'Unsupported enum variant "Other". Expected one of: '
          '"Sender", "Sponsor", "SenderAllowance".',
        ),
      );
    });

    test('a build that needs a client', () {
      final tx = Transaction()..setSender('0x2');
      expect(
        tx.build,
        says(
          'No sui client passed to Transaction#build, but transaction data '
          'was not sufficient to build offline.',
        ),
      );
    });
  });
}

Map<String, dynamic> _window() => {
  'minEpoch': '1',
  'maxEpoch': '2',
  'minTimestamp': '1700000000123',
  'maxTimestamp': null,
  'chain': _StubCoreClient.chainId,
  'nonce': 7,
};

TransactionExpiration _validity({List<int> proposers = const [0, 2, 5]}) =>
    TransactionExpiration(
      validity: {
        ..._window(),
        'allowedProposers': {'epoch': '2', 'proposers': proposers},
      },
    );

class _StubCoreClient implements SuiCoreClient {
  @override
  List<String> get restrictedMoveCalls => DEFAULT_RESTRICTED_MOVE_CALLS;

  @override
  TransactionPlugin resolveTransactionPlugin() => simulationResolvePlugin(this);

  static const chainId = '4btiuiMPvEENsttpZC7CZ53DruC3MAgfznDbASZ7DR6S';

  _StubCoreClient({this.fail = false, this.resolveTo});

  final bool fail;

  /// Object id an unresolved input resolves to; defaults to its own.
  final String? resolveTo;
  final selectedPayment = [ref()];
  bool? simulateGasSelection;
  bool? simulateChecks;

  @override
  Future<TransactionResponse> simulateTransaction(
    Transaction transactionBlock, {
    TransactionIncludeOptions? include,
    bool? doGasSelection,
    bool? checksEnabled,
  }) async {
    simulateGasSelection = doGasSelection;
    simulateChecks = checksEnabled;
    final resolved = TransactionBlockDataBuilder.restore(
      jsonDecode(transactionBlock.toJson()) as Map<String, dynamic>,
    );
    for (var i = 0; i < resolved.inputs.length; i++) {
      final unresolved = resolved.inputs[i]['UnresolvedObject'];
      if (unresolved == null) continue;
      resolved.inputs[i] = {
        'Object': {
          'ImmOrOwnedObject': {
            'objectId': resolveTo ?? unresolved['objectId'],
            'version': '1',
            'digest': ref().digest,
          },
        },
      };
    }
    resolved.gasData
      ..price ??= BigInt.from(1000)
      ..budget ??= BigInt.from(5000000)
      ..payment ??= doGasSelection == true ? selectedPayment : [];
    return TransactionResponse(
      digest: '',
      epoch: '42',
      status: fail
          ? const ExecutionStatus(
              success: false,
              error: ExecutionError(message: 'MoveAbort 7', kind: 'MoveAbort'),
            )
          : const ExecutionStatus(success: true),
      bcs: resolved.build(),
    );
  }

  @override
  Future<String> getChainIdentifier() async => chainId;

  @override
  Future<SystemState> getCurrentSystemState() async =>
      const SystemState(epoch: '42', referenceGasPrice: '1000');

  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError(
    '${invocation.memberName} is not needed by this fixture',
  );
}

SuiObjectRef ref() {
  final random = Random();
  return SuiObjectRef(
    toB58(
      Uint8List.fromList([
        0,
        1,
        2,
        3,
        4,
        5,
        6,
        7,
        8,
        9,
        0,
        1,
        2,
        3,
        4,
        5,
        6,
        7,
        8,
        9,
        0,
        1,
        2,
        3,
        4,
        5,
        6,
        7,
        8,
        9,
        1,
        2,
      ]),
    ),
    normalizeSuiAddress(random.nextInt(100000).toString().padRight(64, '0')),
    random.nextInt(100000),
  );
}

Transaction setup() {
  final tx = Transaction();
  tx.setSender('0x2');
  tx.setGasPrice(BigInt.from(5));
  tx.setGasBudget(BigInt.from(100));
  tx.setGasPayment([ref()]);
  return tx;
}
