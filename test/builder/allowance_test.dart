import 'dart:typed_data';

import 'package:bcs_dart/bcs.dart';
import 'package:sui_dart/grpc/types.dart';
import 'package:sui_dart/sui.dart' hide ObjectData;
import 'package:test/test.dart';

final _sender = normalizeSuiAddress('0xaaaa');
final _funder = normalizeSuiAddress('0xfeed');
final _allowance = normalizeSuiAddress('0xa11');
final _app = normalizeStructTagString('0xab::app::App');

Uint8List _metadata({String? funder, String? app}) => Uint8List.fromList([
  ...SuiBcs.Address.serialize(_allowance).toBytes(),
  ...SuiBcs.Address.serialize(funder ?? _funder).toBytes(),
  0, // no spender
  ...Bcs.option(Bcs.string()).serialize(app).toBytes(),
]);

class _Client implements SuiCoreClient {
  _Client({this.content, this.addressBalance = 0});

  final Uint8List? content;
  final int addressBalance;
  int lookups = 0;

  @override
  List<String> get restrictedMoveCalls => DEFAULT_RESTRICTED_MOVE_CALLS;

  @override
  Future<List<ObjectResult>> getObjects(
    List<String> objectIds, {
    ObjectIncludeOptions? include,
  }) async {
    lookups++;
    return [
      ObjectSuccess(
        ObjectData(
          objectId: objectIds.single,
          version: '9',
          digest: 'D',
          owner: const SharedOwner('7'),
          type:
              '0x2::allowance::Allowance<0x2::balance::Balance<0x2::sui::SUI>>',
          content: content,
        ),
      ),
    ];
  }

  @override
  TransactionPlugin resolveTransactionPlugin() => (data, options, next) async {
    for (var i = 0; i < data.inputs.length; i++) {
      if (data.inputs[i]['UnresolvedObject'] case final Map object) {
        data.inputs[i] = Inputs.sharedObjectRef({
          'objectId': object['objectId'],
          'initialSharedVersion': '7',
          'mutable': true,
        });
      }
    }
    await next();
  };

  @override
  Future<Balance> getBalance(String address, {String coinType = ''}) async =>
      Balance(
        coinType: coinType,
        balance: '$addressBalance',
        coinBalance: '0',
        addressBalance: '$addressBalance',
      );

  @override
  Future<Page<CoinData>> getCoins(
    String address, {
    String coinType = '',
    String? cursor,
    int? limit,
  }) async => const Page(data: [], hasNextPage: false);

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnimplementedError('${invocation.memberName}');
}

Future<TransactionData> _prepare(Transaction tx, _Client client) async {
  tx.setSender(_sender);
  await tx.prepareForSerialization(SerializeTransactionOptions(client: client));
  return tx.getData();
}

void main() {
  test(
    'an allowance id spends only from the funder under the allowance',
    () async {
      final tx = Transaction();
      final coin = tx.add(
        coinWithBalance(balance: '60', allowance: _allowance),
      );
      tx.transferObjects([coin], _sender);
      final data = await _prepare(tx, _Client(content: _metadata()));

      final calls = [
        for (final c in data.commands!)
          if (c['MoveCall'] != null) c['MoveCall']['function'],
      ];
      expect(calls, ['balance_spend', 'from_balance']);
      final allowanceInput = data.inputs!.firstWhere(
        (i) => i['Object']?['SharedObject']?['objectId'] == _allowance,
      );
      expect(allowanceInput['Object']['SharedObject']['mutable'], isTrue);
      final withdrawal = data.inputs!.firstWhere(
        (i) => i['FundsWithdrawal'] != null,
      )['FundsWithdrawal'];
      expect(withdrawal['withdrawFrom']['SenderAllowance'], {
        'funder': _funder,
        'allowance': _allowance,
      });
      expect(withdrawal['reservation']['MaxAmountU64'], '60');
    },
  );

  test('a known funder skips the lookup and marks the input mutable', () async {
    final client = _Client();
    final tx = Transaction()
      ..add(
        createBalance(
          balance: 5,
          allowance: AllowanceReference(objectId: _allowance, funder: _funder),
        ),
      );
    final data = await _prepare(tx, client);
    expect(client.lookups, 0);
    expect(data.inputs!.first['UnresolvedObject']['mutable'], isTrue);
    expect(data.commands!.map((c) => c['MoveCall']?['function']), [
      'balance_spend',
    ]);
  });

  test('an app-bound allowance needs its app and SpendPermit', () async {
    final content = _metadata(app: '0xab::app::App');
    final bare = Transaction()
      ..add(coinWithBalance(balance: 1, allowance: _allowance));
    await expectLater(
      _prepare(bare, _Client(content: content)),
      throwsA(isA<ArgumentError>()),
    );

    final tx = Transaction();
    tx.add(
      coinWithBalance(
        balance: 1,
        allowance: AllowanceReference(
          objectId: _allowance,
          app: AllowanceApp(type: '0xab::app::App', permit: '0x77'),
        ),
      ),
    );
    final data = await _prepare(tx, _Client(content: content));
    final spend = data.commands!.first['MoveCall'];
    expect(spend['function'], 'app_balance_spend');
    expect(spend['typeArguments'].last, _app);
    expect(spend['arguments'], hasLength(4));
  });

  test(
    'allowance withdrawals from the sender are reserved before coin selection',
    () async {
      final tx = Transaction();
      tx.add(
        coinWithBalance(
          balance: 60,
          allowance: AllowanceReference(objectId: _allowance, funder: _sender),
        ),
      );
      tx.add(coinWithBalance(balance: 50, useGasCoin: false));
      // 100 in the address balance covers 50 only if the allowance's 60 is ignored
      await expectLater(
        _prepare(tx, _Client(addressBalance: 100)),
        throwsA(
          isA<ArgumentError>().having(
            (e) => '${e.message}',
            'message',
            contains('Insufficient balance'),
          ),
        ),
      );
    },
  );

  test(
    'resolveBalances leaves a custom CoinWithBalance resolver alone',
    () async {
      final source = Transaction()
        ..setSender(_sender)
        ..setGasPrice(BigInt.one)
        ..setGasBudget(BigInt.one)
        ..setGasPayment([]);
      source.add(
        createBalance(
          balance: 5,
          allowance: AllowanceReference(objectId: _allowance, funder: _funder),
        ),
      );
      source.add(createBalance(balance: 7));
      var custom = 0;
      final tx = Transaction.from(
        source.toJson(),
        intentResolvers: {
          'CoinWithBalance': (data, options, next) async {
            custom++;
            await next();
          },
        },
      );
      // the unresolved CoinWithBalance cannot be encoded
      await expectLater(
        tx.build(BuildOptions(client: _Client())),
        throwsA(
          isA<ArgumentError>().having(
            (e) => '${e.message}',
            'message',
            contains('type Command'),
          ),
        ),
      );
      expect(custom, 1);
      expect(
        tx
            .getData()
            .commands!
            .where((c) => c[r'$Intent'] != null)
            .single[r'$Intent']['name'],
        'CoinWithBalance',
      );
    },
  );

  test('an empty funder means look the funder up', () async {
    final client = _Client(content: _metadata());
    final tx = Transaction()
      ..add(
        createBalance(
          balance: 5,
          allowance: AllowanceReference(objectId: _allowance, funder: ''),
        ),
      );
    final data = await _prepare(tx, client);
    expect(client.lookups, 1);
    final withdrawal = data.inputs!.firstWhere(
      (i) => i['FundsWithdrawal'] != null,
    )['FundsWithdrawal'];
    expect(withdrawal['withdrawFrom']['SenderAllowance']['funder'], _funder);
  });

  test('a double amount must be a safe integer', () {
    expect(() => coinWithBalance(balance: 1e19), throwsArgumentError);
    expect(coinWithBalance(balance: 5.0), isNotNull);
    final tx = Transaction();
    tx.withdrawal(amount: 5.0);
    tx.withdrawal(amount: ' 5 ');
    expect(
      [
        for (final i in tx.getData().inputs!)
          i['FundsWithdrawal']['reservation']['MaxAmountU64'],
      ],
      ['5', '5'],
    );
  });

  test('amounts are decimal; useGasCoin cannot pair with an allowance', () {
    for (final bad in ['', ' 1', '1.5', '-1']) {
      expect(() => coinWithBalance(balance: bad), throwsArgumentError);
    }
    expect(
      () =>
          coinWithBalance(balance: 1, allowance: _allowance, useGasCoin: false),
      throwsArgumentError,
    );
  });

  test(
    'withdrawal inputs come from the sender, the sponsor or an allowance',
    () {
      final tx = Transaction();
      tx.withdrawal(amount: 1);
      tx.withdrawal(amount: '2', from: 'sponsor');
      tx.withdrawal(
        amount: BigInt.from(3),
        from: 'allowance',
        allowance: _allowance,
        funder: _funder,
      );
      final sources = [
        for (final i in tx.getData().inputs!)
          (i['FundsWithdrawal']['withdrawFrom'] as Map)[r'$kind'],
      ];
      expect(sources, ['Sender', 'Sponsor', 'SenderAllowance']);
      expect(
        () => tx.withdrawal(amount: 1, from: 'allowance'),
        throwsArgumentError,
      );
    },
  );
}
