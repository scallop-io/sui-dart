import 'dart:convert';
import 'dart:typed_data';

import 'package:bcs_dart/bcs.dart';
import 'package:fixnum/fixnum.dart';
import 'package:sui_dart/grpc/generated/sui/rpc/v2/argument.pb.dart';
import 'package:sui_dart/grpc/generated/sui/rpc/v2/bcs.pb.dart' as grpc_bcs;
import 'package:sui_dart/grpc/generated/sui/rpc/v2/input.pb.dart';
import 'package:sui_dart/grpc/generated/sui/rpc/v2/transaction.pb.dart' as grpc;
import 'package:sui_dart/sui.dart';
import 'package:test/test.dart';

final _digest = toB58(Uint8List(32));
final _zero = normalizeSuiAddress('0x0');

Uint8List _systemTransaction(Map<String, dynamic> kind) =>
    SuiBcs.TransactionData.serialize({
      'V1': {
        'kind': kind,
        'sender': _zero,
        'gasData': {'payment': [], 'owner': _zero, 'price': 1, 'budget': 0},
        'expiration': {'None': true},
      },
    }).toBytes();

void main() {
  group('parseTransactionBcs', () {
    test('decodes a programmable transaction', () async {
      final tx = Transaction()
        ..setSender('0x5')
        ..setGasPrice(BigInt.one)
        ..setGasBudget(BigInt.from(1000))
        ..setGasPayment([SuiObjectRef(_digest, '0x9', 1)])
        ..moveCall('0x2::m::f', arguments: [Uint8List(1)]);
      final data = parseTransactionBcs(await tx.build());

      expect(data.kind[r'$kind'], 'ProgrammableTransaction');
      expect(data.sender, normalizeSuiAddress('0x5'));
      expect(data.commands, hasLength(1));
      expect(data.kind['ProgrammableTransaction']['commands'], data.commands);
    });

    test('decodes every system kind', () {
      final prologue = parseTransactionBcs(
        _systemTransaction({
          'ConsensusCommitPrologue': {
            'epoch': 1,
            'round': 2,
            'commitTimestampMs': 3,
          },
        }),
      );
      expect(prologue.kind[r'$kind'], 'ConsensusCommitPrologue');
      expect(prologue.inputs, isEmpty);
      expect(prologue.commands, isEmpty);

      final digest = toB58(Uint8List.fromList(List.generate(32, (i) => i + 1)));
      final endOfEpoch = parseTransactionBcs(
        _systemTransaction({
          'EndOfEpochTransaction': [
            {'BridgeStateCreate': digest},
            {
              'ChangeEpoch': {
                'epoch': 1,
                'protocolVersion': 2,
                'storageCharge': 0,
                'computationCharge': 0,
                'storageRebate': 0,
                'nonRefundableStorageFee': 0,
                'epochStartTimestampMs': 0,
                'systemPackages': [
                  {
                    'version': 1,
                    'modules': [
                      [1],
                    ],
                    'dependencies': ['0x2'],
                  },
                ],
              },
            },
          ],
        }),
      );
      final entries = endOfEpoch.kind['EndOfEpochTransaction'] as List;
      expect(entries[0]['BridgeStateCreate'], {'chainId': '01020304'});
      expect(entries[1]['ChangeEpoch']['systemPackages'][0]['dependencies'], [
        normalizeSuiAddress('0x2'),
      ]);
    });

    test('the deprecated alias decodes the same', () {
      final bytes = _systemTransaction({
        'ConsensusCommitPrologue': {
          'epoch': 1,
          'round': 2,
          'commitTimestampMs': 3,
        },
      });
      // ignore: deprecated_member_use_from_same_package
      expect(
        parseTransactionDataBcs(bytes).kind,
        parseTransactionBcs(bytes).kind,
      );
    });
  });

  test('undecodable transaction data reads as an Unknown kind', () {
    final data = ledgerTransactionDataFromGrpc(
      grpc.Transaction(
        bcs: grpc_bcs.Bcs(value: [0, 99]),
        sender: '0x5',
        gasPayment: grpc.GasPayment(
          owner: '0x5',
          price: Int64(1),
          budget: Int64(10),
        ),
        expiration: grpc.TransactionExpiration(
          kind: grpc.TransactionExpiration_TransactionExpirationKind.EPOCH,
          epoch: Int64(7),
        ),
      ),
    )!;
    expect(data.kind, unknownTransactionKind);
    expect(data.sender, normalizeSuiAddress('0x5'));
    expect(data.gasData.budget, BigInt.from(10));
    expect(data.expiration!.epoch, BigInt.from(7));
    expect(data.commands, isEmpty);
  });

  group('a proto with one unknown piece keeps the rest', () {
    grpc.Transaction header(grpc.TransactionKind kind) => grpc.Transaction(
      bcs: grpc_bcs.Bcs(value: [0, 99]),
      sender: '0x5',
      gasPayment: grpc.GasPayment(
        owner: '0x5',
        price: Int64(1),
        budget: Int64(10),
      ),
      // a kind this SDK does not know reads as no expiration
      expiration: grpc.TransactionExpiration(
        kind: grpc
            .TransactionExpiration_TransactionExpirationKind
            .TRANSACTION_EXPIRATION_KIND_UNKNOWN,
      ),
      kind: kind,
    );

    test('a programmable transaction keeps its inputs and commands', () {
      final data = ledgerTransactionDataFromGrpc(
        header(
          grpc.TransactionKind(
            kind: grpc.TransactionKind_Kind.PROGRAMMABLE_TRANSACTION,
            programmableTransaction: grpc.ProgrammableTransaction(
              inputs: [
                Input(kind: Input_InputKind.PURE, pure: [7]),
                Input(
                  kind: Input_InputKind.IMMUTABLE_OR_OWNED,
                  objectId: '0x5',
                  version: Int64(9),
                  digest: 'd',
                ),
              ],
              commands: [
                grpc.Command(
                  moveCall: grpc.MoveCall(
                    package: '0x2',
                    module: 'm',
                    function: 'f',
                    arguments: [
                      Argument(kind: Argument_ArgumentKind.INPUT, input: 0),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      )!;
      expect(data.kind[r'$kind'], 'ProgrammableTransaction');
      expect(data.inputs, hasLength(2));
      // numbers have the type the BCS path gives
      expect(
        data.inputs![1]['Object']['ImmOrOwnedObject']['version'],
        BigInt.from(9),
      );
      expect(data.commands!.single['MoveCall']['function'], 'f');
      expect(data.expiration, isNull);
    });

    test('an unknown end-of-epoch entry reads as Unknown alone', () {
      final data = ledgerTransactionDataFromGrpc(
        header(
          grpc.TransactionKind(
            kind: grpc.TransactionKind_Kind.END_OF_EPOCH,
            endOfEpoch: grpc.EndOfEpochTransaction(
              transactions: [
                grpc.EndOfEpochTransactionKind(
                  kind: grpc
                      .EndOfEpochTransactionKind_Kind
                      .AUTHENTICATOR_STATE_CREATE,
                ),
                grpc.EndOfEpochTransactionKind(
                  kind: grpc.EndOfEpochTransactionKind_Kind.FREEZE_LIST_CREATE,
                ),
              ],
            ),
          ),
        ),
      )!;
      expect(data.kind['EndOfEpochTransaction'], [
        {
          r'$kind': 'AuthenticatorStateCreate',
          'AuthenticatorStateCreate': true,
        },
        unknownTransactionKind,
      ]);
    });
  });

  test('a NonExclusiveWrite shared input keeps its mutability on gRPC', () {
    final input = callArgToGrpcInput({
      'Object': {
        'SharedObject': {
          'objectId': normalizeSuiAddress('0x6'),
          'initialSharedVersion': '1',
          'mutable': false,
          'mutability': 'NonExclusiveWrite',
        },
      },
    });
    expect(input.mutability, Input_Mutability.NON_EXCLUSIVE_WRITE);
  });

  group('restore checks JSON as upstream does', () {
    Map<String, dynamic> json({
      List<Object?> inputs = const [],
      List<Object?> commands = const [],
      Object? expiration,
    }) => {
      'version': 2,
      'sender': '0x1',
      'expiration': expiration,
      'gasData': {
        'budget': null,
        'price': null,
        'owner': null,
        'payment': null,
      },
      'inputs': inputs,
      'commands': commands,
    };
    Map<String, dynamic> shared(Map<String, dynamic> fields) => {
      'Object': {
        'SharedObject': {
          'objectId': normalizeSuiAddress('0x6'),
          'initialSharedVersion': '1',
          ...fields,
        },
      },
    };

    test('rejects bad shared inputs, Validity and unknown variants', () {
      for (final bad in [
        json(inputs: [shared({})]),
        json(
          inputs: [
            shared({'mutable': null}),
          ],
        ),
        json(
          inputs: [
            shared({'mutable': true, 'mutability': 'Weird'}),
          ],
        ),
        json(
          inputs: [
            {'Brand': {}},
          ],
        ),
        json(
          commands: [
            {'Teleport': {}},
          ],
        ),
        json(
          commands: [
            {
              'MergeCoins': {
                'destination': {'Gas': true},
                'sources': [],
              },
            },
          ],
        ),
        json(expiration: {'Epoch': -1}),
        json(expiration: {'Epoch': '18446744073709551616'}),
      ]) {
        expect(
          () => Transaction.from(jsonEncode(bad)),
          throwsArgumentError,
          reason: jsonEncode(bad),
        );
      }
      Transaction.from(
        jsonEncode(
          json(
            inputs: [
              shared({'mutable': true}),
            ],
          ),
        ),
      );
      // JSON from 0.14.1 has no allowedProposers key
      Transaction.from(
        jsonEncode(
          json(
            expiration: {
              'Validity': {
                'minEpoch': null,
                'maxEpoch': null,
                'minTimestamp': null,
                'maxTimestamp': null,
                'chain': '11111111111111111111111111111111',
                'nonce': 0,
              },
            },
          ),
        ),
      );
      final epoch = Transaction()..setExpiration(5);
      expect(jsonEncode(epoch.getData().toJson()), contains('"Epoch":"5"'));
    });

    test('an Epoch above 2^63-1 reads; kinds and expirations keep \$kind', () {
      final big = BigInt.parse('18446744073709551615');
      final tx = Transaction.from(
        jsonEncode(json(expiration: {'Epoch': big.toString()})),
      );
      expect(tx.getData().expiration!.epoch, big);
      expect(tx.getData().expiration!.toJson()[r'$kind'], 'Epoch');

      final data = parseTransactionBcs(
        _systemTransaction({
          'ConsensusCommitPrologue': {
            'epoch': 1,
            'round': 2,
            'commitTimestampMs': 3,
          },
        }),
      );
      expect(data.toJson()['kind'][r'$kind'], 'ConsensusCommitPrologue');
      expect(data.toJson()['expiration'], {r'$kind': 'None', 'None': true});
    });
  });

  group('BCS field names follow upstream', () {
    test('named structs keep the encoded bytes', () {
      final owner = {'AddressOwner': '0x5'};
      final exist = SuiEffects.ObjectIn.serialize({
        'Exist': {'version': 3, 'digest': _digest, 'owner': owner},
      }).toBytes();
      expect(exist, [
        1,
        ...Bcs.u64().serialize(3).toBytes(),
        ...SuiBcs.ObjectDigest.serialize(_digest).toBytes(),
        ...SuiBcs.Owner.serialize(owner).toBytes(),
      ]);

      final bytes = _systemTransaction({
        'AuthenticatorStateUpdate': {
          'epoch': 1,
          'round': 2,
          'newActiveJwks': [],
          'authenticatorObjectInitialSharedVersion': 9,
        },
      });
      expect(
        parseTransactionBcs(
          bytes,
        ).kind['AuthenticatorStateUpdate']['authenticatorObjectInitialSharedVersion'],
        BigInt.from(9),
      );
    });

    test('multisig uses camelCase and keeps the old names as aliases', () {
      final kp1 = Ed25519Keypair();
      final kp2 = Ed25519Keypair();
      final pk = MultiSigPublicKey.fromPublicKeys(
        threshold: 1,
        publicKeys: [
          PublicKeyWeight(1, kp1.getPublicKey()),
          PublicKeyWeight(1, kp2.getPublicKey()),
        ],
      );
      final sig = MultiSigSigner(pk, [
        kp1,
      ]).signTransaction(Uint8List.fromList([1, 2, 3])).signature;

      final json = parseSerializedSignature(sig).multisig!.toJson();
      expect(json['multisigPk']['pkMap'], hasLength(2));
      expect(json['multisig_pk']['pk_map'], hasLength(2));
      expect(
        SuiBcs.MultiSig.parse(
          fromB64(sig).sublist(1),
        )['multisigPk']['threshold'],
        1,
      );
    });
  });
}
