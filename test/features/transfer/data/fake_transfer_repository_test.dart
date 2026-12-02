import 'dart:math' show Random;

import 'package:flutter_test/flutter_test.dart';
import 'package:spacetrade/core/utils/currency.dart';
import 'package:spacetrade/features/dashboard/data/fake_account_repository.dart';
import 'package:spacetrade/features/transfer/data/fake_recipient_directory.dart';
import 'package:spacetrade/features/transfer/data/fake_transfer_repository.dart';
import 'package:spacetrade/features/transfer/domain/recipient.dart';
import 'package:spacetrade/features/transfer/domain/transfer.dart';
import 'package:spacetrade/features/transfer/domain/transfer_exception.dart';

const _eunice = Recipient(tapTag: 'eunice', fullName: 'Eunice Okafor');
const _frozen = Recipient(
  tapTag: FakeRecipientDirectory.frozenTapTag,
  fullName: 'Frozen Account',
);

// Seeded USD wallet: 12,500.00.
const _usdBalance = 1250000;

TransferRequest _request({
  String key = 'key-1',
  Recipient recipient = _eunice,
  int amountMinor = 10000,
}) =>
    TransferRequest(
      idempotencyKey: key,
      recipient: recipient,
      amountMinor: amountMinor,
      currency: Currency.usd,
      note: 'Lunch',
    );

void main() {
  late FakeAccountRepository accounts;
  late FakeTransferRepository transfers;

  setUp(() {
    accounts = FakeAccountRepository(latency: Duration.zero);
    transfers = FakeTransferRepository(
      accounts: accounts,
      latency: Duration.zero,
      random: Random(1),
      clock: () => DateTime(2026, 12, 2),
    );
  });

  Future<int> usdBalance() async =>
      (await accounts.fetchSummary()).walletFor(Currency.usd).balanceMinor;

  test('success debits amount plus fee and records it in history', () async {
    final result =
        await transfers.send(_request(), pin: FakeTransferRepository.mockPin);

    // 100.00 + 1% fee (1.00).
    expect(result.receipt.feeMinor, 100);
    expect(result.receipt.totalMinor, 10100);
    expect(result.receipt.reference, matches(RegExp(r'^TP-20261202-[A-Z2-9]{6}$')));

    final usd = result.summary.walletFor(Currency.usd);
    expect(usd.balanceMinor, _usdBalance - 10100);
    final entry = usd.transactions.first;
    expect(entry.id, result.receipt.reference);
    expect(entry.title, 'Transfer to Eunice Okafor');
    expect(entry.amountMinor, -10100);
    expect(entry.note, 'Lunch');
  });

  test('wrong PIN is refused and moves no money', () async {
    await expectLater(
      transfers.send(_request(), pin: '0000'),
      throwsA(isA<IncorrectPin>()),
    );
    expect(await usdBalance(), _usdBalance);
  });

  test('the frozen recipient is refused and moves no money', () async {
    await expectLater(
      transfers.send(
        _request(recipient: _frozen),
        pin: FakeTransferRepository.mockPin,
      ),
      throwsA(isA<RecipientUnavailable>()),
    );
    expect(await usdBalance(), _usdBalance);
  });

  test('amount plus fee above the balance is refused', () async {
    await expectLater(
      transfers.send(
        _request(amountMinor: _usdBalance),
        pin: FakeTransferRepository.mockPin,
      ),
      throwsA(isA<InsufficientFunds>()),
    );
    expect(await usdBalance(), _usdBalance);
  });

  test('a zero amount is refused even if the UI let it through', () async {
    await expectLater(
      transfers.send(
        _request(amountMinor: 0),
        pin: FakeTransferRepository.mockPin,
      ),
      throwsA(isA<InvalidTransfer>()),
    );
  });

  test('the same key twice debits once and returns the same receipt',
      () async {
    final first =
        await transfers.send(_request(), pin: FakeTransferRepository.mockPin);
    final second =
        await transfers.send(_request(), pin: FakeTransferRepository.mockPin);

    expect(second.receipt.reference, first.receipt.reference);
    expect(await usdBalance(), _usdBalance - 10100);
    expect(second.summary.walletFor(Currency.usd).transactions, hasLength(2));
  });

  test('duplicates sent at the same time still debit once', () async {
    final results = await Future.wait([
      transfers.send(_request(), pin: FakeTransferRepository.mockPin),
      transfers.send(_request(), pin: FakeTransferRepository.mockPin),
    ]);

    expect(results[0].receipt.reference, results[1].receipt.reference);
    expect(await usdBalance(), _usdBalance - 10100);
  });

  test('a failed attempt can be retried with the same key', () async {
    await expectLater(
      transfers.send(_request(), pin: '0000'),
      throwsA(isA<IncorrectPin>()),
    );
    final result =
        await transfers.send(_request(), pin: FakeTransferRepository.mockPin);

    expect(result.summary.walletFor(Currency.usd).balanceMinor,
        _usdBalance - 10100);
  });

  test('a new key is a new transfer', () async {
    await transfers.send(_request(), pin: FakeTransferRepository.mockPin);
    await transfers.send(
      _request(key: 'key-2'),
      pin: FakeTransferRepository.mockPin,
    );

    expect(await usdBalance(), _usdBalance - 20200);
  });
}
