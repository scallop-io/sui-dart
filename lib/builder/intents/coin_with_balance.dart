// ignore_for_file: constant_identifier_names, non_constant_identifier_names
import 'dart:math';

import 'package:bcs_dart/bcs.dart';
import 'package:sui_dart/builder/commands.dart';
import 'package:sui_dart/builder/inputs.dart';
import 'package:sui_dart/builder/transaction.dart';
import 'package:sui_dart/builder/transaction_block_data.dart';
import 'package:sui_dart/core/sui_core_client.dart';
import 'package:sui_dart/grpc/types.dart'
    show
        CoinData,
        ObjectData,
        ObjectError,
        ObjectIncludeOptions,
        ObjectSuccess,
        SharedOwner;
import 'package:sui_dart/types/common.dart';
import 'package:sui_dart/types/objects.dart';
import 'package:sui_dart/bcs/sui_bcs.dart';

const COIN_WITH_BALANCE = 'CoinWithBalance';
const ALLOWANCE_BALANCE = 'AllowanceBalance';
final SUI_TYPE = normalizeStructTagString('0x2::sui::SUI');

/// A function added to a transaction with `tx.add(...)`. Invoked with the
/// transaction, it registers the resolver, appends the intent command, and
/// returns the resulting coin argument.
typedef CoinWithBalanceBuilder = TransactionResult Function(Transaction tx);

class AllowanceReference {
  final String objectId;

  /// Skips the metadata lookup when the funder is already known.
  final String? funder;

  final AllowanceApp? app;

  const AllowanceReference({required this.objectId, this.funder, this.app});
}

class AllowanceApp {
  /// The app type A in `SpendPermit<A>`.
  final String type;

  /// A `SpendPermit<A>` from the app, consumed by this spend.
  final dynamic permit;

  const AllowanceApp({required this.type, required this.permit});
}

/// A coin of [type] holding exactly [balance] (int, `BigInt` or decimal
/// string). SUI uses the gas coin unless [useGasCoin] is false. With
/// [allowance] it spends only from the funder's balance under that allowance.
CoinWithBalanceBuilder coinWithBalance({
  required dynamic balance,
  String? type,
  bool? useGasCoin,
  Object? allowance,
}) => _intent(
  balance: balance,
  type: type,
  useGasCoin: useGasCoin,
  allowance: allowance,
  outputKind: 'coin',
);

/// Like [coinWithBalance] but yields a `Balance<T>` instead of a `Coin<T>`.
CoinWithBalanceBuilder createBalance({
  required dynamic balance,
  String? type,
  bool? useGasCoin,
  Object? allowance,
}) => _intent(
  balance: balance,
  type: type,
  useGasCoin: useGasCoin,
  allowance: allowance,
  outputKind: 'balance',
);

BigInt _normalizeBalance(dynamic amount) {
  if (amount is String) {
    if (!RegExp(r'^[0-9]+$').hasMatch(amount)) {
      throw ArgumentError(
        'Amount must be a non-empty string of decimal digits',
      );
    }
    return BigInt.parse(amount);
  }
  if (amount is double) {
    // a double is exact only up to 2^53 - 1
    if (!amount.isFinite ||
        amount != amount.truncateToDouble() ||
        amount.abs() > 9007199254740991) {
      throw ArgumentError(
        'Amount must be a safe integer; use bigint or a string for larger amounts',
      );
    }
    return BigInt.from(amount);
  }
  if (amount is int) return BigInt.from(amount);
  if (amount is BigInt) return amount;
  throw ArgumentError.value(amount, 'balance');
}

CoinWithBalanceBuilder _intent({
  required dynamic balance,
  required String? type,
  required bool? useGasCoin,
  required Object? allowance,
  required String outputKind,
}) {
  if (allowance != null && useGasCoin != null) {
    throw ArgumentError('useGasCoin cannot be combined with allowance');
  }
  final amount = _normalizeBalance(balance);
  TransactionResult? cached;
  return (Transaction tx) {
    if (cached != null) return cached!;

    final rawType = type ?? SUI_TYPE;
    if (allowance != null) {
      return cached = _allowanceIntent(
        tx,
        allowance,
        amount,
        normalizeStructTagString(rawType),
        outputKind,
      );
    }

    tx.addIntentResolver(COIN_WITH_BALANCE, resolveBalances);
    final coinType = rawType == 'gas'
        ? rawType
        : normalizeStructTagString(rawType);

    cached = tx.add(
      Commands.intent(
        name: COIN_WITH_BALANCE,
        data: {
          'type': coinType == SUI_TYPE && (useGasCoin ?? true)
              ? 'gas'
              : coinType,
          'balance': amount,
          'outputKind': outputKind,
        },
      ),
    );
    return cached!;
  };
}

TransactionResult _allowanceIntent(
  Transaction tx,
  Object allowance,
  BigInt amount,
  String type,
  String outputKind,
) {
  if (amount.isNegative || amount.bitLength > 64) {
    throw ArgumentError('Invalid u64 value: $amount');
  }
  final reference = switch (allowance) {
    final String id => AllowanceReference(objectId: id),
    final AllowanceReference reference => reference,
    _ => throw ArgumentError.value(allowance, 'allowance'),
  };
  final objectId = normalizeSuiAddress(reference.objectId);
  final app = reference.app;
  tx.addIntentResolver(ALLOWANCE_BALANCE, resolveBalances);
  return tx.add(
    Commands.intent(
      name: ALLOWANCE_BALANCE,
      inputs: {
        'allowance': tx.object(objectId),
        'clock': tx.object(
          Inputs.sharedObjectRef({
            'objectId': '0x6',
            'initialSharedVersion': 1,
            'mutable': false,
          }),
        ),
        if (app != null) 'permit': tx.object(app.permit),
      },
      data: {
        'objectId': objectId,
        'funder': ?(_funder(reference.funder) == null
            ? null
            : normalizeSuiAddress(reference.funder!)),
        'appType': ?(app == null ? null : normalizeStructTagString(app.type)),
        'type': type,
        'amount': amount.toString(),
        'outputKind': outputKind,
      },
    ),
  );
}

/// Reserves allowance withdrawals before ordinary coin selection, also when
/// the sender is the funder.
Future<void> resolveBalances(
  TransactionBlockDataBuilder transactionData,
  BuildOptions options,
  Future<void> Function() next,
) async {
  final supported = options is SerializeTransactionOptions
      ? options.supportedIntents ?? const <String>[]
      : const <String>[];
  final intents =
      options.intentNames ?? const [ALLOWANCE_BALANCE, COIN_WITH_BALANCE];
  bool shouldResolve(String name) =>
      intents.contains(name) &&
      !supported.contains(name) &&
      transactionData.commands.any(
        (command) =>
            command[r'$kind'] == r'$Intent' &&
            command[r'$Intent']['name'] == name,
      );
  if (shouldResolve(ALLOWANCE_BALANCE)) {
    await resolveAllowanceBalance(transactionData, options, () async {});
  }
  if (shouldResolve(COIN_WITH_BALANCE)) {
    await resolveCoinBalance(transactionData, options, () async {});
  }
  await next();
}

/// An empty funder is no funder.
String? _funder(dynamic funder) =>
    funder is String && funder.isNotEmpty ? funder : null;

// The prefix of `0x2::allowance::Allowance` needed for spending; Move checks
// the rest.
final _allowanceMetadata = Bcs.struct('AllowanceMetadata', {
  'id': SuiBcs.Address,
  'funder': SuiBcs.Address,
  'spender': Bcs.option(SuiBcs.Address),
  'app': Bcs.option(Bcs.string()),
});

Future<void> resolveAllowanceBalance(
  TransactionBlockDataBuilder transactionData,
  BuildOptions options,
  Future<void> Function() next,
) async {
  bool isAllowance(dynamic command) =>
      command[r'$kind'] == r'$Intent' &&
      command[r'$Intent']['name'] == ALLOWANCE_BALANCE;

  final ids = <String>{
    for (final command in transactionData.commands)
      if (isAllowance(command) &&
          _funder(command[r'$Intent']['data']['funder']) == null)
        command[r'$Intent']['data']['objectId'] as String,
  };
  final allowances = <String, ObjectData>{};
  if (ids.isNotEmpty) {
    final objects = await expectClient(options).getObjects(
      ids.toList(),
      include: const ObjectIncludeOptions(content: true),
    );
    for (final object in objects) {
      switch (object) {
        case ObjectSuccess(:final data):
          allowances[normalizeSuiAddress(data.objectId)] = data;
        case ObjectError():
          throw object;
      }
    }
  }

  for (var index = 0; index < transactionData.commands.length; index++) {
    final command = transactionData.commands[index];
    if (!isAllowance(command)) continue;
    final Map data = command[r'$Intent']['data'];
    final Map inputs = command[r'$Intent']['inputs'];
    final objectId = data['objectId'] as String;
    final type = data['type'] as String;
    final appType = data['appType'] as String?;
    final amount = '${data['amount']}';
    var funder = _funder(data['funder']);

    if (funder == null) {
      final allowance = allowances[normalizeSuiAddress(objectId)];
      final expectedType = normalizeStructTagString(
        '0x2::allowance::Allowance<0x2::balance::Balance<$type>>',
      );
      final owner = allowance?.owner;
      if (allowance == null ||
          normalizeStructTagString(allowance.type) != expectedType ||
          owner is! SharedOwner ||
          allowance.content == null) {
        throw ArgumentError(
          'Expected a shared $expectedType allowance at $objectId',
        );
      }
      final metadata = _allowanceMetadata.parse(allowance.content!);
      final app = metadata['app'];
      final String? boundApp = app is Map ? app['Some'] : app as String?;
      if (boundApp != null && appType == null) {
        throw ArgumentError(
          'Allowance $objectId is app-bound; pass allowance.app with the app '
          'type and SpendPermit',
        );
      }
      if (appType != null &&
          (boundApp == null || normalizeStructTagString(boundApp) != appType)) {
        throw ArgumentError('Allowance $objectId is not bound to app $appType');
      }
      funder = metadata['funder'] as String;
      final argument = inputs['allowance'];
      if (argument['Input'] != null) {
        transactionData.inputs[argument['Input']] = Inputs.sharedObjectRef({
          'objectId': objectId,
          'initialSharedVersion': owner.initialSharedVersion,
          'mutable': true,
        });
      }
    }

    // spending mutates the allowance: upgrade its existing input
    final argument = inputs['allowance'];
    if (argument['Input'] != null) {
      final index = argument['Input'] as int;
      final input = transactionData.inputs[index];
      final shared = input['Object']?['SharedObject'];
      if (shared != null) {
        transactionData.inputs[index] = <String, dynamic>{
          ...input,
          'Object': <String, dynamic>{
            ...input['Object'],
            'SharedObject': <String, dynamic>{...shared, 'mutable': true},
          },
        };
      }
      if (input['UnresolvedObject'] != null) {
        transactionData.inputs[index] = <String, dynamic>{
          ...input,
          'UnresolvedObject': <String, dynamic>{
            ...input['UnresolvedObject'],
            'mutable': true,
          },
        };
      }
    }

    final withdrawal = transactionData.addInput(
      'withdrawal',
      Inputs.fundsWithdrawal(
        maxAmount: BigInt.parse(amount),
        coinType: type,
        funder: funder,
        allowance: objectId,
      ),
    );
    final commands = <dynamic>[
      Commands.moveCall({
        'target': appType != null
            ? '0x2::allowance::app_balance_spend'
            : '0x2::allowance::balance_spend',
        'typeArguments': [type, ?appType],
        'arguments': [
          inputs['allowance'],
          if (appType != null) inputs['permit'],
          withdrawal,
          inputs['clock'],
        ],
      }),
    ];
    if (data['outputKind'] == 'coin') {
      commands.add(
        Commands.moveCall({
          'target': '0x2::coin::from_balance',
          'typeArguments': [type],
          'arguments': [
            <String, dynamic>{r'$kind': 'Result', 'Result': index},
          ],
        }),
      );
    }
    transactionData.replaceCommand(index, commands, <String, dynamic>{
      r'$kind': 'NestedResult',
      'NestedResult': [index + commands.length - 1, 0],
    });
    index += commands.length - 1;
  }
  return next();
}

typedef _IntentInfo = ({BigInt balance, String outputKind});

/// Resolves all [COIN_WITH_BALANCE] intents in [transactionData] into concrete
/// merge/split commands.
///
/// The remainder returns to the sender's address balance when it was used or an
/// intent yields a balance; a coin-only surplus stays as an owned coin.
Future<void> resolveCoinBalance(
  TransactionBlockDataBuilder transactionData,
  BuildOptions options,
  Future<void> Function() next,
) async {
  final sender = transactionData.sender;
  if (sender == null) {
    throw ArgumentError('Sender must be set to resolve CoinWithBalance');
  }
  if (transactionData.commands.any(
    (command) =>
        command[r'$kind'] == r'$Intent' &&
        command[r'$Intent']['name'] == ALLOWANCE_BALANCE,
  )) {
    throw ArgumentError(
      'Resolve AllowanceBalance together with CoinWithBalance, or preserve '
      'both intents',
    );
  }

  final totalByType = <String, BigInt>{};
  final intentsByType = <String, List<_IntentInfo>>{};

  bool isCoinWithBalance(dynamic command) =>
      command['\$kind'] == '\$Intent' &&
      command['\$Intent']['name'] == COIN_WITH_BALANCE;

  ({String type, BigInt balance, String outputKind}) parse(dynamic data) => (
    type: data['type'] as String,
    balance: BigInt.parse(data['balance'].toString()),
    outputKind: (data['outputKind'] as String?) ?? 'coin',
  );

  // First pass: collect per-type totals; resolve zero-balance intents in place.
  for (var i = 0; i < transactionData.commands.length; i++) {
    final command = transactionData.commands[i];
    if (!isCoinWithBalance(command)) continue;

    final intent = parse(command['\$Intent']['data']);

    if (intent.balance == BigInt.zero) {
      final coinType = intent.type == 'gas' ? SUI_TYPE : intent.type;
      transactionData.replaceCommand(
        i,
        Commands.moveCall({
          'target': intent.outputKind == 'balance'
              ? '0x2::balance::zero'
              : '0x2::coin::zero',
          'typeArguments': [coinType],
        }),
      );
      continue;
    }

    totalByType[intent.type] =
        (totalByType[intent.type] ?? BigInt.zero) + intent.balance;
    (intentsByType[intent.type] ??= []).add((
      balance: intent.balance,
      outputKind: intent.outputKind,
    ));
  }

  if (totalByType.isEmpty) return next();

  if (totalByType.containsKey('gas') && totalByType.containsKey(SUI_TYPE)) {
    throw ArgumentError(
      'Cannot mix SUI CoinWithBalance intents that use the gas coin with ones '
      'that do not (useGasCoin: false). Use one or the other.',
    );
  }

  final coinsByType = <String, List<CoinData>>{};
  final addressBalanceByType = <String, BigInt>{};
  if (options.assumeSufficientAddressBalances) {
    addressBalanceByType.addAll(totalByType);
  } else {
    final client = expectClient(options);

    final usedIds = <String>{};
    for (final input in transactionData.inputs) {
      final objectId =
          input['Object']?['ImmOrOwnedObject']?['objectId'] ??
          input['UnresolvedObject']?['objectId'];
      if (objectId != null) usedIds.add(normalizeSuiAddress(objectId));
    }

    // withdrawals already in the transaction spend the same address balance
    final reserved = <String, BigInt>{};
    for (final input in transactionData.inputs) {
      final withdrawal = input['FundsWithdrawal'];
      if (withdrawal == null) continue;
      final from = withdrawal['withdrawFrom'];
      final payer =
          from['SenderAllowance']?['funder'] ??
          (from['Sender'] != null
              ? sender
              : transactionData.gasData.owner ?? sender);
      if (normalizeSuiAddress(payer) != normalizeSuiAddress(sender)) continue;
      final type = normalizeStructTagString(withdrawal['typeArg']['Balance']);
      reserved[type] =
          (reserved[type] ?? BigInt.zero) +
          BigInt.parse('${withdrawal['reservation']['MaxAmountU64']}');
    }

    for (final entry in totalByType.entries) {
      final isGas = entry.key == 'gas';
      final source = await _loadSources(
        client,
        sender,
        isGas ? SUI_TYPE : entry.key,
        entry.value,
        usedIds,
        reserved[normalizeStructTagString(isGas ? SUI_TYPE : entry.key)] ??
            BigInt.zero,
        withCoins: !isGas,
      );
      addressBalanceByType[entry.key] = source.addressBalance;
      if (!isGas) coinsByType[entry.key] = source.coins;
    }
  }

  // Per-type split results, computed when the first intent of a type is seen.
  final typeResults = <String, List<dynamic>>{};
  final typeNextIntent = <String, int>{};
  final exactBalanceByType = <String, bool>{};
  final usedAddressBalance = <String>{};

  var index = 0;
  while (index < transactionData.commands.length) {
    final command = transactionData.commands[index];
    if (!isCoinWithBalance(command)) {
      index++;
      continue;
    }

    final intent = parse(command['\$Intent']['data']);
    final type = intent.type;
    final coinType = type == 'gas' ? SUI_TYPE : type;
    final commands = <dynamic>[];
    final intents = intentsByType[type]!;
    final totalRequired = totalByType[type]!;
    final addressBalance = addressBalanceByType[type] ?? BigInt.zero;

    if (addressBalance >= totalRequired &&
        intents.every((i) => i.outputKind == 'balance')) {
      // no coin is made or touched
      transactionData.replaceCommand(
        index,
        [_redeemFunds(transactionData, coinType, intent.balance, 'balance')],
        <String, dynamic>{
          '\$kind': 'NestedResult',
          'NestedResult': [index, 0],
        },
      );
      index++;
      continue;
    }

    if (!typeResults.containsKey(type)) {
      final sources = <dynamic>[];

      if (addressBalance >= totalRequired) {
        // covers it alone, so no coin object (or the gas coin) is touched.
        usedAddressBalance.add(type);
        commands.add(_redeemFunds(transactionData, coinType, totalRequired));
        sources.add(<String, dynamic>{
          '\$kind': 'Result',
          'Result': index + commands.length - 1,
        });
      } else if (type == 'gas') {
        sources.add(<String, dynamic>{'\$kind': 'GasCoin', 'GasCoin': true});
      } else {
        final coins = coinsByType[type]!;
        final loaded = coins.fold(
          BigInt.zero,
          (sum, c) => sum + BigInt.parse(c.balance),
        );
        final shortfall = totalRequired > loaded
            ? totalRequired - loaded
            : BigInt.zero;
        exactBalanceByType[type] = loaded + shortfall == totalRequired;
        for (final coin in coins) {
          sources.add(
            transactionData.addInput(
              'object',
              Inputs.objectRef(
                SuiObjectRef(coin.digest, coin.objectId, coin.version),
              ),
            ),
          );
        }
        if (shortfall > BigInt.zero) {
          usedAddressBalance.add(type);
          commands.add(_redeemFunds(transactionData, coinType, shortfall));
          sources.add(<String, dynamic>{
            '\$kind': 'Result',
            'Result': index + commands.length - 1,
          });
        }
      }

      final baseCoin = sources.first;
      final rest = sources.sublist(1);
      for (var i = 0; i < rest.length; i += 500) {
        commands.add(
          Commands.mergeCoins(
            baseCoin,
            rest.sublist(i, min(i + 500, rest.length)),
          ),
        );
      }

      final splitCmdIndex = index + commands.length;
      commands.add(
        Commands.splitCoins(
          baseCoin,
          intents
              .map(
                (i) => transactionData.addInput(
                  'pure',
                  Inputs.pure(Bcs.u64().serialize(i.balance)),
                ),
              )
              .toList(),
        ),
      );

      final results = <dynamic>[];
      for (var i = 0; i < intents.length; i++) {
        final splitResult = <String, dynamic>{
          '\$kind': 'NestedResult',
          'NestedResult': [splitCmdIndex, i],
        };
        if (intents[i].outputKind == 'balance') {
          commands.add(
            Commands.moveCall({
              'target': '0x2::coin::into_balance',
              'typeArguments': [coinType],
              'arguments': [splitResult],
            }),
          );
          results.add(<String, dynamic>{
            '\$kind': 'NestedResult',
            'NestedResult': [index + commands.length - 1, 0],
          });
        } else {
          results.add(splitResult);
        }
      }
      // Cleanup goes here, not appended: nothing may follow a Random MoveCall.
      final fromAddressBalance = usedAddressBalance.contains(type);
      // a GasCoin remainder stays: it pays for gas
      if (type != 'gas' || fromAddressBalance) {
        if (fromAddressBalance ||
            intents.any((i) => i.outputKind == 'balance')) {
          // no coin may dangle; send_funds also takes a zero remainder
          commands.add(
            Commands.moveCall({
              'target': '0x2::coin::send_funds',
              'typeArguments': [coinType],
              'arguments': [
                baseCoin,
                transactionData.addInput(
                  'pure',
                  Inputs.pure(SuiBcs.Address.serialize(sender)),
                ),
              ],
            }),
          );
        } else if (exactBalanceByType[type] == true) {
          commands.add(
            Commands.moveCall({
              'target': '0x2::coin::destroy_zero',
              'typeArguments': [coinType],
              'arguments': [baseCoin],
            }),
          );
        }
      }

      typeResults[type] = results;
      typeNextIntent[type] = 0;
    }

    final intentResult = typeResults[type]![typeNextIntent[type]!];
    typeNextIntent[type] = typeNextIntent[type]! + 1;

    transactionData.replaceCommand(index, commands, intentResult);
    index += commands.length;
  }

  return next();
}

Map<String, dynamic> _redeemFunds(
  TransactionBlockDataBuilder transactionData,
  String coinType,
  BigInt amount, [
  String module = 'coin',
]) {
  return Commands.moveCall({
    'target': '0x2::$module::redeem_funds',
    'typeArguments': [coinType],
    'arguments': [
      transactionData.addInput(
        'withdrawal',
        Inputs.fundsWithdrawal(maxAmount: amount, coinType: coinType),
      ),
    ],
  });
}

Future<({List<CoinData> coins, BigInt addressBalance})> _loadSources(
  SuiCoreClient client,
  String owner,
  String coinType,
  BigInt needed,
  Set<String> usedIds,
  BigInt reserved, {
  bool withCoins = true,
}) async {
  final balance = await client.getBalance(owner, coinType: coinType);
  final addressBalance =
      (BigInt.tryParse(balance.addressBalance) ?? BigInt.zero) - reserved;
  if (addressBalance.isNegative) {
    throw ArgumentError(
      'Insufficient address balance for existing withdrawals. '
      'Required: $reserved, Available: ${balance.addressBalance}',
    );
  }

  // the gas coin isn't in a balance query and covers any shortfall itself.
  if (!withCoins) return (coins: <CoinData>[], addressBalance: addressBalance);

  final total = (BigInt.tryParse(balance.balance) ?? BigInt.zero) - reserved;
  if (total < needed) {
    throw ArgumentError(
      'Insufficient balance of $coinType for $owner. '
      'Required: $needed, available: $total',
    );
  }
  if (addressBalance >= needed) {
    return (coins: <CoinData>[], addressBalance: addressBalance);
  }

  final fromCoins = needed - addressBalance;
  final coins = <CoinData>[];
  var loaded = BigInt.zero;
  String? cursor;

  while (true) {
    final page = await client.getCoins(
      owner,
      coinType: coinType,
      cursor: cursor,
    );
    for (final coin in page.data) {
      if (usedIds.contains(normalizeSuiAddress(coin.objectId))) continue;
      coins.add(coin);
      loaded += BigInt.parse(coin.balance);
    }
    if (loaded >= fromCoins || !page.hasNextPage) break;
    cursor = page.nextCursor;
  }

  if (loaded + addressBalance < needed) {
    throw ArgumentError(
      'Insufficient balance of $coinType for $owner. '
      'Required: $needed, available: ${loaded + addressBalance}',
    );
  }
  return (coins: coins, addressBalance: addressBalance);
}
