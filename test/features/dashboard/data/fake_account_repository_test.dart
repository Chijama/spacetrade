import 'package:flutter_test/flutter_test.dart';
import 'package:spacetrade/features/dashboard/data/fake_account_repository.dart';

void main() {
  test('fetchSummary returns the seeded balance and last transaction',
      () async {
    final repository = FakeAccountRepository(latency: Duration.zero);

    final summary = await repository.fetchSummary();

    expect(summary.balanceMinor, 1250000);
    expect(summary.lastTransaction?.title, 'Salary');
  });
}
