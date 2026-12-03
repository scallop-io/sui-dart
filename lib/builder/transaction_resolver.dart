import 'dart:convert';
import 'dart:typed_data';

import 'package:fixnum/fixnum.dart';
import 'package:protobuf/well_known_types/google/protobuf/timestamp.pb.dart';
import 'package:sui_dart/grpc/generated/sui/rpc/v2/argument.pb.dart';
import 'package:sui_dart/grpc/generated/sui/rpc/v2/input.pb.dart';
import 'package:sui_dart/grpc/generated/sui/rpc/v2/object.pb.dart'
    as grpc_object;
import 'package:sui_dart/grpc/generated/sui/rpc/v2/object_reference.pb.dart';
import 'package:sui_dart/grpc/generated/sui/rpc/v2/owner.pb.dart';
import 'package:sui_dart/sui.dart';
import 'package:sui_dart/grpc/generated/sui/rpc/v2/transaction.pb.dart'
    as grpc_transaction;
import 'package:sui_dart/grpc/generated/sui/rpc/v2/transaction.pbenum.dart'
    show ExecutionTimeObservation_ExecutionTimeObservationKind;

/// The variant tag of a tagged union. A JSON round-trip drops `$kind`, so fall
/// back to the sole other key.
String? _variantKind(Map<dynamic, dynamic> value) {
  final kind = value['\$kind'];
  if (kind is String) return kind;
  for (final key in value.keys) {
    if (key != '\$kind') return key as String;
  }
  return null;
}

Int64? _int64OrNull(dynamic value) =>
    value == null ? null : Int64.parseRadix(value.toString(), 10);

Timestamp? _grpcTimestampOrNull(dynamic milliseconds) {
  if (milliseconds == null) return null;
  final ms = BigInt.parse(milliseconds.toString());
  final thousand = BigInt.from(1000);
  return Timestamp(
    seconds: Int64.parseRadix((ms ~/ thousand).toString(), 10),
    nanos: (ms % thousand).toInt() * 1000000,
  );
}

Input callArgToGrpcInput(Map<String, dynamic> arg) {
  switch (_variantKind(arg)) {
    case 'Pure':
      return Input(
        kind: Input_InputKind.PURE,
        pure: base64Decode(arg['Pure']['bytes']),
      );
    case 'Object':
      final obj = arg['Object'] as Map<dynamic, dynamic>;
      switch (_variantKind(obj)) {
        case 'ImmOrOwnedObject':
          return Input(
            kind: Input_InputKind.IMMUTABLE_OR_OWNED,
            objectId: obj['ImmOrOwnedObject']['objectId'],
            version: Int64.parseRadix(
              obj['ImmOrOwnedObject']['version'].toString(),
              10,
            ),
            digest: obj['ImmOrOwnedObject']['digest'],
          );

        case 'SharedObject':
          return Input(
            kind: Input_InputKind.SHARED,
            objectId: obj['SharedObject']['objectId'],
            version: Int64.parseRadix(
              obj['SharedObject']['initialSharedVersion'].toString(),
              10,
            ),
            mutable: obj['SharedObject']['mutable'],
            mutability: obj['SharedObject']['mutability'] == 'NonExclusiveWrite'
                ? Input_Mutability.NON_EXCLUSIVE_WRITE
                : null,
          );

        case 'Receiving':
          return Input(
            kind: Input_InputKind.RECEIVING,
            objectId: obj['Receiving']['objectId'],
            version: Int64.parseRadix(
              obj['Receiving']['version'].toString(),
              10,
            ),
            digest: obj['Receiving']['digest'],
          );
      }
      throw Exception("Unknown object kind: $obj");

    case 'UnresolvedObject':
      final u = arg['UnresolvedObject'];
      return Input(
        objectId: u['objectId'],
        version: u['version'] != null
            ? Int64.parseRadix(u['version'].toString(), 10)
            : u['initialSharedVersion'] != null
            ? Int64.parseRadix(u['initialSharedVersion'].toString(), 10)
            : null,
        digest: u['digest'],
        mutable: u['mutable'],
      );
    case 'UnresolvedPure':
      throw ArgumentError(
        'Invalid input: untyped pure values are not supported',
      );
    case 'FundsWithdrawal':
      final withdrawal = arg['FundsWithdrawal'];
      final withdrawFrom = withdrawal['withdrawFrom'] as Map;
      final allowance = withdrawFrom['SenderAllowance'];

      return Input(
        kind: Input_InputKind.FUNDS_WITHDRAWAL,
        fundsWithdrawal: .new(
          amount: _variantKind(withdrawal['reservation']) == 'MaxAmountU64'
              ? Int64.parseRadix(
                  withdrawal['reservation']['MaxAmountU64'].toString(),
                  10,
                )
              : null,
          coinType: _variantKind(withdrawal['typeArg']) == 'Balance'
              ? withdrawal['typeArg']['Balance']
              : null,
          source: switch (_variantKind(withdrawFrom)) {
            'Sender' => .SENDER,
            'Sponsor' => .SPONSOR,
            'SenderAllowance' => .SENDER_ALLOWANCE,
            final kind => throw Exception("Unknown WithdrawFrom kind: $kind"),
          },
          funder: allowance?['funder'],
          allowance: allowance?['allowance'],
        ),
      );
    default:
      throw Exception("Unknown CallArg: $arg");
  }
}

Argument argumentToGrpcArgument(Map<String, dynamic> arg) {
  if (arg['GasCoin'] != null) {
    return Argument()..kind = Argument_ArgumentKind.GAS;
  }
  if (arg['Input'] != null) {
    return Argument()
      ..kind = Argument_ArgumentKind.INPUT
      ..input = arg['Input'];
  }
  if (arg['Result'] != null) {
    return Argument()
      ..kind = Argument_ArgumentKind.RESULT
      ..result = arg['Result'];
  }
  if (arg['NestedResult'] != null) {
    return Argument()
      ..kind = Argument_ArgumentKind.RESULT
      ..result = arg['NestedResult'][0]
      ..subresult = arg['NestedResult'][1];
  }
  throw Exception("Unknown Argument: $arg");
}

grpc_transaction.Command commandToGrpcCommand(Map<dynamic, dynamic> cmd) {
  switch (_variantKind(cmd)) {
    case 'MoveCall':
      return grpc_transaction.Command(
        moveCall: (grpc_transaction.MoveCall(
          package: cmd['MoveCall']['package'],
          module: cmd['MoveCall']['module'],
          function: cmd['MoveCall']['function'],
          // Commands.moveCall stores typeArguments in an untyped list
          // (`List<dynamic>`), so cast here to satisfy proto's
          // `Iterable<String>?` — avoids a runtime type error for move
          // calls that take no type parameters.
          typeArguments: (cmd['MoveCall']['typeArguments'] as List?)
              ?.cast<String>(),
          arguments: toIterableGrpcArguments(cmd['MoveCall']['arguments']),
        )),
      );

    case 'TransferObjects':
      return grpc_transaction.Command(
        transferObjects: grpc_transaction.TransferObjects(
          objects: toIterableGrpcArguments(cmd['TransferObjects']?['objects']),
          address: toIterableGrpcArguments([
            (cmd['TransferObjects']['address']),
          ])[0],
        ),
      );

    case 'SplitCoins':
      return grpc_transaction.Command(
        splitCoins: grpc_transaction.SplitCoins(
          coin: toIterableGrpcArguments([cmd['SplitCoins']['coin']])[0],
          amounts: toIterableGrpcArguments(cmd['SplitCoins']['amounts']),
        ),
      );

    case 'MergeCoins':
      return grpc_transaction.Command(
        mergeCoins: grpc_transaction.MergeCoins(
          coin: toIterableGrpcArguments([cmd['MergeCoins']['destination']])[0],
          coinsToMerge: toIterableGrpcArguments(cmd['MergeCoins']['sources']),
        ),
      );

    case 'Publish':
      return grpc_transaction.Command(
        publish: grpc_transaction.Publish(
          modules: cmd['Publish']['modules']
              .map<Uint8List>((module) => base64Decode(module as String))
              .toList(),
          dependencies: List.from(cmd['Publish']['dependencies'] ?? []),
        ),
      );

    case 'MakeMoveVec':
      return grpc_transaction.Command(
        makeMoveVector: (grpc_transaction.MakeMoveVector(
          elementType: cmd['MakeMoveVec']['type'],
          elements: toIterableGrpcArguments(cmd['MakeMoveVec']['elements']),
        )),
      );

    case 'Upgrade':
      return grpc_transaction.Command(
        upgrade: grpc_transaction.Upgrade(
          // modules are base64-encoded strings in internal format
          modules: cmd['Upgrade']['modules']
              .map<Uint8List>((module) => base64Decode(module as String))
              .toList(),
          dependencies: List.from(cmd['Upgrade']['dependencies'] ?? []),
          package: cmd['Upgrade']['package'],
          ticket: toIterableGrpcArguments([cmd['Upgrade']['ticket']])[0],
        ),
      );

    default:
      throw Exception("Unknown Command kind: $cmd");
  }
}

grpc_transaction.Transaction transactionDataToGrpcTransaction(
  TransactionData data,
) {
  final inputs = data.inputs?.map(callArgToGrpcInput).toList();

  final commands = data.commands?.map(commandToGrpcCommand).toList();

  final tx = grpc_transaction.Transaction(
    version: 1,
    sender: data.sender == null ? null : normalizeSuiAddress(data.sender!),
    kind: grpc_transaction.TransactionKind(
      kind: grpc_transaction.TransactionKind_Kind.PROGRAMMABLE_TRANSACTION,
      programmableTransaction: (grpc_transaction.ProgrammableTransaction()
        ..inputs.addAll(inputs ?? [])
        ..commands.addAll(commands ?? [])),
    ),
    gasPayment: grpc_transaction.GasPayment(
      objects: data.gasData.payment
          ?.map(
            (ref) => ObjectReference()
              ..objectId = normalizeSuiAddress(ref.objectId)
              ..version = Int64.parseRadix(ref.version.toString(), 10)
              ..digest = ref.digest,
          )
          .toList(),
      owner: (data.gasData.owner ?? data.sender) == null
          ? null
          : normalizeSuiAddress((data.gasData.owner ?? data.sender)!),
      price: data.gasData.price != null
          ? Int64.parseRadix(data.gasData.price.toString(), 10)
          : null,
      budget: data.gasData.budget != null
          ? Int64.parseRadix(data.gasData.budget.toString(), 10)
          : null,
    ),
  );

  if (data.expiration != null) {
    final validity = data.expiration!.validity;
    final window = validity ?? data.expiration!.validDuring;
    if (window != null) {
      final allowedProposers = validity?['allowedProposers'];
      tx.expiration = grpc_transaction.TransactionExpiration(
        kind: validity != null ? .VALIDITY : .VALID_DURING,
        minEpoch: _int64OrNull(window['minEpoch']),
        epoch: _int64OrNull(window['maxEpoch']),
        minTimestamp: _grpcTimestampOrNull(window['minTimestamp']),
        maxTimestamp: _grpcTimestampOrNull(window['maxTimestamp']),
        chain: window['chain'] as String,
        nonce: window['nonce'] as int,
        allowedProposers: allowedProposers == null
            ? null
            : grpc_transaction.AllowedProposers(
                epoch: Int64.parseRadix(
                  allowedProposers['epoch'].toString(),
                  10,
                ),
                proposers: SuiBcs.assertAllowedProposersStrictlyIncreasing(
                  allowedProposers['proposers'] as List,
                ).cast<int>(),
              ),
      );
    } else if (data.expiration?.epoch == null) {
      tx.expiration = (grpc_transaction.TransactionExpiration()
        ..kind = grpc_transaction
            .TransactionExpiration_TransactionExpirationKind
            .NONE);
    } else {
      tx.expiration = (grpc_transaction.TransactionExpiration()
        ..kind = grpc_transaction
            .TransactionExpiration_TransactionExpirationKind
            .EPOCH
        ..epoch = Int64.parseRadix(data.expiration!.epoch.toString(), 10));
    }
  }

  return tx;
}

List<Argument> toIterableGrpcArguments(List? args) {
  return (args ?? [])
      .map((e) {
        if (e is TransactionResult) {
          return e.toJson();
        }
        return e;
      })
      .cast<Map<String, dynamic>>()
      .map(argumentToGrpcArgument)
      .toList();
}

/// Ledger data of [tx]: decoded from its BCS, or an `Unknown` kind over the
/// proto header when the BCS holds a kind or input this SDK does not know.
LedgerTransactionData? ledgerTransactionDataFromGrpc(
  grpc_transaction.Transaction tx,
) {
  if (tx.hasBcs()) {
    try {
      return parseTransactionBcs(Uint8List.fromList(tx.bcs.value));
    } catch (_) {
      // map the proto below: only what is unknown reads as `Unknown`
    }
  }
  if (!tx.hasSender()) return null;

  final gas = tx.gasPayment;
  T required<T>(bool has, T value, String name) =>
      has ? value : throw StateError('Transaction data is missing $name');
  final header = (
    sender: normalizeSuiAddress(tx.sender),
    gasData: GasConfig(
      budget: _u64(required(gas.hasBudget(), gas.budget, 'gas budget')),
      price: _u64(required(gas.hasPrice(), gas.price, 'gas price')),
      owner: normalizeSuiAddress(
        required(gas.hasOwner(), gas.owner, 'gas owner'),
      ),
      payment: [
        for (final ref in gas.objects)
          SuiObjectRef(ref.digest, ref.objectId, ref.version.toInt()),
      ],
    ),
    expiration: tx.hasExpiration() ? _grpcExpiration(tx.expiration) : null,
  );

  ({
    List<Map<String, dynamic>> inputs,
    List<Map<dynamic, dynamic>> commands,
    Map<String, dynamic> kind,
  })
  mapped;
  try {
    mapped = _grpcKind(tx.kind, header);
  } catch (_) {
    mapped = (inputs: [], commands: [], kind: unknownTransactionKind);
  }
  return LedgerTransactionData(
    sender: header.sender,
    gasData: header.gasData,
    expiration: header.expiration,
    inputs: mapped.inputs,
    commands: mapped.commands,
    kind: mapped.kind,
  );
}

BigInt _u64(Int64 value) => BigInt.parse(value.toStringUnsigned());

BigInt _ms(Timestamp value) =>
    _u64(value.seconds) * BigInt.from(1000) +
    BigInt.from(value.nanos ~/ 1000000);

T _must<T>(bool has, T value, String name) =>
    has ? value : throw StateError('Transaction data is missing $name');

Map<String, dynamic> _variant(String name, Object? value) => {
  r'$kind': name,
  name: value,
};

({
  List<Map<String, dynamic>> inputs,
  List<Map<dynamic, dynamic>> commands,
  Map<String, dynamic> kind,
})
_grpcKind(
  grpc_transaction.TransactionKind kind,
  ({String sender, GasConfig gasData, TransactionExpiration? expiration})
  header,
) {
  final name = switch (kind.kind) {
    grpc_transaction.TransactionKind_Kind.PROGRAMMABLE_TRANSACTION =>
      'ProgrammableTransaction',
    grpc_transaction.TransactionKind_Kind.PROGRAMMABLE_SYSTEM_TRANSACTION =>
      'ProgrammableSystemTransaction',
    _ => null,
  };
  if (name != null) {
    final programmable = kind.programmableTransaction;
    final restored = TransactionBlockDataBuilder.restore({
      'version': 2,
      'sender': header.sender,
      'gasData': header.gasData.toJson(),
      'inputs': programmable.inputs.map(_grpcInput).toList(),
      'commands': programmable.commands.map(_grpcCommand).toList(),
    }).snapshot();
    final inputs = restored.inputs ?? const [];
    final commands = restored.commands ?? const [];
    return (
      inputs: inputs,
      commands: commands,
      kind: _variant(name, {'inputs': inputs, 'commands': commands}),
    );
  }
  return (inputs: [], commands: [], kind: _grpcSystemKind(kind));
}

Map<String, dynamic> _grpcInput(Input input) {
  Map<String, dynamic> ref(String variant) => _variant(
    'Object',
    _variant(variant, {
      'objectId': input.objectId,
      'version': _u64(
        _must(input.hasVersion(), input.version, 'object version'),
      ),
      'digest': input.digest,
    }),
  );
  switch (input.kind) {
    case Input_InputKind.PURE:
      return _variant('Pure', {'bytes': base64Encode(input.pure)});
    case Input_InputKind.IMMUTABLE_OR_OWNED:
      return ref('ImmOrOwnedObject');
    case Input_InputKind.RECEIVING:
      return ref('Receiving');
    case Input_InputKind.SHARED:
      return _variant(
        'Object',
        _variant('SharedObject', {
          'objectId': input.objectId,
          'initialSharedVersion': _u64(
            _must(input.hasVersion(), input.version, 'initial shared version'),
          ),
          ...switch (input.mutability) {
            Input_Mutability.IMMUTABLE => {'mutable': false},
            Input_Mutability.MUTABLE => {'mutable': true},
            Input_Mutability.NON_EXCLUSIVE_WRITE => {
              'mutable': false,
              'mutability': 'NonExclusiveWrite',
            },
            _ => throw StateError('Unknown shared object mutability'),
          },
        }),
      );
    case Input_InputKind.FUNDS_WITHDRAWAL:
      final withdrawal = input.fundsWithdrawal;
      return _variant('FundsWithdrawal', {
        'reservation': _variant(
          'MaxAmountU64',
          _u64(withdrawal.hasAmount() ? withdrawal.amount : Int64.ZERO),
        ),
        'typeArg': _variant(
          'Balance',
          withdrawal.hasCoinType() ? withdrawal.coinType : '0x2::sui::SUI',
        ),
        'withdrawFrom': switch (withdrawal.source) {
          FundsWithdrawal_Source.SENDER => _variant('Sender', true),
          FundsWithdrawal_Source.SPONSOR => _variant('Sponsor', true),
          FundsWithdrawal_Source.SENDER_ALLOWANCE
              when withdrawal.hasFunder() && withdrawal.hasAllowance() =>
            _variant('SenderAllowance', {
              'funder': withdrawal.funder,
              'allowance': withdrawal.allowance,
            }),
          _ => throw StateError('Unknown withdrawal source'),
        },
      });
    default:
      throw StateError('Unknown input kind ${input.kind}');
  }
}

Map<String, dynamic> _grpcArgument(Argument argument) =>
    switch (argument.kind) {
      Argument_ArgumentKind.GAS => _variant('GasCoin', true),
      Argument_ArgumentKind.INPUT => _variant('Input', argument.input),
      Argument_ArgumentKind.RESULT when argument.hasSubresult() => _variant(
        'NestedResult',
        [argument.result, argument.subresult],
      ),
      Argument_ArgumentKind.RESULT => _variant('Result', argument.result),
      _ => throw StateError('Unknown argument kind ${argument.kind}'),
    };

Map<String, dynamic> _grpcCommand(grpc_transaction.Command command) {
  List<Map<String, dynamic>> args(Iterable<Argument> values) =>
      values.map(_grpcArgument).toList();
  switch (command.whichCommand()) {
    case grpc_transaction.Command_Command.moveCall:
      final call = command.moveCall;
      return _variant('MoveCall', {
        'package': call.package,
        'module': call.module,
        'function': call.function,
        'typeArguments': call.typeArguments.toList(),
        'arguments': args(call.arguments),
      });
    case grpc_transaction.Command_Command.transferObjects:
      return _variant('TransferObjects', {
        'objects': args(command.transferObjects.objects),
        'address': _grpcArgument(command.transferObjects.address),
      });
    case grpc_transaction.Command_Command.splitCoins:
      return _variant('SplitCoins', {
        'coin': _grpcArgument(command.splitCoins.coin),
        'amounts': args(command.splitCoins.amounts),
      });
    case grpc_transaction.Command_Command.mergeCoins:
      return _variant('MergeCoins', {
        'destination': _grpcArgument(command.mergeCoins.coin),
        'sources': args(command.mergeCoins.coinsToMerge),
      });
    case grpc_transaction.Command_Command.publish:
      return _variant('Publish', {
        'modules': command.publish.modules.map(base64Encode).toList(),
        'dependencies': command.publish.dependencies.toList(),
      });
    case grpc_transaction.Command_Command.makeMoveVector:
      final vector = command.makeMoveVector;
      return _variant('MakeMoveVec', {
        'type': vector.hasElementType() ? vector.elementType : null,
        'elements': args(vector.elements),
      });
    case grpc_transaction.Command_Command.upgrade:
      final upgrade = command.upgrade;
      return _variant('Upgrade', {
        'modules': upgrade.modules.map(base64Encode).toList(),
        'dependencies': upgrade.dependencies.toList(),
        'package': upgrade.package,
        'ticket': _grpcArgument(upgrade.ticket),
      });
    default:
      throw StateError('Command is missing');
  }
}

Map<String, dynamic> _grpcSystemKind(grpc_transaction.TransactionKind kind) {
  switch (kind.kind) {
    case grpc_transaction.TransactionKind_Kind.CHANGE_EPOCH:
      return _variant('ChangeEpoch', _grpcChangeEpoch(kind.changeEpoch));
    case grpc_transaction.TransactionKind_Kind.GENESIS:
      return _variant('Genesis', {
        'objects': [
          for (final object in kind.genesis.objects) _grpcGenesisObject(object),
        ],
      });
    case grpc_transaction.TransactionKind_Kind.CONSENSUS_COMMIT_PROLOGUE_V1:
    case grpc_transaction.TransactionKind_Kind.CONSENSUS_COMMIT_PROLOGUE_V2:
    case grpc_transaction.TransactionKind_Kind.CONSENSUS_COMMIT_PROLOGUE_V3:
    case grpc_transaction.TransactionKind_Kind.CONSENSUS_COMMIT_PROLOGUE_V4:
      return _grpcPrologue(kind.kind, kind.consensusCommitPrologue);
    case grpc_transaction.TransactionKind_Kind.AUTHENTICATOR_STATE_UPDATE:
      final update = kind.authenticatorStateUpdate;
      return _variant('AuthenticatorStateUpdate', {
        'epoch': _u64(update.epoch),
        'round': _u64(update.round),
        'newActiveJwks': [
          for (final jwk in update.newActiveJwks)
            {
              'jwkId': {'iss': jwk.id.iss, 'kid': jwk.id.kid},
              'jwk': {
                'kty': jwk.jwk.kty,
                'e': jwk.jwk.e,
                'n': jwk.jwk.n,
                'alg': jwk.jwk.alg,
              },
              'epoch': _u64(jwk.epoch),
            },
        ],
        'authenticatorObjectInitialSharedVersion': _u64(
          update.authenticatorObjectInitialSharedVersion,
        ),
      });
    case grpc_transaction.TransactionKind_Kind.END_OF_EPOCH:
      return _variant('EndOfEpochTransaction', [
        for (final entry in kind.endOfEpoch.transactions)
          // each entry degrades on its own, so one newer operation keeps the
          // rest readable
          () {
            try {
              return _grpcEndOfEpoch(entry);
            } catch (_) {
              return unknownTransactionKind;
            }
          }(),
      ]);
    case grpc_transaction.TransactionKind_Kind.RANDOMNESS_STATE_UPDATE:
      final update = kind.randomnessStateUpdate;
      return _variant('RandomnessStateUpdate', {
        'epoch': _u64(update.epoch),
        'randomnessRound': _u64(update.randomnessRound),
        'randomBytes': Uint8List.fromList(update.randomBytes),
        'randomnessObjectInitialSharedVersion': _u64(
          update.randomnessObjectInitialSharedVersion,
        ),
      });
    default:
      throw StateError('Unknown transaction kind ${kind.kind}');
  }
}

Map<String, dynamic> _grpcChangeEpoch(grpc_transaction.ChangeEpoch change) => {
  'epoch': _u64(change.epoch),
  'protocolVersion': _u64(change.protocolVersion),
  'storageCharge': _u64(change.storageCharge),
  'computationCharge': _u64(change.computationCharge),
  'storageRebate': _u64(change.storageRebate),
  'nonRefundableStorageFee': _u64(change.nonRefundableStorageFee),
  'epochStartTimestampMs': _ms(
    _must(
      change.hasEpochStartTimestamp(),
      change.epochStartTimestamp,
      'epoch start timestamp',
    ),
  ),
  'systemPackages': [
    for (final package in change.systemPackages)
      {
        'version': _u64(package.version),
        'modules': [
          for (final module in package.modules) Uint8List.fromList(module),
        ],
        'dependencies': package.dependencies.map(normalizeSuiAddress).toList(),
      },
  ],
};

Map<String, dynamic> _grpcGenesisObject(grpc_object.Object object) {
  final owner = object.owner;
  final type = _must(object.hasObjectType(), object.objectType, 'object type');
  return {
    'objectId': normalizeSuiAddress(object.objectId),
    'version': object.version.toStringUnsigned(),
    'owner': switch (owner.kind) {
      Owner_OwnerKind.ADDRESS => _variant(
        'AddressOwner',
        normalizeSuiAddress(owner.address),
      ),
      Owner_OwnerKind.OBJECT => _variant(
        'ObjectOwner',
        normalizeSuiAddress(owner.address),
      ),
      Owner_OwnerKind.SHARED => _variant('Shared', {
        'initialSharedVersion': _u64(owner.version),
      }),
      Owner_OwnerKind.IMMUTABLE => _variant('Immutable', true),
      Owner_OwnerKind.CONSENSUS_ADDRESS => _variant('ConsensusAddressOwner', {
        'startVersion': _u64(owner.version),
        'owner': normalizeSuiAddress(owner.address),
      }),
      _ => {r'$kind': 'Unknown'},
    },
    'type': type == 'package' ? type : normalizeStructTagString(type),
  };
}

Map<String, dynamic> _grpcPrologue(
  grpc_transaction.TransactionKind_Kind kind,
  grpc_transaction.ConsensusCommitPrologue prologue,
) {
  final body = <String, dynamic>{
    'epoch': _u64(prologue.epoch),
    'round': _u64(prologue.round),
    'commitTimestampMs': _ms(
      _must(
        prologue.hasCommitTimestamp(),
        prologue.commitTimestamp,
        'commit timestamp',
      ),
    ),
  };
  if (kind ==
      grpc_transaction.TransactionKind_Kind.CONSENSUS_COMMIT_PROLOGUE_V1) {
    return _variant('ConsensusCommitPrologue', body);
  }
  body['consensusCommitDigest'] = _must(
    prologue.hasConsensusCommitDigest(),
    prologue.consensusCommitDigest,
    'consensus commit digest',
  );
  if (kind ==
      grpc_transaction.TransactionKind_Kind.CONSENSUS_COMMIT_PROLOGUE_V2) {
    return _variant('ConsensusCommitPrologueV2', body);
  }
  final assignments = _must(
    prologue.hasConsensusDeterminedVersionAssignments(),
    prologue.consensusDeterminedVersionAssignments,
    'consensus determined version assignments',
  );
  final v2 = switch (assignments.version) {
    1 => false,
    2 => true,
    final version => throw StateError(
      'Unknown version assignments version $version',
    ),
  };
  body['subDagIndex'] = prologue.hasSubDagIndex()
      ? _u64(prologue.subDagIndex)
      : null;
  body['consensusDeterminedVersionAssignments'] = _variant(
    v2 ? 'CancelledTransactionsV2' : 'CancelledTransactions',
    [
      for (final canceled in assignments.canceledTransactions)
        {
          'digest': canceled.digest,
          'assignments': [
            for (final assignment in canceled.versionAssignments)
              {
                'objectId': normalizeSuiAddress(assignment.objectId),
                if (v2) 'startVersion': _u64(assignment.startVersion),
                'version': _u64(assignment.version),
              },
          ],
        },
    ],
  );
  if (kind ==
      grpc_transaction.TransactionKind_Kind.CONSENSUS_COMMIT_PROLOGUE_V3) {
    return _variant('ConsensusCommitPrologueV3', body);
  }
  body['additionalStateDigest'] = _must(
    prologue.hasAdditionalStateDigest(),
    prologue.additionalStateDigest,
    'additional state digest',
  );
  return _variant('ConsensusCommitPrologueV4', body);
}

Map<String, dynamic> _grpcEndOfEpoch(
  grpc_transaction.EndOfEpochTransactionKind entry,
) {
  return switch (entry.kind) {
    grpc_transaction.EndOfEpochTransactionKind_Kind.CHANGE_EPOCH => _variant(
      'ChangeEpoch',
      _grpcChangeEpoch(entry.changeEpoch),
    ),
    grpc_transaction
        .EndOfEpochTransactionKind_Kind
        .AUTHENTICATOR_STATE_CREATE =>
      _variant('AuthenticatorStateCreate', true),
    grpc_transaction
        .EndOfEpochTransactionKind_Kind
        .AUTHENTICATOR_STATE_EXPIRE =>
      _variant('AuthenticatorStateExpire', {
        'minEpoch': _u64(entry.authenticatorStateExpire.minEpoch),
        'authenticatorObjectInitialSharedVersion': _u64(
          entry
              .authenticatorStateExpire
              .authenticatorObjectInitialSharedVersion,
        ),
      }),
    grpc_transaction.EndOfEpochTransactionKind_Kind.RANDOMNESS_STATE_CREATE =>
      _variant('RandomnessStateCreate', true),
    grpc_transaction.EndOfEpochTransactionKind_Kind.DENY_LIST_STATE_CREATE =>
      _variant('DenyListStateCreate', true),
    grpc_transaction.EndOfEpochTransactionKind_Kind.BRIDGE_STATE_CREATE =>
      _variant('BridgeStateCreate', {
        'chainId': _must(
          entry.hasBridgeChainId(),
          entry.bridgeChainId,
          'bridgeChainId',
        ),
      }),
    grpc_transaction.EndOfEpochTransactionKind_Kind.BRIDGE_COMMITTEE_INIT =>
      _variant(
        'BridgeCommitteeInit',
        _u64(
          _must(
            entry.hasBridgeObjectVersion(),
            entry.bridgeObjectVersion,
            'bridgeObjectVersion',
          ),
        ),
      ),
    grpc_transaction
        .EndOfEpochTransactionKind_Kind
        .STORE_EXECUTION_TIME_OBSERVATIONS =>
      _variant(
        'StoreExecutionTimeObservations',
        _grpcObservations(entry.executionTimeObservations),
      ),
    grpc_transaction.EndOfEpochTransactionKind_Kind.ACCUMULATOR_ROOT_CREATE =>
      _variant('AccumulatorRootCreate', true),
    grpc_transaction.EndOfEpochTransactionKind_Kind.COIN_REGISTRY_CREATE =>
      _variant('CoinRegistryCreate', true),
    grpc_transaction.EndOfEpochTransactionKind_Kind.DISPLAY_REGISTRY_CREATE =>
      _variant('DisplayRegistryCreate', true),
    grpc_transaction
        .EndOfEpochTransactionKind_Kind
        .ADDRESS_ALIAS_STATE_CREATE =>
      _variant('AddressAliasStateCreate', true),
    grpc_transaction
        .EndOfEpochTransactionKind_Kind
        .WRITE_ACCUMULATOR_STORAGE_COST =>
      _variant('WriteAccumulatorStorageCost', {
        'storageCost': _u64(
          _must(entry.hasStorageCost(), entry.storageCost, 'storageCost'),
        ),
      }),
    grpc_transaction
        .EndOfEpochTransactionKind_Kind
        .FORWARDING_ADDRESS_REGISTRY_CREATE =>
      _variant('ForwardingAddressRegistryCreate', true),
    _ => throw StateError(
      'Unknown end-of-epoch transaction kind ${entry.kind}',
    ),
  };
}

Map<String, dynamic> _grpcObservations(
  grpc_transaction.ExecutionTimeObservations observations,
) {
  if (observations.version != 1) {
    throw StateError('Unknown execution time observations version');
  }
  return _variant('V1', [
    for (final observation in observations.observations)
      {
        'key': switch (observation.kind) {
          ExecutionTimeObservation_ExecutionTimeObservationKind
              .MOVE_ENTRY_POINT =>
            _variant('MoveEntryPoint', {
              'package': normalizeSuiAddress(
                observation.moveEntryPoint.package,
              ),
              'module': observation.moveEntryPoint.module,
              'function': observation.moveEntryPoint.function,
              'typeArguments': observation.moveEntryPoint.typeArguments
                  .toList(),
            }),
          ExecutionTimeObservation_ExecutionTimeObservationKind
              .TRANSFER_OBJECTS =>
            _variant('TransferObjects', true),
          ExecutionTimeObservation_ExecutionTimeObservationKind.SPLIT_COINS =>
            _variant('SplitCoins', true),
          ExecutionTimeObservation_ExecutionTimeObservationKind.MERGE_COINS =>
            _variant('MergeCoins', true),
          ExecutionTimeObservation_ExecutionTimeObservationKind.PUBLISH =>
            _variant('Publish', true),
          ExecutionTimeObservation_ExecutionTimeObservationKind
              .MAKE_MOVE_VECTOR =>
            _variant('MakeMoveVec', true),
          ExecutionTimeObservation_ExecutionTimeObservationKind.UPGRADE =>
            _variant('Upgrade', true),
          _ => throw StateError('Unknown execution time observation kind'),
        },
        'observations': [
          for (final validator in observation.validatorObservations)
            {
              'validator': Uint8List.fromList(validator.validator),
              'duration': {
                'secs': _u64(validator.duration.seconds),
                'nanos': validator.duration.nanos,
              },
            },
        ],
      },
  ]);
}

TransactionExpiration? _grpcExpiration(
  grpc_transaction.TransactionExpiration expiration,
) {
  BigInt? ms(bool has, Timestamp value) => has ? _ms(value) : null;
  final window = {
    'minEpoch': expiration.hasMinEpoch() ? _u64(expiration.minEpoch) : null,
    'maxEpoch': expiration.hasEpoch() ? _u64(expiration.epoch) : null,
    'minTimestamp': ms(expiration.hasMinTimestamp(), expiration.minTimestamp),
    'maxTimestamp': ms(expiration.hasMaxTimestamp(), expiration.maxTimestamp),
    'chain': expiration.chain,
    'nonce': expiration.nonce,
  };
  return switch (expiration.kind) {
    .NONE => TransactionExpiration(),
    .EPOCH => TransactionExpiration(epoch: _u64(expiration.epoch)),
    .VALID_DURING => TransactionExpiration(validDuring: window),
    .VALIDITY => TransactionExpiration(
      validity: {
        ...window,
        'allowedProposers': expiration.hasAllowedProposers()
            ? {
                'epoch': _u64(expiration.allowedProposers.epoch),
                'proposers': SuiBcs.assertAllowedProposersNotEmpty(
                  expiration.allowedProposers.proposers.toList(),
                ),
              }
            : null,
      },
    ),
    // reads only: a kind this SDK does not know is left out
    _ => null,
  };
}
