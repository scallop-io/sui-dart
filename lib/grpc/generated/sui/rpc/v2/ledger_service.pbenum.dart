// This is a generated file - do not edit.
//
// Generated from sui/rpc/v2/ledger_service.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

/// How the object was removed.
class ObjectRemoval_Kind extends $pb.ProtobufEnum {
  static const ObjectRemoval_Kind KIND_UNKNOWN =
      ObjectRemoval_Kind._(0, _omitEnumNames ? '' : 'KIND_UNKNOWN');

  /// The object was deleted. An object with the same ID can be created again
  /// at a higher version, as a dynamic field is when a field with the same
  /// name is added again. A transaction that unwraps and deletes an object
  /// also shows as `DELETED`.
  static const ObjectRemoval_Kind DELETED =
      ObjectRemoval_Kind._(1, _omitEnumNames ? '' : 'DELETED');

  /// The object was wrapped in another object. It can later be unwrapped at
  /// a higher version.
  static const ObjectRemoval_Kind WRAPPED =
      ObjectRemoval_Kind._(2, _omitEnumNames ? '' : 'WRAPPED');

  static const $core.List<ObjectRemoval_Kind> values = <ObjectRemoval_Kind>[
    KIND_UNKNOWN,
    DELETED,
    WRAPPED,
  ];

  static final $core.List<ObjectRemoval_Kind?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static ObjectRemoval_Kind? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ObjectRemoval_Kind._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
