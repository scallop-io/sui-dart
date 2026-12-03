import 'dart:typed_data';

import 'package:bcs_dart/bcs.dart';
import 'package:sui_dart/bcs/sui_bcs.dart';
import 'package:sui_dart/bcs/type_tag_serializer.dart';
import 'package:sui_dart/builder/hash.dart';
import 'package:sui_dart/builder/v1.dart';
import 'package:sui_dart/types/common.dart';
import 'package:sui_dart/types/objects.dart';
import 'package:sui_dart/types/sui_bcs.dart';

class TransactionExpiration {
  final BigInt? epoch;
  final Map<String, dynamic>? validDuring;

  /// `ValidDuring` keys plus optional `allowedProposers`: `{epoch, proposers}`.
  final Map<String, dynamic>? validity;

  TransactionExpiration({this.epoch, this.validDuring, this.validity});

  Map<String, dynamic> toJson() {
    if (validity != null) return {r"$kind": "Validity", "Validity": validity};
    if (validDuring != null) {
      return {r"$kind": "ValidDuring", "ValidDuring": validDuring};
    }
    if (epoch == null) return {r"$kind": "None", "None": true};
    return {r"$kind": "Epoch", "Epoch": epoch.toString()};
  }

  /// Unknown kinds throw: read as `None`, they would sign fewer restrictions.
  factory TransactionExpiration.fromJson(Map<String, dynamic>? json) {
    if (json == null || json.containsKey("None")) {
      return TransactionExpiration();
    }
    if (json["Validity"] != null) {
      return TransactionExpiration(
        validity: Map<String, dynamic>.from(json["Validity"]),
      );
    }
    if (json["ValidDuring"] != null) {
      return TransactionExpiration(
        validDuring: Map<String, dynamic>.from(json["ValidDuring"]),
      );
    }
    if (json["Epoch"] != null) {
      return TransactionExpiration(epoch: _jsonU64(json["Epoch"]));
    }
    throw ArgumentError(
      'Unsupported enum variant '
      '"${json[r'$kind'] ?? json.keys.firstOrNull}". Expected one of: '
      '"None", "Epoch", "ValidDuring", "Validity".',
    );
  }
}

class GasConfig {
  BigInt? budget;
  BigInt? price;
  List<SuiObjectRef>? payment;
  String? owner;

  GasConfig({this.budget, this.price, this.payment, this.owner});

  Map<String, dynamic> toJson() {
    return {
      "budget": budget?.toString(),
      "price": price?.toString(),
      "payment": payment?.map((e) => e.toJson()).toList(),
      "owner": owner,
    };
  }

  factory GasConfig.fromJson(Map<String, dynamic> json) {
    return GasConfig(
      budget: _jsonU64(json["budget"]),
      price: _jsonU64(json["price"]),
      payment: json["payment"]
          ?.map<SuiObjectRef>((e) => SuiObjectRef.fromJson(e))
          .toList(),
      owner: json["owner"],
    );
  }
}

class TransactionData {
  GasConfig gasData;
  int version;
  String? sender;
  TransactionExpiration? expiration;
  List<Map<String, dynamic>>? inputs;
  List<Map<dynamic, dynamic>>? commands;

  TransactionData({
    required this.gasData,
    required this.inputs,
    required this.commands,
    this.version = 2,
    this.sender,
    this.expiration,
  });

  Map<String, dynamic> toJson() {
    return {
      "version": version,
      "sender": sender,
      "expiration": expiration?.toJson(),
      "gasData": gasData.toJson(),
      "inputs": inputs,
      "commands": commands,
    };
  }

  factory TransactionData.fromJson(Map<String, dynamic> data) {
    return TransactionData(
      version: data["version"],
      gasData: GasConfig.fromJson(data["gasData"]),
      inputs: List<Map<String, dynamic>>.from(data["inputs"]),
      commands: List<Map<dynamic, dynamic>>.from(data["commands"]),
      sender: data["sender"],
      expiration: data["expiration"] == null
          ? null
          : TransactionExpiration.fromJson(data["expiration"]),
    );
  }
}

String prepareSuiAddress(String address) {
  return normalizeSuiAddress(address).substring(2);
}

BigInt? _jsonU64(dynamic value) {
  if (value == null) return null;
  final parsed = BigInt.tryParse('$value');
  if (parsed == null || parsed.isNegative || parsed.bitLength > 64) {
    throw ArgumentError('Invalid u64');
  }
  return parsed;
}

const _kinds = {
  'GasCoin', 'Input', 'Result', 'NestedResult', //
  'MoveCall', 'TransferObjects', 'SplitCoins', 'MergeCoins', 'Publish',
  'MakeMoveVec', 'Upgrade', r'$Intent', //
  'Pure', 'Object', 'UnresolvedPure', 'UnresolvedObject', 'FundsWithdrawal',
  'ImmOrOwnedObject', 'SharedObject', 'Receiving', //
  'Sender', 'Sponsor', 'SenderAllowance',
};

/// Adds the `$kind` other SDKs' JSON lacks; makes lazy iterables lists.
dynamic _tagKinds(dynamic value) {
  if (value is Map) {
    final map = <String, dynamic>{
      for (final entry in value.entries) '${entry.key}': _tagKinds(entry.value),
    };
    // an Input argument also carries `type`, so count variant keys only
    final keys = map.keys.where((k) => _kinds.contains(k) && map[k] != null);
    if (map[r'$kind'] == null && keys.length == 1) {
      map[r'$kind'] = keys.first;
    }
    return map;
  }
  if (value is Iterable && value is! TypedData) {
    return value.map(_tagKinds).toList();
  }
  return value;
}

const unknownTransactionKind = <String, dynamic>{
  r'$kind': 'Unknown',
  'Unknown': true,
};

/// Transaction data read from the ledger. [kind] is `{'$kind': name, name:
/// payload}`, or [unknownTransactionKind] for a kind this SDK cannot map.
/// [inputs] and [commands] are empty for non-programmable kinds.
class LedgerTransactionData extends TransactionData {
  final Map<String, dynamic> kind;

  @override
  Map<String, dynamic> toJson() => {...super.toJson(), "kind": kind};

  LedgerTransactionData({
    required super.gasData,
    required super.inputs,
    required super.commands,
    required this.kind,
    super.sender,
    super.expiration,
  });
}

/// Decodes BCS `TransactionData` of any kind. Throws on a kind or variant this
/// SDK does not know.
LedgerTransactionData parseTransactionBcs(Uint8List bytes) {
  final data = SuiBcs.TransactionData.parse(bytes)["V1"];
  final Map kind = data["kind"];
  final name = kind[r'$kind'] as String;
  final programmable =
      kind["ProgrammableTransaction"] ?? kind["ProgrammableSystemTransaction"];
  final restored = TransactionBlockDataBuilder.restore({
    "version": 2,
    "sender": data["sender"],
    "expiration": data["expiration"],
    "gasData": data["gasData"],
    "inputs": programmable?["inputs"] ?? [],
    "commands": programmable?["commands"] ?? [],
  }).snapshot();

  final body = switch (name) {
    "ProgrammableTransaction" || "ProgrammableSystemTransaction" => {
      "inputs": restored.inputs,
      "commands": restored.commands,
    },
    "EndOfEpochTransaction" => [
      for (final Map entry in kind[name])
        entry[r'$kind'] == 'BridgeStateCreate'
            ? {
                r'$kind': 'BridgeStateCreate',
                // the chain identifier the RPC APIs report
                'BridgeStateCreate': {
                  'chainId': toHEX(
                    fromB58(entry['BridgeStateCreate']).sublist(0, 4),
                  ),
                },
              }
            : entry,
    ],
    "Genesis" => {
      "objects": [
        for (final Map object in kind[name]["objects"])
          _genesisObject(object["RawObject"]),
      ],
    },
    _ => kind[name],
  };

  return LedgerTransactionData(
    sender: restored.sender,
    gasData: restored.gasData,
    expiration: restored.expiration,
    inputs: restored.inputs,
    commands: restored.commands,
    kind: {r'$kind': name, name: body},
  );
}

@Deprecated('Use parseTransactionBcs')
LedgerTransactionData parseTransactionDataBcs(Uint8List bytes) =>
    parseTransactionBcs(bytes);

Map<String, dynamic> _genesisObject(Map raw) {
  final Map data = raw["data"];
  final Map owner = raw["owner"];
  final package = data["Package"];
  final move = data["Move"];
  return {
    "objectId": package != null
        ? package["id"]
        // a Move object's contents start with its UID
        : normalizeSuiAddress(
            toHEX(
              Uint8List.fromList(
                (move["contents"] as List).sublist(0, 32).cast<int>(),
              ),
            ),
          ),
    "version": '${(package ?? move)["version"]}',
    "owner": owner[r'$kind'] == 'Party' ? {r'$kind': 'Unknown'} : owner,
    "type": package != null ? 'package' : _moveObjectType(move["type"]),
  };
}

String _moveObjectType(Map type) {
  String balanceField(String coinType) =>
      '0x2::dynamic_field::Field<0x2::accumulator::Key<0x2::balance::Balance<$coinType>>, 0x2::accumulator::U128>';
  return normalizeStructTagString(switch (type[r'$kind']) {
    'Other' => TypeTagSerializer.tagToString({'struct': type['Other']}),
    'GasCoin' => '0x2::coin::Coin<0x2::sui::SUI>',
    'StakedSui' => '0x3::staking_pool::StakedSui',
    'Coin' => '0x2::coin::Coin<${type['Coin']}>',
    'SuiBalanceAccumulatorField' => balanceField('0x2::sui::SUI'),
    'BalanceAccumulatorField' => balanceField(type['BalanceAccumulatorField']),
    final kind => throw ArgumentError('Unknown MoveObjectType $kind'),
  });
}

dynamic _deepClone(dynamic value) {
  if (value is Map) {
    // keys stay String-typed; a dynamic-keyed clone fails the gRPC cast.
    return <String, dynamic>{
      for (final entry in value.entries)
        '${entry.key}': _deepClone(entry.value),
    };
  }
  if (value is List) {
    return value.map(_deepClone).toList();
  }
  return value;
}

class TransactionBlockDataBuilder {
  static TransactionBlockDataBuilder fromKindBytes(Uint8List bytes) {
    final kind = SuiBcs.TransactionKind.parse(bytes);
    final programmableTx = kind["ProgrammableTransaction"];
    if (programmableTx == null) {
      throw ArgumentError('Unable to deserialize from bytes.');
    }

    final serialized = {
      "version": 2,
      "gasData": GasConfig().toJson(),
      "inputs": programmableTx["inputs"],
      "commands": programmableTx["commands"],
    };

    return TransactionBlockDataBuilder.restore(serialized);
  }

  static TransactionBlockDataBuilder fromBytes(Uint8List bytes) {
    final rawData = SuiBcs.TransactionData.parse(bytes);
    final data = rawData["V1"];
    final programmableTx = data?["kind"]?["ProgrammableTransaction"];
    if (data == null || programmableTx == null) {
      throw ArgumentError('Unable to deserialize from bytes.');
    }

    final serialized = {
      "version": 2,
      "sender": data["sender"],
      "expiration": data["expiration"],
      "gasData": data["gasData"],
      "inputs": programmableTx["inputs"],
      "commands": programmableTx["commands"],
    };

    return TransactionBlockDataBuilder.restore(serialized);
  }

  static TransactionBlockDataBuilder restore(Map<String, dynamic> data) {
    final tagged = _tagKinds(
      data["version"] == 2 ? data : transactionDataFromV1(data),
    );
    _validate(tagged);
    _normalizeIds(tagged);
    return TransactionBlockDataBuilder(TransactionData.fromJson(tagged));
  }

  /// Object ids and addresses in full form, so `0xab` and its padded form
  /// name one object.
  static void _normalizeIds(Map<String, dynamic> data) {
    void fix(dynamic map, String key) {
      if (map is Map && map[key] is String) {
        map[key] = normalizeSuiAddress(map[key]);
      }
    }

    for (final input in data["inputs"] as List? ?? const []) {
      fix(input['UnresolvedObject'], 'objectId');
      if (input['Object'] case final Map object) {
        for (final ref in object.values) {
          fix(ref, 'objectId');
        }
      }
      final allowance =
          input['FundsWithdrawal']?['withdrawFrom']?['SenderAllowance'];
      fix(allowance, 'funder');
      fix(allowance, 'allowance');
    }
    for (final ref in data["gasData"]?["payment"] as List? ?? const []) {
      fix(ref, 'objectId');
    }
  }

  static void _validate(Map<String, dynamic> data) {
    String variant(dynamic value, List<String> known) {
      final kind = value is Map
          ? value[r'$kind'] ?? (value.length == 1 ? value.keys.first : null)
          : null;
      if (!known.contains(kind)) {
        throw ArgumentError(
          'Unsupported enum variant "$kind". Expected one of: '
          '${known.map((k) => '"$k"').join(', ')}.',
        );
      }
      return kind as String;
    }

    for (final input in data["inputs"] as List? ?? const []) {
      final kind = variant(input, _inputKinds);
      if (kind == 'FundsWithdrawal') {
        variant(input[kind]['withdrawFrom'], const [
          'Sender',
          'Sponsor',
          'SenderAllowance',
        ]);
      }
      if (kind != 'Object') continue;
      final object = input['Object'];
      if (variant(object, _objectKinds) != 'SharedObject') continue;
      final shared = object['SharedObject'] as Map;
      final mutability = shared['mutability'];
      if (shared['mutable'] is! bool ||
          (mutability != null && mutability != 'NonExclusiveWrite')) {
        throw ArgumentError('Invalid SharedObject input: $shared');
      }
    }

    void argument(dynamic value) {
      if (value is List) {
        value.forEach(argument);
      } else {
        variant(value, _argumentKinds);
      }
    }

    for (final command in data["commands"] as List? ?? const []) {
      final kind = variant(command, _commandKinds);
      if (kind == r'$Intent') continue;
      final body = command[kind] as Map;
      for (final key in const [
        'arguments',
        'objects',
        'address',
        'coin',
        'amounts',
        'destination',
        'sources',
        'elements',
        'ticket',
      ]) {
        if (body[key] != null) argument(body[key]);
      }
    }
  }

  static const _inputKinds = [
    'Object',
    'Pure',
    'UnresolvedPure',
    'UnresolvedObject',
    'FundsWithdrawal',
  ];
  static const _objectKinds = ['ImmOrOwnedObject', 'SharedObject', 'Receiving'];
  static const _argumentKinds = ['GasCoin', 'Input', 'Result', 'NestedResult'];
  static const _commandKinds = [
    'MoveCall',
    'TransferObjects',
    'SplitCoins',
    'MergeCoins',
    'Publish',
    'MakeMoveVec',
    'Upgrade',
    r'$Intent',
  ];

  /// Generate transaction digest.
  static String getDigestFromBytes(Uint8List bytes) {
    final hash = hashTypedData('TransactionData', bytes);
    return toB58(hash);
  }

  int version = 2;
  String? sender;
  TransactionExpiration? expiration;
  late GasConfig gasData;
  late List<Map<String, dynamic>> inputs;
  late List<Map<dynamic, dynamic>> commands;

  TransactionBlockDataBuilder([TransactionData? clone]) {
    sender = clone?.sender;
    expiration = clone?.expiration;
    gasData = clone?.gasData ?? GasConfig();
    inputs = clone?.inputs ?? [];
    commands = clone?.commands ?? [];
  }

  Uint8List build({
    int? maxSizeBytes,
    String? sender,
    GasConfig? gasConfig,
    TransactionExpiration? expiration,
    bool onlyTransactionKind = false,
  }) {
    final kind = {
      "ProgrammableTransaction": {"inputs": inputs, "commands": commands},
    };

    if (onlyTransactionKind) {
      final options = BcsWriterOptions(maxSize: maxSizeBytes);
      return SuiBcs.TransactionKind.serialize(kind, options: options).toBytes();
    }

    final expirationValue = expiration ?? this.expiration;
    final senderValue = sender ?? this.sender;

    final gasConfigValue = gasData.toJson();
    if (gasConfig != null) {
      gasConfig.toJson().forEach((key, value) {
        if (value != null) {
          gasConfigValue[key] = value;
        }
      });
    }

    if (senderValue == null) {
      throw ArgumentError('Missing transaction sender');
    }

    if (gasConfigValue["budget"] == null) {
      throw ArgumentError('Missing gas budget');
    }

    if (gasConfigValue["payment"] == null) {
      throw ArgumentError('Missing gas payment');
    }

    if (gasConfigValue["price"] == null) {
      throw ArgumentError('Missing gas price');
    }

    final transactionData = {
      "sender": prepareSuiAddress(senderValue),
      "expiration": expirationValue?.toJson() ?? {"None": true},
      "gasData": {
        "payment": gasConfigValue["payment"],
        "owner": prepareSuiAddress(gasData.owner ?? senderValue),
        "price": BigInt.parse(gasConfigValue["price"].toString()),
        "budget": BigInt.parse(gasConfigValue["budget"].toString()),
      },
      "kind": {
        "ProgrammableTransaction": {"inputs": inputs, "commands": commands},
      },
    };

    return SuiBcs.TransactionData.serialize({
      "V1": transactionData,
    }, options: BcsWriterOptions(maxSize: maxSizeBytes)).toBytes();
  }

  dynamic addInput<T>(T type, CallArg arg) {
    final index = inputs.length;
    inputs.add(arg);
    // explicitly typed: inferred dynamic keys fail the gRPC cast.
    return <String, dynamic>{"Input": index, "type": type, "\$kind": 'Input'};
  }

  dynamic getInputUses(int index, Function(dynamic arg, dynamic command) fn) {
    mapArguments((arg, command, _) {
      if (arg["Input"] != null && arg["Input"] == index) {
        fn(arg, command);
      }

      return arg;
    });
  }

  void mapArguments(
    dynamic Function(dynamic arg, dynamic command, int commandIndex) fn,
  ) {
    for (var commandIndex = 0; commandIndex < commands.length; commandIndex++) {
      final command = commands[commandIndex];
      if (command["MoveCall"] != null) {
        command["MoveCall"]["arguments"] = command["MoveCall"]["arguments"]
            .map((arg) => fn(arg, command, commandIndex))
            .toList();
      } else if (command["TransferObjects"] != null) {
        command["TransferObjects"]["objects"] =
            command["TransferObjects"]["objects"]
                .map((arg) => fn(arg, command, commandIndex))
                .toList();
        command["TransferObjects"]["address"] = fn(
          command["TransferObjects"]["address"],
          command,
          commandIndex,
        );
      } else if (command["SplitCoins"] != null) {
        command["SplitCoins"]["coin"] = fn(
          command["SplitCoins"]["coin"],
          command,
          commandIndex,
        );
        command["SplitCoins"]["amounts"] = command["SplitCoins"]["amounts"]
            .map((arg) => fn(arg, command, commandIndex))
            .toList();
      } else if (command["MergeCoins"] != null) {
        command["MergeCoins"]["destination"] = fn(
          command["MergeCoins"]["destination"],
          command,
          commandIndex,
        );
        command["MergeCoins"]["sources"] = command["MergeCoins"]["sources"]
            .map((arg) => fn(arg, command, commandIndex))
            .toList();
      } else if (command["MakeMoveVec"] != null) {
        command["MakeMoveVec"]["elements"] = command["MakeMoveVec"]["elements"]
            .map((arg) => fn(arg, command, commandIndex))
            .toList();
      } else if (command["Upgrade"] != null) {
        command["Upgrade"]["ticket"] = fn(
          command["Upgrade"]["ticket"],
          command,
          commandIndex,
        );
      } else if (command["\$Intent"] != null) {
        final intentInputs = command["\$Intent"]["inputs"] as Map;
        final mapped = <String, dynamic>{};
        intentInputs.forEach((key, value) {
          mapped[key] = value is Iterable
              ? value.map((arg) => fn(arg, command, commandIndex)).toList()
              : fn(value, command, commandIndex);
        });
        command["\$Intent"]["inputs"] = mapped;
      } else if (command["Publish"] != null) {
      } else {
        throw ArgumentError("Unexpected transaction kind: $command");
      }
    }
  }

  /// Replaces the command at [index] with [replacement] (a single command or a
  /// list of commands), remapping `Result`/`NestedResult` references in later
  /// commands so they keep pointing at the right command after the splice.
  ///
  /// [resultIndex] is the argument that references to the replaced command's
  /// result should resolve to. Defaults to [index]; pass a `Result`/`NestedResult`
  /// map to redirect references to a specific command in [replacement].
  void replaceCommand(int index, dynamic replacement, [dynamic resultIndex]) {
    resultIndex ??= index;

    if (replacement is! List) {
      commands[index] = replacement;
      return;
    }

    final sizeDiff = replacement.length - 1;
    commands.replaceRange(index, index + 1, [
      for (final command in replacement) _deepClone(command),
    ]);

    mapArguments((arg, _, commandIndex) {
      if (commandIndex < index + replacement.length) {
        return arg;
      }

      if (resultIndex is! int) {
        if ((arg["\$kind"] == 'Result' && arg["Result"] == index) ||
            (arg["\$kind"] == 'NestedResult' &&
                arg["NestedResult"][0] == index)) {
          if (arg["NestedResult"] == null || arg["NestedResult"][1] == 0) {
            return _deepClone(resultIndex);
          }
          throw ArgumentError(
            'Cannot replace command $index with a specific result type: '
            'NestedResult[$index, ${arg["NestedResult"][1]}] references a nested '
            'element that cannot be mapped to the replacement result',
          );
        }
      }

      switch (arg["\$kind"]) {
        case 'Result':
          var i = arg["Result"] as int;
          if (i == index && resultIndex is int) i = resultIndex;
          if (i > index) i += sizeDiff;
          return {"\$kind": 'Result', "Result": i};
        case 'NestedResult':
          final nested = arg["NestedResult"] as List;
          var i = nested[0] as int;
          if (i == index && resultIndex is int) {
            i = resultIndex;
          } else if (i > index) {
            i += sizeDiff;
          }
          return {
            "\$kind": 'NestedResult',
            "NestedResult": [i, nested[1]],
          };
      }
      return arg;
    });
  }

  /// Fills unset fields from a node-resolved copy; throws on a mismatched input.
  void applyResolvedData(TransactionData resolved) {
    sender ??= resolved.sender;
    expiration ??= resolved.expiration;
    gasData.budget ??= resolved.gasData.budget;
    gasData.owner ??= resolved.gasData.owner;
    gasData.payment ??= resolved.gasData.payment;
    gasData.price ??= resolved.gasData.price;

    final resolvedInputs = resolved.inputs ?? const [];
    for (var i = 0; i < inputs.length; i++) {
      final input = inputs[i];
      if (input['UnresolvedObject'] != null) {
        final original = input['UnresolvedObject'];
        final object = resolvedInputs[i]['Object'];
        final owned = object?['ImmOrOwnedObject'] ?? object?['Receiving'];
        final shared = object?['SharedObject'];
        String? text(dynamic value) => value?.toString();
        bool sameId(dynamic id) =>
            normalizeSuiAddress(original['objectId']) ==
            normalizeSuiAddress(id);

        final matches = owned != null
            ? sameId(owned['objectId']) &&
                  (original['version'] == null ||
                      text(original['version']) == text(owned['version'])) &&
                  (original['digest'] == null ||
                      original['digest'] == owned['digest']) &&
                  // shared-object fields can't resolve to an owned object
                  original['mutable'] == null &&
                  original['initialSharedVersion'] == null
            : shared != null &&
                  sameId(shared['objectId']) &&
                  (original['initialSharedVersion'] == null ||
                      text(original['initialSharedVersion']) ==
                          text(shared['initialSharedVersion'])) &&
                  (original['mutable'] == null ||
                      original['mutable'] == shared['mutable']) &&
                  original['version'] == null &&
                  original['digest'] == null;
        if (!matches) _mismatch(i, resolvedInputs[i]);
        inputs[i] = resolvedInputs[i];
      }
    }
  }

  Never _mismatch(int index, dynamic resolved) => throw StateError(
    'Input $index (${inputs[index]}) does not match its resolved form $resolved',
  );

  String getDigest() {
    final bytes = build(onlyTransactionKind: false);
    return TransactionBlockDataBuilder.getDigestFromBytes(bytes);
  }

  TransactionData snapshot() {
    return TransactionData.fromJson({
      "gasData": gasData.toJson(),
      "inputs": _deepClone(inputs),
      "commands": _deepClone(commands),
      "sender": sender,
      "version": version,
      "expiration": expiration?.toJson(),
    });
  }
}
