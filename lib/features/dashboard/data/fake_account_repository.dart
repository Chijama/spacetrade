import 'package:spacetrade/features/dashboard/domain/account_repository.dart';
import 'package:spacetrade/features/dashboard/domain/account_summary.dart';
import 'package:spacetrade/features/transactions/domain/transaction.dart';

/// In-memory stand-in for a real backend. Every call waits [latency] to
/// simulate the network.
class FakeAccountRepository implements AccountRepository {
  FakeAccountRepository({this.latency = const Duration(milliseconds: 1500)});

  final Duration latency;

  final AccountSummary _summary = AccountSummary(
    balanceMinor: 1250000,
    lastTransaction: Transaction(
      id: 'seed-1',
      title: 'Salary',
      amountMinor: 500000,
      createdAt: DateTime(2026, 12, 1),
    ),
  );

  @override
  Future<AccountSummary> fetchSummary() async {
    await Future<void>.delayed(latency);
    return _summary;
  }
}
