import 'package:flutter_test/flutter_test.dart';
import 'package:spacetrade/core/utils/currency.dart';
import 'package:spacetrade/features/dashboard/data/fake_account_repository.dart';

void main() {
  late FakeAccountRepository repository;

  setUp(() {
    repository = FakeAccountRepository(latency: Duration.zero);
  });

  test('fetchSummary returns a wallet per currency with the seeded data',
      () async {
    final summary = await repository.fetchSummary();

    expect(summary.displayName, 'Jimmy');
    expect(summary.wallets.map((w) => w.currency), Currency.values);
    expect(summary.walletFor(Currency.ngn).balanceMinor, 600000000);
    expect(summary.walletFor(Currency.ngn).hasTransactions, isFalse);
    expect(summary.walletFor(Currency.usd).balanceMinor, 1250000);
    expect(summary.walletFor(Currency.usd).lastTransaction?.title, 'Salary');
  });

  test('applyTransaction changes only that wallet and is kept for later',
      () async {
    final summary = await repository.applyTransaction(
      currency: Currency.usd,
      amountMinor: -2000,
      title: 'Demo debit',
    );

    final usd = summary.walletFor(Currency.usd);
    expect(usd.balanceMinor, 1248000);
    expect(usd.lastTransaction?.amountMinor, -2000);
    expect(usd.lastTransaction?.currency, Currency.usd);
    expect(summary.walletFor(Currency.ngn).balanceMinor, 600000000);
    expect(summary.wallets.map((w) => w.currency), Currency.values);

    final refetched = await repository.fetchSummary();
    expect(refetched.walletFor(Currency.usd).balanceMinor, 1248000);
  });
}
