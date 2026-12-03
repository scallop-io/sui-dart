import 'dart:async';
import 'dart:typed_data';

import 'package:bcs_dart/bcs.dart';
import 'package:sui_dart/grpc/types.dart';
import 'package:sui_dart/sui.dart'
    hide AddressOwner, ObjectData, TransactionEffects;
import 'package:test/test.dart';

final _keypair = Ed25519Keypair.fromSecretKey(Uint8List(32)..[0] = 1);
final _sender = _keypair.toSuiAddress();
final _object = normalizeSuiAddress('0xab');
final _mainCoin = normalizeSuiAddress('0xc0');
final _other = normalizeSuiAddress('0xef');

/// An in-memory ledger: owned objects with versions; executing a transaction
/// bumps every input and the gas coin, and splits new coins off the gas coin.
class _Ledger implements SuiCoreClient {
  _Ledger() {
    for (final id in [_object, _mainCoin, _other]) {
      objects[id] = (version: 1, digest: _digest());
    }
  }

  final objects = <String, ({int version, String digest})>{};
  final resolved = <String>[];
  final executed = <String>[];
  final gasInFlight = <String>{};
  final sharedGas = <String>[];
  final fetched = <String>[];
  int refills = 0;
  int resolves = 0;
  int failSplits = 0;
  int _created = 0;
  int _digests = 0;
  String? failOn;
  bool failResolve = false;
  Object? systemStateError;

  String _digest() =>
      toB58(Uint8List(32)..buffer.asByteData().setInt32(0, ++_digests));

  @override
  List<String> get restrictedMoveCalls => DEFAULT_RESTRICTED_MOVE_CALLS;

  @override
  TransactionPlugin resolveTransactionPlugin() => (data, options, next) async {
    resolves++;
    if (failResolve) throw StateError('resolution failed');
    for (var i = 0; i < data.inputs.length; i++) {
      final unresolved = data.inputs[i]['UnresolvedObject'];
      if (unresolved == null) continue;
      final id = normalizeSuiAddress(unresolved['objectId']);
      resolved.add(id);
      final state = objects[id]!;
      data.inputs[i] = Inputs.objectRef(
        SuiObjectRef(state.digest, id, state.version),
      );
    }
    final gas = data.gasData;
    gas.price ??= BigInt.from(1000);
    gas.budget ??= BigInt.from(1000000);
    if (!options.onlyTransactionKind) {
      final main = objects[_mainCoin]!;
      gas.payment ??= [SuiObjectRef(main.digest, _mainCoin, main.version)];
    }
    await next();
  };

  @override
  Future<MoveFunction> getMoveFunction(
    String packageId,
    String moduleName,
    String functionName,
  ) async {
    if (functionName == 'nofn') throw StateError('no such function');
    const t = MoveTypeMutableReference(
      MoveTypeStruct(address: '0x2', module: 'm', name: 'T', typeArguments: []),
    );
    return const MoveFunction(
      name: 'f',
      visibility: 'Public',
      isEntry: false,
      typeParameters: [],
      parameters: [t, t],
      returnTypes: [],
    );
  }

  @override
  Future<List<ObjectResult>> getObjects(
    List<String> objectIds, {
    ObjectIncludeOptions? include,
  }) async {
    fetched.addAll(objectIds);
    return [
      for (final id in objectIds)
        if (objects[normalizeSuiAddress(id)] case final state?)
          ObjectSuccess(
            ObjectData(
              objectId: id,
              version: '${state.version}',
              digest: state.digest,
              owner: AddressOwner(_sender),
              type: '0x2::m::T',
            ),
          ),
    ];
  }

  @override
  Future<TransactionResponse> executeTransaction(
    Uint8List transactionBytes,
    List<String> signatures, {
    TransactionIncludeOptions? include,
  }) async {
    final data = parseTransactionBcs(transactionBytes);
    final gas = data.gasData.payment!.single.objectId;
    if (!gasInFlight.add(gas)) sharedGas.add(gas);
    try {
      await Future<void>.delayed(const Duration(milliseconds: 20));
      final calls = [
        for (final c in data.commands!)
          if (c['MoveCall'] != null) c['MoveCall']['function'] as String,
      ];
      executed.addAll(calls);
      if (calls.contains(failOn)) throw StateError('execution failed');

      final ids = <String>[
        gas,
        for (final input in data.inputs!)
          if (input['Object']?['ImmOrOwnedObject'] case final Map ref)
            ref['objectId'],
      ];
      for (final id in ids) {
        final version = data.gasData.payment!.single.objectId == id
            ? data.gasData.payment!.single.version
            : null;
        final ref = data.inputs!
            .map((i) => i['Object']?['ImmOrOwnedObject'])
            .firstWhere((r) => r?['objectId'] == id, orElse: () => null);
        final sent = version ?? int.parse('${ref['version']}');
        if (objects[id]!.version != sent) {
          throw StateError('$id is at ${objects[id]!.version}, not $sent');
        }
      }

      final lamport =
          ids
              .map((id) => objects[id]!.version)
              .reduce((a, b) => a > b ? a : b) +
          1;
      final split = data.commands!.where((c) => c['SplitCoins'] != null);
      if (split.isNotEmpty && failSplits > 0) {
        failSplits--;
        throw StateError('split failed');
      }
      final created = [
        for (final c in split)
          for (final _ in c['SplitCoins']['amounts'] as List)
            normalizeSuiAddress('0xd${(++_created).toRadixString(16)}'),
      ];
      if (created.isNotEmpty) refills++;
      final owner = {'AddressOwner': _sender};
      final changes = <ChangedObject>[];
      final bcsChanges = <Map<String, dynamic>>[];
      for (final id in [...ids, ...created]) {
        final before = objects[id];
        final digest = _digest();
        objects[id] = (version: lamport, digest: digest);
        changes.add(
          ChangedObject(
            objectId: id,
            outputState: 'ObjectWrite',
            outputVersion: '$lamport',
            outputDigest: digest,
            outputOwner: AddressOwner(_sender),
          ),
        );
        bcsChanges.add({
          'objectId': id,
          'inputState': before == null
              ? {'NotExist': true}
              : {
                  'Exist': {
                    'version': before.version,
                    'digest': before.digest,
                    'owner': owner,
                  },
                },
          'outputState': {
            'ObjectWrite': {'digest': digest, 'owner': owner},
          },
          'idOperation': before == null ? {'Created': true} : {'None': true},
        });
      }
      final digest = _digest();
      final effects = SuiEffects.TransactionEffects.serialize({
        'V2': {
          'status': {'Success': true},
          'executedEpoch': 1,
          'gasUsed': {
            'computationCost': 1,
            'storageCost': 1,
            'storageRebate': 1,
            'nonRefundableStorageFee': 0,
          },
          'transactionDigest': digest,
          'gasObjectIndex': 0,
          'eventsDigest': null,
          'dependencies': [],
          'lamportVersion': lamport,
          'changedObjects': bcsChanges,
          'unchangedConsensusObjects': [],
          'auxDataDigest': null,
        },
      }, options: BcsWriterOptions(maxSize: 1 << 20)).toBytes();
      return TransactionResponse(
        digest: digest,
        effects: TransactionEffects(
          bcs: effects,
          gasObject: GasObject(objectId: gas),
          gasUsed: const GasUsed(
            computationCost: '1',
            storageCost: '1',
            storageRebate: '1',
            nonRefundableStorageFee: '0',
          ),
          changedObjects: changes,
        ),
      );
    } finally {
      gasInFlight.remove(gas);
    }
  }

  @override
  Future<TransactionResponse> getTransaction(
    String digest, {
    TransactionIncludeOptions? include,
  }) async => TransactionResponse(digest: digest);

  @override
  Future<SystemState> getCurrentSystemState() async {
    if (systemStateError case final error?) throw error;
    return const SystemState(epoch: '1', referenceGasPrice: '1000');
  }

  @override
  Future<String> getChainIdentifier() async =>
      '4btiuiMPvEENsttpZC7CZ53DruC3MAgfznDbASZ7DR6S';

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnimplementedError('${invocation.memberName}');
}

Transaction _call(String function, {String? object}) {
  final tx = Transaction();
  tx.moveCall(
    '0x2::m::$function',
    arguments: [if (object != null) tx.object(object)],
  );
  return tx;
}

void main() {
  group('ParallelTransactionExecutor', () {
    test(
      'parallel transactions never share a gas coin; the pool refills',
      () async {
        final ledger = _Ledger();
        final executor = ParallelTransactionExecutor(
          client: ledger,
          signer: _keypair,
          coinBatchSize: 2,
        );
        await Future.wait([
          for (var i = 0; i < 5; i++) executor.executeTransaction(_call('f$i')),
        ]);
        expect(ledger.sharedGas, isEmpty);
        expect(ledger.executed.where((f) => f.startsWith('f')), hasLength(5));
        expect(ledger.refills, greaterThanOrEqualTo(2));
      },
    );

    test(
      'transactions on one owned object run in order, from the cache',
      () async {
        final ledger = _Ledger();
        final executor = ParallelTransactionExecutor(
          client: ledger,
          signer: _keypair,
        );
        await Future.wait([
          executor.executeTransaction(_call('first', object: _object)),
          executor.executeTransaction(_call('second', object: _object)),
        ]);
        expect(ledger.executed.where((f) => f != 'split'), ['first', 'second']);
        // the second used the version the first left, without asking the node
        expect(ledger.fetched.where((id) => id == _object), hasLength(1));
      },
    );

    test('a failed transaction drops its objects from the cache', () async {
      final ledger = _Ledger()..failOn = 'boom';
      final executor = ParallelTransactionExecutor(
        client: ledger,
        signer: _keypair,
      );
      await executor.executeTransaction(_call('a', object: _object));
      await expectLater(
        executor.executeTransaction(_call('boom', object: _object)),
        throwsStateError,
      );
      ledger.fetched.clear();
      await executor.executeTransaction(_call('b', object: _object));
      expect(ledger.fetched, contains(_object));
    });
  });

  group('ParallelTransactionExecutor edge cases', () {
    test('a short object id queues behind its full form', () async {
      final ledger = _Ledger();
      final executor = ParallelTransactionExecutor(
        client: ledger,
        signer: _keypair,
      );
      final restored = Transaction.from(
        _call('second', object: _object).toJson().replaceAll(_object, '0xab'),
      );
      await Future.wait([
        executor.executeTransaction(_call('first', object: _object)),
        executor.executeTransaction(restored),
      ]);
      expect(ledger.executed.where((f) => f != 'split'), ['first', 'second']);
    });

    test('only uncached inputs are fetched, without simulating', () async {
      final ledger = _Ledger();
      final executor = ParallelTransactionExecutor(
        client: ledger,
        signer: _keypair,
      );
      await executor.executeTransaction(_call('a', object: _object));
      final resolves = ledger.resolves;
      ledger.fetched.clear();
      final tx = Transaction();
      tx.moveCall(
        '0x2::m::b',
        arguments: [tx.object(_object), tx.object(_other)],
      );
      await executor.executeTransaction(tx);
      expect(ledger.fetched, [_other]);
      expect(ledger.resolves, resolves);
    });

    test('a failed refill keeps the source coins', () async {
      final ledger = _Ledger()..failSplits = 1;
      final executor = ParallelTransactionExecutor(
        client: ledger,
        signer: _keypair,
        sourceCoins: [_mainCoin],
      );
      await expectLater(
        executor.executeTransaction(_call('a')),
        throwsA(isA<StateError>()),
      );
      await executor.executeTransaction(_call('b'));
      expect(ledger.executed, contains('b'));
    });

    test('a failed first refill lets the node pick gas again', () async {
      final ledger = _Ledger()..failSplits = 1;
      final executor = ParallelTransactionExecutor(
        client: ledger,
        signer: _keypair,
      );
      await expectLater(
        executor.executeTransaction(_call('a')),
        throwsA(isA<StateError>()),
      );
      await executor.executeTransaction(_call('b'));
      expect(ledger.executed, contains('b'));
    });

    test('an epoch lookup failure keeps its own error', () async {
      final ledger = _Ledger()..systemStateError = const FormatException('x');
      final executor = ParallelTransactionExecutor(
        client: ledger,
        signer: _keypair,
      );
      await expectLater(
        executor.executeTransaction(_call('a')),
        throwsFormatException,
      );
    });
  });

  test('an object that changes ownership drops its old cache entry', () async {
    final cache = InMemoryCache();
    await cache.addObject(
      const ObjectCacheEntry(
        objectId: '0xab',
        version: '3',
        digest: 'd3',
        initialSharedVersion: '3',
      ),
    );
    await cache.addObject(
      const ObjectCacheEntry(
        objectId: '0xab',
        version: '4',
        digest: 'd4',
        owner: '0x1',
      ),
    );
    await cache.clear(CacheEntryType.ownedObject);
    expect(await cache.getObject('0xab'), isNull);
  });

  group('SerialTransactionExecutor', () {
    test('a fully cached transaction builds without the node', () async {
      final ledger = _Ledger();
      final executor = SerialTransactionExecutor(
        client: ledger,
        signer: _keypair,
      );
      await executor.executeTransaction(_call('a', object: _object));
      final resolves = ledger.resolves;
      await executor.executeTransaction(_call('b', object: _object));
      expect(ledger.resolves, resolves);
    });

    test('a failed build resets the cache', () async {
      final ledger = _Ledger();
      final executor = SerialTransactionExecutor(
        client: ledger,
        signer: _keypair,
      );
      await executor.executeTransaction(_call('a', object: _object));
      ledger.failResolve = true;
      await expectLater(
        executor.executeTransaction(_call('nofn', object: _object)),
        throwsStateError,
      );
      ledger
        ..failResolve = false
        ..fetched.clear();
      await executor.executeTransaction(_call('b', object: _object));
      expect(ledger.fetched, [_object]);
    });
  });

  group('ObjectCache plugin', () {
    Future<Map> resolve(ObjectCacheEntry cached, Map unresolved) async {
      final ledger = _Ledger();
      final cache = ObjectCache();
      await cache.cache.addObject(cached);
      final tx = Transaction()..setSender(_sender);
      tx.moveCall(
        '0x2::m::f',
        arguments: [
          tx.object({
            r'$kind': 'UnresolvedObject',
            'UnresolvedObject': unresolved,
          }),
        ],
      );
      tx.addBuildPlugin(cache.asPlugin(ledger));
      await tx.build(BuildOptions(client: ledger, onlyTransactionKind: true));
      return tx.getData().inputs!.single['Object'];
    }

    test('keeps a version the caller pinned', () async {
      final object = await resolve(
        ObjectCacheEntry(
          objectId: _object,
          version: '7',
          digest: '11111111111111111111111111111111',
          owner: _sender,
        ),
        {
          'objectId': _object,
          'version': '5',
          'digest': '11111111111111111111111111111112',
        },
      );
      expect(object['ImmOrOwnedObject'], {
        'objectId': _object,
        'version': '5',
        'digest': '11111111111111111111111111111112',
      });
    });

    test('a shared object used as &mut is mutable', () async {
      final object = await resolve(
        ObjectCacheEntry(
          objectId: _object,
          version: '7',
          digest: '11111111111111111111111111111111',
          initialSharedVersion: '3',
        ),
        {'objectId': _object, 'mutable': false},
      );
      expect(object['SharedObject']['mutable'], isTrue);
    });
  });

  test(
    'SerialTransactionExecutor reuses its gas coin and object versions',
    () async {
      final ledger = _Ledger();
      final executor = SerialTransactionExecutor(
        client: ledger,
        signer: _keypair,
      );
      await executor.executeTransaction(_call('a', object: _object));
      ledger.resolved.clear();
      await executor.executeTransaction(_call('b', object: _object));
      expect(ledger.resolved, isEmpty);
      expect(ledger.executed, ['a', 'b']);
    },
  );

  test('ObjectCache applies effects and caches Move functions', () async {
    final cache = ObjectCache();
    await cache.applyEffects({
      'V2': {
        'lamportVersion': BigInt.from(9),
        'changedObjects': [
          {
            'objectId': _object,
            'outputState': {
              'ObjectWrite': {
                'digest': 'D',
                'owner': {'AddressOwner': _sender},
              },
            },
          },
          {
            'objectId': _mainCoin,
            'outputState': {'NotExist': true},
          },
        ],
      },
    });
    final [owned, gone] = await cache.getObjects([_object, _mainCoin]);
    expect(owned!.version, '9');
    expect(owned.owner, _sender);
    expect(gone, isNull);
    await cache.clearOwnedObjects();
    expect((await cache.getObjects([_object])).single, isNull);

    // a short id and its full form are one key
    await cache.cache.addObject(
      ObjectCacheEntry(
        objectId: '0xef',
        version: '1',
        digest: 'D',
        owner: _sender,
      ),
    );
    expect((await cache.getObjects([_other])).single, isNotNull);
  });
}
