import 'dart:typed_data';

import 'package:sui_dart/grpc/types.dart';
import 'package:sui_dart/sui.dart' hide ObjectData;
import 'package:test/test.dart';

/// Answers every object lookup with one `Field` object.
class _Objects implements SuiCoreClient {
  _Objects(this.type, this.content);

  final String type;
  final Uint8List content;
  List<String>? asked;

  @override
  List<String> get restrictedMoveCalls => DEFAULT_RESTRICTED_MOVE_CALLS;

  @override
  Future<List<ObjectResult>> getObjects(
    List<String> objectIds, {
    ObjectIncludeOptions? include,
  }) async {
    asked = objectIds;
    return [
      ObjectSuccess(
        ObjectData(
          objectId: objectIds.single,
          version: '3',
          digest: 'D',
          owner: const ImmutableOwner(),
          type: type,
          content: content,
          previousTransaction: 'T',
        ),
      ),
    ];
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  final uid = Uint8List(32);
  final name = DynamicFieldName(type: 'u64', bcs: Uint8List(8));

  test('getDynamicField reads a plain field', () async {
    final client = _Objects(
      '0x2::dynamic_field::Field<u64,bool>',
      Uint8List.fromList([...uid, ...name.bcs!, 1]),
    );
    final field = await client.getDynamicField('0xabc', name);
    expect(field.kind, 'DynamicField');
    expect(field.valueType, 'bool');
    expect(field.value!.bcs, [1]);
    expect(field.childId, isNull);
    expect(field.version, '3');
    expect(client.asked!.single, field.fieldId);
  });

  test('getDynamicField reads a dynamic object field as its child id', () async {
    final child = '0x${'cd' * 32}';
    final client = _Objects(
      '0x2::dynamic_field::Field<0x2::dynamic_object_field::Wrapper<u64>,0x2::object::ID>',
      Uint8List.fromList([
        ...uid,
        ...name.bcs!,
        ...SuiBcs.Address.serialize(child).toBytes(),
      ]),
    );
    final field = await client.getDynamicField('0xabc', name);
    expect(field.kind, 'DynamicObject');
    expect(field.childId, child);
    expect(
      field.name.type,
      normalizeStructTagString('0x2::dynamic_object_field::Wrapper<u64>'),
    );
    expect(field.valueType, normalizeStructTagString('0x2::object::ID'));
  });
}
