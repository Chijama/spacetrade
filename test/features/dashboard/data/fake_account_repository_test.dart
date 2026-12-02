import 'package:flutter_test/flutter_test.dart';
import 'package:spacetrade/features/dashboard/data/fake_account_repository.dart';

void main() {
  late FakeAccountRepository repository;

  setUp(() {
    repository = FakeAccountRepository(latency: Duration.zero);
  });

  test('fetchSummary returns the seeded balance and last transaction',
      () async {
    final summary = await repository.fetchSummary();

    expect(summary.balanceMinor, 1250000);
    expect(summary.lastTransaction?.title, 'Salary');
  });

  test('applyTransaction changes the balance and is kept for later fetches',
      () async {
    final summary = await repository.applyTransaction(
      amountMinor: -2000,
      title: 'Demo debit',
    );

    expect(summary.balanceMinor, 1248000);
    expect(summary.lastTransaction?.amountMinor, -2000);
    expect((await repository.fetchSummary()).balanceMinor, 1248000);
  });
}
