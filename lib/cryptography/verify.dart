import 'dart:convert';
import 'dart:typed_data';

import 'package:sui_dart/core/sui_core_client.dart';
import 'package:sui_dart/cryptography/keypair.dart';
import 'package:sui_dart/cryptography/signature.dart';
import 'package:sui_dart/multisig/multsig_publickey.dart';
import 'package:sui_dart/types/common.dart' show normalizeSuiAddress;
import 'package:sui_dart/zklogin/publickey.dart';

/// Reconstruct the [PublicKey] from a serialized (base64) signature, dispatching
/// on its embedded scheme flag.
PublicKey _publicKeyFromSignature(String signature) {
  final parsed = parseSerializedSignature(signature);
  switch (parsed.signatureScheme) {
    case SignatureScheme.MultiSig:
      return MultiSigPublicKey(parsed.multisig!.multisigPK);
    case SignatureScheme.ZkLogin:
      final zk = parsed.zkLogin!;
      return toZkLoginPublicIdentifier(
        zk["addressSeed"],
        zk["iss"],
        legacyAddress: false,
      );
    default:
      return parsed.pubKey!;
  }
}

/// Decode a flag-prefixed public key (base64 or raw bytes); inverse of
/// [PublicKey.toSuiPublicKey].
PublicKey publicKeyFromSuiBytes(dynamic publicKey, {String? address}) {
  final bytes = publicKey is String
      ? base64Decode(publicKey)
      : publicKey as Uint8List;
  final scheme = SIGNATURE_SCHEME_TO_FLAG.flagToScheme(bytes[0]);
  return publicKeyFromRawBytes(
    scheme.name,
    Uint8List.sublistView(bytes, 1),
    address: address,
  );
}

/// Whether [signature] is valid over [bytes], verified locally, and from
/// [address] if given. Throws for zkLogin signatures, which need a node.
bool isValidSignature(Uint8List bytes, String signature, {String? address}) =>
    _offline(bytes, signature, _Scope.raw, address).publicKey != null;

/// Verifies [signature] over [bytes] locally and returns the signer's key.
/// Throws if invalid, not from [address], or a zkLogin signature.
PublicKey verifySignature(
  Uint8List bytes,
  String signature, {
  String? address,
}) => _expectValid(_offline(bytes, signature, _Scope.raw, address));

/// [message] is a `Uint8List` or a UTF-8 `String`. False for an invalid
/// signature or a signer not authorized for [address].
Future<bool> isValidPersonalMessageSignature(
  Object message,
  String signature, {
  SuiCoreClient? client,
  bool offline = false,
  String? address,
  bool checkAddressAliases = true,
}) async =>
    (await _check(
      _messageBytes(message),
      signature,
      _Scope.personalMessage,
      client: client,
      offline: offline,
      address: address,
      checkAddressAliases: checkAddressAliases,
    )).publicKey !=
    null;

Future<bool> isValidTransactionSignature(
  Uint8List transaction,
  String signature, {
  SuiCoreClient? client,
  bool offline = false,
  String? address,
  bool checkAddressAliases = true,
}) async =>
    (await _check(
      transaction,
      signature,
      _Scope.transactionData,
      client: client,
      offline: offline,
      address: address,
      checkAddressAliases: checkAddressAliases,
    )).publicKey !=
    null;

/// With [client], the node verifies and accepts [address] or its aliases.
/// With [offline], it verifies locally and throws for zkLogin signatures.
/// Without either it verifies offline and warns once. The key may belong to
/// an alias, so use [address] as the account identity.
Future<PublicKey> verifyPersonalMessageSignature(
  Object message,
  String signature, {
  SuiCoreClient? client,
  bool offline = false,
  String? address,
  bool checkAddressAliases = true,
}) async => _expectValid(
  await _check(
    _messageBytes(message),
    signature,
    _Scope.personalMessage,
    client: client,
    offline: offline,
    address: address,
    checkAddressAliases: checkAddressAliases,
  ),
);

Future<PublicKey> verifyTransactionSignature(
  Uint8List transaction,
  String signature, {
  SuiCoreClient? client,
  bool offline = false,
  String? address,
  bool checkAddressAliases = true,
}) async => _expectValid(
  await _check(
    transaction,
    signature,
    _Scope.transactionData,
    client: client,
    offline: offline,
    address: address,
    checkAddressAliases: checkAddressAliases,
  ),
);

enum _Scope {
  personalMessage('message'),
  transactionData('Transaction'),
  raw('data');

  const _Scope(this.label);
  final String label;
}

Uint8List _messageBytes(Object message) => switch (message) {
  final Uint8List bytes => bytes,
  final String text => utf8.encode(text),
  _ => throw ArgumentError.value(message, 'message', 'expected bytes or text'),
};

PublicKey _expectValid(({PublicKey? publicKey, String? error}) result) =>
    result.publicKey ?? (throw ArgumentError(result.error));

bool _warnedNoClient = false;

Future<({PublicKey? publicKey, String? error})> _check(
  Uint8List bytes,
  String signature,
  _Scope scope, {
  required SuiCoreClient? client,
  required bool offline,
  required String? address,
  required bool checkAddressAliases,
}) async {
  if (!offline && client == null) {
    if (!_warnedNoClient) {
      _warnedNoClient = true;
      print(
        'sui_dart verify: no client given, verifying offline. Pass a client '
        'to check address aliases and zkLogin signatures, or `offline: true` '
        'to silence this warning.',
      );
    }
    offline = true;
  }

  if (offline) return _offline(bytes, signature, scope, address);

  final invalid = 'Signature is not valid for the provided ${scope.label}';
  final decoded = decodeSignature(signature);
  if (decoded == null) return (publicKey: null, error: invalid);
  signature = base64Encode(decoded);
  final SignaturePubkeyPair parsed;
  final PublicKey publicKey;
  try {
    parsed = parseSerializedSignature(signature);
    publicKey = _publicKeyFromSignature(signature);
  } catch (_) {
    return (publicKey: null, error: invalid);
  }
  final normalized = address == null || address.isEmpty
      ? null
      : normalizeSuiAddress(address);

  // without an address, check the signature against its own signer
  final account = normalized ?? publicKey.toSuiAddress();
  final result = await client!.verifySignature(
    signature,
    address: account,
    personalMessage: scope == _Scope.personalMessage ? bytes : null,
    transaction: scope == _Scope.transactionData ? bytes : null,
    checkAddressAliases: normalized != null && checkAddressAliases,
  );
  if (!result.isValid) {
    return (
      publicKey: null,
      error: '$invalid${result.reason == null ? '' : ': ${result.reason}'}',
    );
  }

  // a zkLogin signature parses to the current derivation; return the legacy
  // one when that is the address being verified
  if (normalized != null &&
      publicKey is ZkLoginPublicIdentifier &&
      publicKey.toSuiAddress() != normalized &&
      publicKey.verifyAddress(normalized)) {
    final zk = parsed.zkLogin!;
    return (
      publicKey: toZkLoginPublicIdentifier(
        zk["addressSeed"],
        zk["iss"],
        legacyAddress: true,
      ),
      error: null,
    );
  }
  return (publicKey: publicKey, error: null);
}

({PublicKey? publicKey, String? error}) _offline(
  Uint8List bytes,
  String signature,
  _Scope scope,
  String? address,
) {
  final invalid = 'Signature is not valid for the provided ${scope.label}';
  final decoded = decodeSignature(signature);
  if (decoded == null) return (publicKey: null, error: invalid);
  signature = base64Encode(decoded);
  final SignaturePubkeyPair parsed;
  final PublicKey publicKey;
  try {
    parsed = parseSerializedSignature(signature);
    publicKey = _publicKeyFromSignature(signature);
  } catch (_) {
    return (publicKey: null, error: invalid);
  }
  if (parsed.signatureScheme == SignatureScheme.ZkLogin ||
      (parsed.multisig?.sigs.any((sig) => sig.containsKey('ZkLogin')) ??
          false)) {
    throw StateError(
      'zkLogin signatures cannot be verified offline: pass a client instead.',
    );
  }
  final valid = switch (scope) {
    _Scope.personalMessage => publicKey.verifyPersonalMessage(bytes, signature),
    _Scope.transactionData => publicKey.verifyTransaction(bytes, signature),
    _Scope.raw => publicKey.verify(bytes, base64Decode(signature)),
  };
  if (!valid) return (publicKey: null, error: invalid);
  if (address != null &&
      address.isNotEmpty &&
      !publicKey.verifyAddress(normalizeSuiAddress(address))) {
    return (
      publicKey: null,
      error: 'Signature is not valid for the provided address',
    );
  }
  return (publicKey: publicKey, error: null);
}
