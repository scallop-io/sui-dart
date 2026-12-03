import 'dart:convert';
import 'dart:typed_data';

import 'package:sui_dart/grpc/grpc_core_client.dart';
import 'package:sui_dart/grpc/types.dart' show PackageUpgradeErrorDetail;
import 'package:sui_dart/sui.dart';
import 'package:test/test.dart';

void main() {
  test('effects use the upstream state, kind and version spellings', () {
    final effects = GrpcCoreClient.parseEffectsJson({
      'version': 2,
      'status': {'success': true},
      'changedObjects': [
        {
          'objectId': '0x1',
          'inputState': 'INPUT_OBJECT_STATE_UNKNOWN',
          'outputState': 'OUTPUT_OBJECT_STATE_ACCUMULATOR_WRITE',
          'idOperation': 'ID_OPERATION_UNKNOWN',
        },
        {'objectId': '0x2'},
      ],
      'unchangedConsensusObjects': [
        {'kind': 'PER_EPOCH_CONFIG', 'objectId': '0x3'},
        {'kind': 'CANCELED', 'objectId': '0x4', 'version': '5'},
      ],
    });
    final changed = effects.changedObjects!;
    expect(changed[0].inputState, 'Unknown');
    expect(changed[0].outputState, 'AccumulatorWriteV1');
    expect(changed[0].idOperation, 'None');
    expect(changed[1].inputState, isNull);
    final unchanged = effects.unchangedConsensusObjects!;
    expect(unchanged[0].version, isNull);
    expect(unchanged[1].kind, 'Cancelled');
    expect(unchanged[1].version, '5');
  });

  test('enum names newer than the proto read as Unknown', () {
    final effects = GrpcCoreClient.parseEffectsJson({
      'version': 2,
      'status': {'success': true},
      'gasObject': {'objectId': '0x1', 'outputState': 'OUTPUT_FUTURE'},
      'changedObjects': [
        {
          'objectId': '0x1',
          'inputState': 'INPUT_FUTURE',
          'outputState': 'OUTPUT_FUTURE',
          'idOperation': 'FUTURE',
        },
      ],
      'unchangedConsensusObjects': [
        {'kind': 'FUTURE', 'objectId': '0x3'},
      ],
    });
    final changed = effects.changedObjects!.single;
    expect(changed.inputState, 'Unknown');
    expect(changed.outputState, 'Unknown');
    expect(changed.idOperation, 'Unknown');
    expect(effects.gasObject!.outputState, 'Unknown');
    expect(effects.unchangedConsensusObjects!.single.kind, 'Unknown');
  });

  test('error kinds are PascalCase; a bare failure is Unknown', () {
    final failed = GrpcCoreClient.parseEffectsJson({
      'status': {'success': false},
    });
    expect(failed.status!.error!.kind, 'Unknown');
    expect(failed.status!.error!.message, 'Transaction failed');

    final upgrade = GrpcCoreClient.parseEffectsJson({
      'status': {
        'success': false,
        'error': {
          'kind': 'PACKAGE_UPGRADE_ERROR',
          'packageUpgradeError': {
            'kind': 'DIGEST_DOES_NOT_MATCH',
            'packageId': '0x5',
            'digest': 'abc',
          },
        },
      },
    }).status!.error!;
    expect(upgrade.kind, 'PackageUpgradeError');
    final detail = upgrade.detail as PackageUpgradeErrorDetail;
    expect(detail.kind, 'DigestDoesNotMatch');
    expect(detail.digest, 'abc');
  });

  test('signatures decode as atob does', () {
    final bytes = Uint8List.fromList([1, 2, 3, 4]);
    final padded = base64Encode(bytes);
    expect(decodeSignature(padded.replaceAll('=', '')), bytes);
    expect(
      decodeSignature(' ${padded.substring(0, 3)}\n${padded.substring(3)}'),
      bytes,
    );
    expect(decodeSignature('A'), isNull);
    expect(decodeSignature('-_8='), isNull);
    expect(decodeSignature('AQID%3D'), isNull);
  });

  test('empty effects lists are empty, not null', () {
    final effects = GrpcCoreClient.parseEffectsJson({
      'version': 2,
      'status': {'success': true},
    });
    expect(effects.dependencies, isEmpty);
    expect(effects.changedObjects, isEmpty);
    expect(effects.unchangedConsensusObjects, isEmpty);
  });

  test('checkpoint range errors read as upstream', () {
    expect(
      () => validateCheckpointRange(-1, null),
      throwsA(
        isA<ArgumentError>().having(
          (e) => e.message,
          'message',
          'Invalid startCheckpoint "-1": expected a non-negative integer',
        ),
      ),
    );
  });
}
