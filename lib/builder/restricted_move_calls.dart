// ignore_for_file: constant_identifier_names
import 'package:sui_dart/builder/transaction_block_data.dart'
    show TransactionData;
import 'package:sui_dart/types/common.dart';

/// Move calls a transaction can't make unless the client or build call sets
/// `restrictedMoveCalls`.
const DEFAULT_RESTRICTED_MOVE_CALLS = ['0x2::address_alias'];

class RestrictedMoveCall {
  /// Index of the MoveCall command in the transaction.
  final int index;

  /// `pkg::module::function`, with a normalized package address.
  final String target;

  /// The first `restrictedMoveCalls` entry that matched the call.
  final String matchedBy;

  const RestrictedMoveCall({
    required this.index,
    required this.target,
    required this.matchedBy,
  });
}

String _normalizeEntry(String entry) {
  final [pkg, ...path] = entry.split('::');
  if (pkg.isEmpty ||
      // normalizeSuiAddress pads these to the zero address
      pkg.toLowerCase() == '0x' ||
      !isValidSuiAddress(normalizeSuiAddress(pkg)) ||
      path.length > 2 ||
      !path.every(isValidMoveIdentifier)) {
    throw ArgumentError(
      'Invalid restrictedMoveCalls entry "$entry": expected "package", '
      '"package::module" or "package::module::function"',
    );
  }
  return [normalizeSuiAddress(pkg), ...path].join('::');
}

/// Throws if an entry isn't `package`, `package::module` or
/// `package::module::function`.
void validateRestrictedMoveCalls(List<String> restrictedMoveCalls) {
  restrictedMoveCalls.forEach(_normalizeEntry);
}

/// MoveCall commands in [data] matching any of [restrictedMoveCalls]. Throws
/// if an entry is malformed.
List<RestrictedMoveCall> findRestrictedMoveCalls(
  TransactionData data, [
  List<String> restrictedMoveCalls = DEFAULT_RESTRICTED_MOVE_CALLS,
]) {
  final entries = [
    for (final entry in restrictedMoveCalls) (entry, _normalizeEntry(entry)),
  ];
  final commands = data.commands ?? const [];
  final result = <RestrictedMoveCall>[];
  for (var i = 0; i < commands.length; i++) {
    final call = commands[i]['MoveCall'];
    if (call == null) continue;
    final target =
        '${normalizeSuiAddress(call['package'])}::${call['module']}::${call['function']}';
    // `::` keeps `0x2::address_alias` from matching `0x2::address_alias_x`
    for (final (entry, prefix) in entries) {
      if (target == prefix || target.startsWith('$prefix::')) {
        result.add(
          RestrictedMoveCall(index: i, target: target, matchedBy: entry),
        );
        break;
      }
    }
  }
  return result;
}

void assertNoRestrictedMoveCalls(
  TransactionData data,
  List<String>? restrictedMoveCalls,
) {
  final calls = findRestrictedMoveCalls(
    data,
    restrictedMoveCalls ?? DEFAULT_RESTRICTED_MOVE_CALLS,
  );
  if (calls.isEmpty) return;

  final list = calls
      .map(
        (call) =>
            'command ${call.index} calls ${call.target} '
            '(restricted by "${call.matchedBy}")',
      )
      .join(', ');
  throw StateError(
    'Transaction has restricted Move calls: $list. To allow them, set '
    '`restrictedMoveCalls` on the client or in `build()`/`toJson()` options '
    '(`[]` allows all).',
  );
}
