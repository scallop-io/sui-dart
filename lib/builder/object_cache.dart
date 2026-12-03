import 'package:sui_dart/builder/transaction.dart' show TransactionPlugin;
import 'package:sui_dart/builder/inputs.dart';
import 'package:sui_dart/core/sui_core_client.dart';
import 'package:sui_dart/grpc/types.dart'
    show
        AddressOwner,
        ConsensusAddressOwner,
        ImmutableOwner,
        ObjectData,
        ObjectOwner,
        ObjectSuccess,
        SharedOwner,
        UnknownOwner,
        MoveTypeMutableReference,
        MoveTypeReference,
        MoveTypeStruct,
        NormalizedMoveType;
import 'package:sui_dart/types/common.dart' show normalizeSuiAddress;

class ObjectCacheEntry {
  final String objectId;
  final String version;
  final String digest;

  /// The owning address or object; null for shared and immutable objects.
  final String? owner;
  final String? initialSharedVersion;

  const ObjectCacheEntry({
    required this.objectId,
    required this.version,
    required this.digest,
    this.owner,
    this.initialSharedVersion,
  });
}

class MoveFunctionCacheEntry {
  final String package;
  final String module;
  final String function;
  final List<NormalizedMoveType> parameters;

  const MoveFunctionCacheEntry({
    required this.package,
    required this.module,
    required this.function,
    required this.parameters,
  });
}

enum CacheEntryType {
  ownedObject,
  sharedOrImmutableObject,
  moveFunction,
  custom,
}

/// Storage for [ObjectCache]. Implement [get], [set], [delete] and [clear]
/// for a persistent cache.
abstract class AsyncCache {
  Future<Object?> get(CacheEntryType type, String key);
  Future<void> set(CacheEntryType type, String key, Object? value);
  Future<void> delete(CacheEntryType type, String key);

  /// Clears [type], or everything.
  Future<void> clear([CacheEntryType? type]);

  Future<ObjectCacheEntry?> getObject(String id) async {
    final key = normalizeSuiAddress(id);
    return (await get(CacheEntryType.ownedObject, key) ??
            await get(CacheEntryType.sharedOrImmutableObject, key))
        as ObjectCacheEntry?;
  }

  Future<List<ObjectCacheEntry?>> getObjects(List<String> ids) =>
      Future.wait(ids.map(getObject));

  Future<ObjectCacheEntry> addObject(ObjectCacheEntry object) async {
    final key = normalizeSuiAddress(object.objectId);
    final owned = object.owner != null;
    // an object that changed ownership must not keep its old entry
    await delete(
      owned
          ? CacheEntryType.sharedOrImmutableObject
          : CacheEntryType.ownedObject,
      key,
    );
    await set(
      owned
          ? CacheEntryType.ownedObject
          : CacheEntryType.sharedOrImmutableObject,
      key,
      object,
    );
    return object;
  }

  Future<void> addObjects(List<ObjectCacheEntry> objects) =>
      Future.wait(objects.map(addObject));

  Future<void> deleteObject(String id) => Future.wait([
    delete(CacheEntryType.ownedObject, normalizeSuiAddress(id)),
    delete(CacheEntryType.sharedOrImmutableObject, normalizeSuiAddress(id)),
  ]);

  Future<void> deleteObjects(List<String> ids) =>
      Future.wait(ids.map(deleteObject));

  static String _functionKey(String package, String module, String function) =>
      '${normalizeSuiAddress(package)}::$module::$function';

  Future<MoveFunctionCacheEntry?> getMoveFunctionDefinition(
    String package,
    String module,
    String function,
  ) async =>
      await get(
            CacheEntryType.moveFunction,
            _functionKey(package, module, function),
          )
          as MoveFunctionCacheEntry?;

  Future<MoveFunctionCacheEntry> addMoveFunctionDefinition(
    MoveFunctionCacheEntry entry,
  ) async {
    final normalized = MoveFunctionCacheEntry(
      package: normalizeSuiAddress(entry.package),
      module: entry.module,
      function: entry.function,
      parameters: entry.parameters,
    );
    await set(
      CacheEntryType.moveFunction,
      _functionKey(entry.package, entry.module, entry.function),
      normalized,
    );
    return normalized;
  }

  Future<void> deleteMoveFunctionDefinition(
    String package,
    String module,
    String function,
  ) => delete(
    CacheEntryType.moveFunction,
    _functionKey(package, module, function),
  );

  Future<T?> getCustom<T>(String key) async =>
      await get(CacheEntryType.custom, key) as T?;

  Future<void> setCustom<T>(String key, T value) =>
      set(CacheEntryType.custom, key, value);

  Future<void> deleteCustom(String key) => delete(CacheEntryType.custom, key);
}

class InMemoryCache extends AsyncCache {
  final _caches = {
    for (final type in CacheEntryType.values) type: <String, Object?>{},
  };

  @override
  Future<Object?> get(CacheEntryType type, String key) async =>
      _caches[type]![key];

  @override
  Future<void> set(CacheEntryType type, String key, Object? value) async =>
      _caches[type]![key] = value;

  @override
  Future<void> delete(CacheEntryType type, String key) async =>
      _caches[type]!.remove(key);

  @override
  Future<void> clear([CacheEntryType? type]) async {
    for (final entry in _caches.entries) {
      if (type == null || entry.key == type) entry.value.clear();
    }
  }
}

const _receivingType =
    '0x0000000000000000000000000000000000000000000000000000000000000002::transfer::Receiving';

/// Object versions and Move function definitions from earlier transactions.
/// [asPlugin] resolves cached inputs at build time, so a transaction whose
/// inputs and gas are all known builds without asking the node.
class ObjectCache {
  ObjectCache({AsyncCache? cache, this.onEffects})
    : cache = cache ?? InMemoryCache();

  final AsyncCache cache;
  final Future<void> Function(Map<String, dynamic> effects)? onEffects;

  /// Fills unresolved inputs from the cache and fetches only the objects it
  /// lacks. Reads Move functions to tell receiving and mutable shared inputs.
  TransactionPlugin asPlugin(SuiCoreClient client) {
    return (transactionData, options, next) async {
      final inputs = transactionData.inputs;
      final ids = {
        for (final input in inputs)
          if (input['UnresolvedObject'] case final Map unresolved)
            normalizeSuiAddress(unresolved['objectId']),
      }.toList();
      final cached = await cache.getObjects(ids);
      final known = {
        for (final (i, id) in ids.indexed)
          if (cached[i] case final entry?) id: entry,
      };
      final missing = {
        for (final input in inputs)
          if (input['UnresolvedObject'] case final Map unresolved)
            if (unresolved['version'] == null &&
                unresolved['initialSharedVersion'] == null &&
                !known.containsKey(normalizeSuiAddress(unresolved['objectId'])))
              normalizeSuiAddress(unresolved['objectId']),
      }.toList();
      if (missing.isNotEmpty) {
        try {
          for (final result in await client.getObjects(missing)) {
            if (result case ObjectSuccess(:final data)) {
              if (_entry(data) case final entry?) known[entry.objectId] = entry;
            }
          }
        } catch (_) {
          // the node resolves them instead
        }
      }

      for (var index = 0; index < inputs.length; index++) {
        final unresolved = inputs[index]['UnresolvedObject'];
        if (unresolved == null) continue;
        final id = normalizeSuiAddress(unresolved['objectId']);
        final object = known[id];
        final shared =
            unresolved['initialSharedVersion'] ?? object?.initialSharedVersion;
        final version = unresolved['version'] ?? object?.version;
        final digest = unresolved['digest'] ?? object?.digest;
        if (shared == null && (version == null || digest == null)) continue;

        var mutable = false;
        var receiving = false;
        var usesKnown = true;
        final uses = <(dynamic, dynamic)>[];
        transactionData.getInputUses(index, (arg, command) {
          uses.add((arg, command));
        });
        for (final (arg, command) in uses) {
          final call = command['MoveCall'];
          if (call == null) {
            mutable = true;
            continue;
          }
          final definition = await _definition(client, call);
          final position = (call['arguments'] as List).indexOf(arg);
          if (definition == null ||
              position < 0 ||
              position >= definition.parameters.length) {
            usesKnown = false;
            continue;
          }
          final parameter = definition.parameters[position];
          if (parameter is! MoveTypeReference) mutable = true;
          final body = switch (parameter) {
            MoveTypeReference(:final body) => body,
            MoveTypeMutableReference(:final body) => body,
            _ => parameter,
          };
          if (body is MoveTypeStruct &&
              '${normalizeSuiAddress(body.address)}::${body.module}::${body.name}' ==
                  _receivingType) {
            receiving = true;
          }
        }
        if (!usesKnown) continue;

        if (shared != null) {
          inputs[index] = Inputs.sharedObjectRef({
            'objectId': id,
            'initialSharedVersion': shared,
            'mutable': unresolved['mutable'] == true || mutable,
          });
        } else {
          final kind = receiving ? 'Receiving' : 'ImmOrOwnedObject';
          inputs[index] = {
            r'$kind': 'Object',
            'Object': {
              r'$kind': kind,
              kind: {'objectId': id, 'version': version, 'digest': digest},
            },
          };
        }
      }
      await next();
    };
  }

  /// Null for an owner this cache cannot use.
  static ObjectCacheEntry? _entry(ObjectData data) {
    ObjectCacheEntry entry({String? owner, String? shared}) => ObjectCacheEntry(
      objectId: normalizeSuiAddress(data.objectId),
      version: data.version,
      digest: data.digest,
      owner: owner,
      initialSharedVersion: shared,
    );
    return switch (data.owner) {
      AddressOwner(:final address) ||
      ObjectOwner(:final address) => entry(owner: address),
      SharedOwner(:final initialSharedVersion) => entry(
        shared: initialSharedVersion,
      ),
      ConsensusAddressOwner(:final startVersion) => entry(shared: startVersion),
      ImmutableOwner() => entry(),
      UnknownOwner() => null,
    };
  }

  Future<MoveFunctionCacheEntry?> _definition(
    SuiCoreClient client,
    Map call,
  ) async {
    final package = call['package'] as String;
    final module = call['module'] as String;
    final function = call['function'] as String;
    final cached = await cache.getMoveFunctionDefinition(
      package,
      module,
      function,
    );
    if (cached != null) return cached;
    try {
      final definition = await client.getMoveFunction(
        package,
        module,
        function,
      );
      return await cache.addMoveFunctionDefinition(
        MoveFunctionCacheEntry(
          package: package,
          module: module,
          function: function,
          parameters: definition.parameters,
        ),
      );
    } catch (_) {
      // the node resolves the input instead
      return null;
    }
  }

  Future<void> clear() => cache.clear();

  Future<List<ObjectCacheEntry?>> getObjects(List<String> ids) =>
      cache.getObjects(ids);

  Future<void> deleteObjects(List<String> ids) => cache.deleteObjects(ids);

  Future<void> clearOwnedObjects() => cache.clear(CacheEntryType.ownedObject);

  Future<void> clearCustom() => cache.clear(CacheEntryType.custom);

  Future<T?> getCustom<T>(String key) => cache.getCustom<T>(key);

  Future<void> setCustom<T>(String key, T value) => cache.setCustom(key, value);

  Future<void> deleteCustom(String key) => cache.deleteCustom(key);

  /// Records the objects [effects] (BCS-decoded `TransactionEffects`) wrote
  /// and drops the ones it deleted.
  Future<void> applyEffects(Map<String, dynamic> effects) async {
    final v2 = effects['V2'];
    if (v2 == null) {
      throw ArgumentError(
        'Unsupported transaction effects version ${effects[r'$kind']}',
      );
    }
    final version = '${v2['lamportVersion']}';
    final deleted = <String>[];
    final added = <ObjectCacheEntry>[];
    for (final change in v2['changedObjects'] as List) {
      final Map output = change['outputState'];
      if (output['NotExist'] != null) {
        deleted.add(change['objectId']);
      } else if (output['ObjectWrite'] case final Map write) {
        final Map owner = write['owner'];
        added.add(
          ObjectCacheEntry(
            objectId: change['objectId'],
            digest: write['digest'],
            version: version,
            owner: owner['AddressOwner'] ?? owner['ObjectOwner'],
            initialSharedVersion:
                (owner['Shared']?['initialSharedVersion'] ??
                        owner['ConsensusAddressOwner']?['startVersion'])
                    ?.toString(),
          ),
        );
      }
    }
    await Future.wait([
      cache.addObjects(added),
      cache.deleteObjects(deleted),
      ?onEffects?.call(effects),
    ]);
  }
}
