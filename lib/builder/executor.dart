import 'dart:async';
import 'dart:collection';
import 'dart:math';
import 'dart:typed_data';

import 'package:sui_dart/bcs/sui_effects.dart';
import 'package:sui_dart/builder/object_cache.dart';
import 'package:sui_dart/builder/transaction.dart';
import 'package:sui_dart/builder/transaction_block_data.dart';
import 'package:sui_dart/core/sui_core_client.dart';
import 'package:sui_dart/cryptography/signer.dart';
import 'package:sui_dart/grpc/types.dart';
import 'package:sui_dart/types/common.dart' show normalizeSuiAddress;
import 'package:sui_dart/types/objects.dart' show SuiObjectRef;

class SerialQueue {
  Future<void> _last = Future.value();

  Future<T> runTask<T>(Future<T> Function() task) {
    final result = _last.then((_) => task());
    _last = result.then((_) {}, onError: (_) {});
    return result;
  }
}

class ParallelQueue {
  ParallelQueue(this.maxTasks);

  final int maxTasks;
  int activeTasks = 0;
  final _waiting = Queue<void Function()>();

  Future<T> runTask<T>(Future<T> Function() task) {
    final completer = Completer<T>();
    void start() {
      task()
          .then(completer.complete, onError: completer.completeError)
          .whenComplete(() {
            if (_waiting.isNotEmpty) {
              _waiting.removeFirst()();
            } else {
              activeTasks--;
            }
          });
    }

    if (activeTasks < maxTasks) {
      activeTasks++;
      start();
    } else {
      _waiting.add(start);
    }
    return completer.future;
  }
}

Map<String, dynamic>? _effectsOf(TransactionResponse response) {
  final bcs = response.effects?.bcs;
  return bcs == null ? null : SuiEffects.TransactionEffects.parse(bcs);
}

class CachingTransactionExecutor {
  CachingTransactionExecutor({
    required this.client,
    AsyncCache? cache,
    Future<void> Function(Map<String, dynamic> effects)? onEffects,
  }) : cache = ObjectCache(cache: cache, onEffects: onEffects);

  final SuiCoreClient client;
  final ObjectCache cache;
  late final TransactionPlugin _plugin = cache.asPlugin(client);
  String? _lastDigest;

  /// Clears owned objects and custom entries; shared and immutable objects
  /// and Move function definitions stay.
  Future<void> reset() async {
    await Future.wait([
      cache.clearOwnedObjects(),
      cache.clearCustom(),
      waitForLastTransaction(),
    ]);
  }

  Future<Uint8List> buildTransaction(
    Transaction transaction, {
    bool onlyTransactionKind = false,
  }) {
    if (!transaction.hasBuildPlugin(_plugin)) {
      transaction.addBuildPlugin(_plugin);
    }
    return transaction.build(
      BuildOptions(client: client, onlyTransactionKind: onlyTransactionKind),
    );
  }

  /// [transaction] is a `Transaction` or its built bytes.
  Future<TransactionResponse> executeTransaction(
    Object transaction,
    List<String> signatures, {
    TransactionIncludeOptions? include,
  }) async {
    final bytes = transaction is Transaction
        ? await buildTransaction(transaction)
        : transaction as Uint8List;
    final response = await client.executeTransaction(
      bytes,
      signatures,
      include: _withEffects(include),
    );
    final effects = _effectsOf(response);
    if (effects != null) await applyEffects(effects);
    return response;
  }

  Future<TransactionResponse> signAndExecuteTransaction(
    Transaction transaction,
    AsyncSigner signer, {
    TransactionIncludeOptions? include,
  }) async {
    transaction.setSenderIfNotSet(signer.toSuiAddress());
    final bytes = await buildTransaction(transaction);
    final signed = await signer.signTransaction(bytes);
    return executeTransaction(bytes, [signed.signature], include: include);
  }

  Future<void> applyEffects(Map<String, dynamic> effects) async {
    _lastDigest = effects['V2']?['transactionDigest'];
    await cache.applyEffects(effects);
  }

  Future<void> waitForLastTransaction() async {
    final digest = _lastDigest;
    if (digest == null) return;
    await client.waitForTransaction(digest);
    _lastDigest = null;
  }
}

TransactionIncludeOptions _withEffects(TransactionIncludeOptions? include) =>
    TransactionIncludeOptions(
      transaction: include?.transaction ?? false,
      effects: true,
      events: include?.events ?? false,
      balanceChanges: include?.balanceChanges ?? false,
      objectTypes: include?.objectTypes ?? false,
      bcs: include?.bcs ?? false,
    );

enum GasMode { coins, addressBalance }

const _epochBoundaryWindow = Duration(seconds: 60);

class _EpochInfo {
  _EpochInfo(this.client);

  final SuiCoreClient client;
  ({String epoch, BigInt price, int expiration, String chain})? _info;
  Future<void>? _pending;

  Future<({String epoch, BigInt price, int expiration, String chain})>
  get() async {
    final info = _info;
    if (info != null &&
        info.expiration -
                _epochBoundaryWindow.inMilliseconds -
                DateTime.now().millisecondsSinceEpoch >
            0) {
      return info;
    }
    await (_pending ??= _fetch().whenComplete(() => _pending = null));
    return _info!;
  }

  Future<void> _fetch() async {
    // Future.wait keeps the original error
    final [state as SystemState, chain as String] = await Future.wait<Object>([
      client.getCurrentSystemState(),
      client.getChainIdentifier(),
    ]);
    final parameters = state.systemState?['parameters'];
    // ponytail: a client without the epoch duration assumes the 24h epochs
    // of mainnet and testnet
    final duration =
        int.tryParse('${parameters?['epochDurationMs']}') ?? 86400000;
    _info = (
      epoch: state.epoch,
      price: BigInt.parse(state.referenceGasPrice),
      expiration:
          (int.tryParse('${state.epochStartTimestampMs}') ?? 0) + duration,
      chain: chain,
    );
  }

  void reset() => _info = null;

  Future<TransactionExpiration> validDuring() async {
    final info = await get();
    final epoch = BigInt.parse(info.epoch);
    return TransactionExpiration(
      validDuring: {
        'minEpoch': '$epoch',
        'maxEpoch': '${epoch + BigInt.one}',
        'minTimestamp': null,
        'maxTimestamp': null,
        'chain': info.chain,
        'nonce': Random().nextInt(0x100000000),
      },
    );
  }
}

SuiObjectRef getGasCoinFromEffects(Map<String, dynamic> effects) {
  final v2 = effects['V2'];
  if (v2 == null) throw ArgumentError('Unexpected effects version');
  final index = v2['gasObjectIndex'];
  final changes = v2['changedObjects'] as List;
  if (index == null || index >= changes.length) {
    throw StateError('Gas object not found in effects');
  }
  final change = changes[index];
  final write = change['outputState']['ObjectWrite'];
  if (write == null) throw StateError('Unexpected gas object state');
  return SuiObjectRef(
    write['digest'],
    change['objectId'],
    '${v2['lamportVersion']}',
  );
}

/// Signs and executes one transaction at a time for one account, reusing the
/// gas coin and the object versions each transaction leaves.
class SerialTransactionExecutor {
  SerialTransactionExecutor({
    required this.client,
    required this.signer,
    BigInt? defaultGasBudget,
    this.gasMode = GasMode.coins,
    AsyncCache? cache,
  }) : _defaultGasBudget = defaultGasBudget ?? BigInt.from(50000000),
       _epoch = _EpochInfo(client) {
    _cache = CachingTransactionExecutor(
      client: client,
      cache: cache,
      onEffects: _cacheGasCoin,
    );
  }

  final SuiCoreClient client;
  final AsyncSigner signer;
  final GasMode gasMode;
  final BigInt _defaultGasBudget;
  final _EpochInfo _epoch;
  final _queue = SerialQueue();
  late final CachingTransactionExecutor _cache;

  Future<void> applyEffects(Map<String, dynamic> effects) =>
      _cache.applyEffects(effects);

  Future<void> _cacheGasCoin(Map<String, dynamic> effects) async {
    if (gasMode == GasMode.addressBalance || effects['V2'] == null) return;
    SuiObjectRef? gasCoin;
    try {
      gasCoin = getGasCoinFromEffects(effects);
    } catch (_) {
      gasCoin = null;
    }
    if (gasCoin != null) {
      await _cache.cache.setCustom('gasCoin', gasCoin);
    } else {
      await _cache.cache.deleteCustom('gasCoin');
    }
  }

  Future<Uint8List> buildTransaction(Transaction transaction) =>
      _queue.runTask(() => _build(transaction));

  Future<Uint8List> _build(Transaction transaction) async {
    await transaction.prepareForSerialization(
      SerializeTransactionOptions(
        client: client,
        supportedIntents: const ['CoinWithBalance'],
      ),
    );
    final copy = Transaction(transaction);
    if (gasMode == GasMode.addressBalance) {
      copy.setGasPayment([]);
      copy.setTransactionExpiration(await _epoch.validDuring());
    } else {
      final gasCoin = await _cache.cache.getCustom<SuiObjectRef>('gasCoin');
      if (gasCoin != null) copy.setGasPayment([gasCoin]);
    }
    // with gas known up front, a fully cached transaction builds offline
    if (copy.getData().gasData.price == null) {
      copy.setGasPrice((await _epoch.get()).price);
    }
    copy.setGasBudgetIfNotSet(_defaultGasBudget);
    copy.setSenderIfNotSet(signer.toSuiAddress());
    return _cache.buildTransaction(copy);
  }

  Future<void> resetCache() {
    _epoch.reset();
    return _cache.reset();
  }

  Future<void> waitForLastTransaction() => _cache.waitForLastTransaction();

  /// [transaction] is a `Transaction` or its built bytes.
  Future<TransactionResponse> executeTransaction(
    Object transaction, {
    TransactionIncludeOptions? include,
    List<String> additionalSignatures = const [],
  }) => _queue.runTask(() async {
    try {
      final bytes = transaction is Transaction
          ? await _build(transaction)
          : transaction as Uint8List;
      final signed = await signer.signTransaction(bytes);
      return await _cache.executeTransaction(bytes, [
        signed.signature,
        ...additionalSignatures,
      ], include: include);
    } catch (_) {
      await resetCache();
      rethrow;
    }
  });
}

class _PoolCoin {
  _PoolCoin(this.ref, this.balance);
  final SuiObjectRef ref;
  final BigInt balance;
}

/// Executes transactions in parallel for one account. Each transaction gets
/// its own gas coin from a pool the executor splits off and refills; two
/// transactions that use the same owned object run in order.
class ParallelTransactionExecutor {
  ParallelTransactionExecutor({
    required this.client,
    required this.signer,
    this.gasMode = GasMode.coins,
    int? coinBatchSize,
    BigInt? initialCoinBalance,
    BigInt? minimumCoinBalance,
    BigInt? defaultGasBudget,
    int? maxPoolSize,
    List<String>? sourceCoins,
    AsyncCache? cache,
  }) : _coinBatchSize = gasMode == GasMode.coins ? coinBatchSize ?? 20 : 0,
       _initialCoinBalance = gasMode == GasMode.coins
           ? initialCoinBalance ?? BigInt.from(200000000)
           : BigInt.zero,
       _minimumCoinBalance =
           (gasMode == GasMode.coins ? minimumCoinBalance : null) ??
           BigInt.from(50000000),
       _maxPoolSize = maxPoolSize ?? 50,
       _sourceCoins = gasMode == GasMode.coins && sourceCoins != null
           ? {for (final id in sourceCoins) id: null}
           : null,
       _epoch = _EpochInfo(client) {
    _defaultGasBudget = defaultGasBudget ?? _minimumCoinBalance;
    _cache = CachingTransactionExecutor(client: client, cache: cache);
    _executeQueue = ParallelQueue(_maxPoolSize);
  }

  final SuiCoreClient client;
  final AsyncSigner signer;
  final GasMode gasMode;
  final int _coinBatchSize;
  final BigInt _initialCoinBalance;
  final BigInt _minimumCoinBalance;
  final int _maxPoolSize;
  late final BigInt _defaultGasBudget;
  Map<String, SuiObjectRef?>? _sourceCoins;
  final _coinPool = <_PoolCoin>[];
  late final CachingTransactionExecutor _cache;
  final _objectIdQueues = <String, List<void Function()>>{};
  final _buildQueue = SerialQueue();
  late final ParallelQueue _executeQueue;
  final _EpochInfo _epoch;
  String? _lastDigest;
  Future<void>? _cacheLock;
  int _pendingTransactions = 0;

  Future<void> resetCache() {
    _epoch.reset();
    return _updateCache(() => _cache.reset());
  }

  Future<void> waitForLastTransaction() => _updateCache(_waitForLastDigest);

  Future<TransactionResponse> executeTransaction(
    Transaction transaction, {
    TransactionIncludeOptions? include,
    List<String> additionalSignatures = const [],
  }) async {
    final completer = Completer<TransactionResponse>();
    final usedObjects = await _getUsedObjects(transaction);

    void execute() {
      _executeQueue.runTask(
        () => _execute(
          transaction,
          usedObjects,
          include,
          additionalSignatures,
        ).then(completer.complete, onError: completer.completeError),
      );
    }

    final conflicts = <String>{};
    for (final objectId in usedObjects) {
      final queue = _objectIdQueues[objectId];
      if (queue != null) {
        conflicts.add(objectId);
        queue.add(() {
          conflicts.remove(objectId);
          if (conflicts.isEmpty) execute();
        });
      } else {
        _objectIdQueues[objectId] = [];
      }
    }
    if (conflicts.isEmpty) execute();
    return completer.future;
  }

  Future<Set<String>> _getUsedObjects(Transaction transaction) async {
    final usedObjects = <String>{};
    var serialized = false;
    transaction.addSerializationPlugin((data, options, next) async {
      await next();
      if (serialized) return;
      serialized = true;
      for (final input in data.inputs) {
        final object = input['Object'];
        final unresolved = input['UnresolvedObject'];
        final id =
            object?['ImmOrOwnedObject']?['objectId'] ??
            object?['Receiving']?['objectId'] ??
            (unresolved != null && unresolved['initialSharedVersion'] == null
                ? unresolved['objectId']
                : null);
        if (id != null) usedObjects.add(normalizeSuiAddress(id));
      }
    });
    await transaction.prepareForSerialization(
      SerializeTransactionOptions(client: client),
    );
    return usedObjects;
  }

  Future<TransactionResponse> _execute(
    Transaction transaction,
    Set<String> usedObjects,
    TransactionIncludeOptions? include,
    List<String> additionalSignatures,
  ) async {
    _PoolCoin? gasCoin;
    try {
      transaction.setSenderIfNotSet(signer.toSuiAddress());

      await _buildQueue.runTask(() async {
        if (transaction.getData().gasData.price == null) {
          transaction.setGasPrice((await _epoch.get()).price);
        }
        transaction.setGasBudgetIfNotSet(_defaultGasBudget);

        await _updateCache();
        _pendingTransactions++;

        if (gasMode == GasMode.addressBalance) {
          transaction.setGasPayment([]);
          transaction.setTransactionExpiration(await _epoch.validDuring());
        } else {
          gasCoin = await _getGasCoin();
          transaction.setGasPayment([gasCoin!.ref]);
        }

        await _cache.buildTransaction(transaction, onlyTransactionKind: true);
      });

      final bytes = await transaction.build(BuildOptions(client: client));
      final signed = await signer.signTransaction(bytes);
      final response = await _cache.executeTransaction(bytes, [
        signed.signature,
        ...additionalSignatures,
      ], include: include);

      final effects = response.effects;
      final gasObject = effects?.gasObject;
      final gasUsed = effects?.gasUsed;
      final coin = gasCoin;
      if (coin != null && gasObject != null && gasUsed != null) {
        final change = effects!.changedObjects?.firstWhere(
          (c) => c.objectId == gasObject.objectId,
        );
        final owner = change?.outputOwner;
        final gasOwner = switch (owner) {
          AddressOwner(:final address) => address,
          ObjectOwner(:final address) => address,
          _ => null,
        };
        if (gasOwner == signer.toSuiAddress() && change != null) {
          final remaining =
              coin.balance -
              (BigInt.parse(gasUsed.computationCost) +
                  BigInt.parse(gasUsed.storageCost) -
                  BigInt.parse(gasUsed.storageRebate));
          var usesGasCoin = false;
          TransactionBlockDataBuilder(transaction.getData()).mapArguments((
            arg,
            _,
            _,
          ) {
            if (arg is Map && arg[r'$kind'] == 'GasCoin') usesGasCoin = true;
            return arg;
          });
          final gasRef = SuiObjectRef(
            change.outputDigest!,
            gasObject.objectId,
            change.outputVersion!,
          );
          if (!usesGasCoin && remaining >= _minimumCoinBalance) {
            _coinPool.add(_PoolCoin(gasRef, remaining));
          } else {
            (_sourceCoins ??= {})[gasRef.objectId] = gasRef;
          }
        }
      }

      _lastDigest = response.digest;
      return response;
    } catch (_) {
      final coin = gasCoin;
      if (coin != null) (_sourceCoins ??= {})[coin.ref.objectId] = null;
      await _updateCache(
        () => Future.wait([
          _cache.cache.deleteObjects([...usedObjects]),
          _waitForLastDigest(),
        ]),
      );
      rethrow;
    } finally {
      for (final objectId in usedObjects) {
        final queue = _objectIdQueues[objectId];
        if (queue != null && queue.isNotEmpty) {
          queue.removeAt(0)();
        } else if (queue != null) {
          _objectIdQueues.remove(objectId);
        }
      }
      _pendingTransactions--;
    }
  }

  /// One cache update at a time; without [fn], waits for a pending one.
  Future<void> _updateCache([Future<void> Function()? fn]) async {
    final lock = _cacheLock;
    if (lock != null) await lock;
    if (fn == null) {
      _cacheLock = null;
      return;
    }
    final next = fn().then((_) {}, onError: (_) {});
    _cacheLock = next;
    await next;
    if (identical(_cacheLock, next)) _cacheLock = null;
  }

  Future<void> _waitForLastDigest() async {
    final digest = _lastDigest;
    if (digest == null) return;
    _lastDigest = null;
    await client.waitForTransaction(digest);
  }

  Future<_PoolCoin> _getGasCoin() async {
    if (_coinPool.isEmpty && _pendingTransactions <= _maxPoolSize) {
      await _refillCoinPool();
    }
    if (_coinPool.isEmpty) throw StateError('No coins available');
    return _coinPool.removeAt(0);
  }

  Future<void> _refillCoinPool() async {
    final batchSize = min(
      _coinBatchSize,
      _maxPoolSize - (_coinPool.length + _pendingTransactions) + 1,
    );
    if (batchSize <= 0) return;

    final address = signer.toSuiAddress();
    final txb = Transaction()..setSender(address);

    final sources = _sourceCoins;
    // swapped before any await: coins returned meanwhile land in the new map
    if (sources != null) _sourceCoins = {};
    try {
      if (sources != null) {
        final refs = [
          for (final ref in sources.values)
            if (ref != null) ref,
        ];
        final ids = [
          for (final MapEntry(:key, :value) in sources.entries)
            if (value == null) key,
        ];
        if (ids.isNotEmpty) {
          for (final object in await client.getObjects(ids)) {
            if (object case ObjectSuccess(:final data)) {
              refs.add(SuiObjectRef(data.digest, data.objectId, data.version));
            }
          }
        }
        txb.setGasPayment(refs);
      }
      await _splitCoins(txb, batchSize, address);
    } catch (_) {
      // keep the source coins for the next refill; versions are refetched
      if (sources != null) {
        _sourceCoins = {
          for (final id in sources.keys) id: null,
          ...?_sourceCoins,
        };
      }
      rethrow;
    }
  }

  Future<void> _splitCoins(
    Transaction txb,
    int batchSize,
    String address,
  ) async {
    final split = txb.splitCoins(txb.gas, [
      for (var i = 0; i < batchSize; i++) _initialCoinBalance,
    ]);
    txb.transferObjects([
      for (var i = 0; i < batchSize; i++) split[i],
    ], address);

    await waitForLastTransaction();

    final bytes = await txb.build(BuildOptions(client: client));
    final signed = await signer.signTransaction(bytes);
    final response = await client.executeTransaction(bytes, [
      signed.signature,
    ], include: const TransactionIncludeOptions(effects: true));

    final effects = response.effects!;
    final gasId = effects.gasObject?.objectId;
    for (final change in effects.changedObjects ?? const <ChangedObject>[]) {
      if (change.objectId == gasId || change.outputState != 'ObjectWrite') {
        continue;
      }
      _coinPool.add(
        _PoolCoin(
          SuiObjectRef(
            change.outputDigest!,
            change.objectId,
            change.outputVersion!,
          ),
          _initialCoinBalance,
        ),
      );
    }

    final gas = effects.changedObjects?.firstWhere((c) => c.objectId == gasId);
    if (gas != null) {
      (_sourceCoins ??= {})[gas.objectId] = SuiObjectRef(
        gas.outputDigest!,
        gas.objectId,
        gas.outputVersion!,
      );
    }
    await client.waitForTransaction(response.digest);
  }
}
