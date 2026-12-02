import 'package:spacetrade/features/dashboard/domain/account_repository.dart';
import 'package:spacetrade/features/dashboard/domain/account_summary.dart';
import 'package:spacetrade/features/transactions/domain/transaction.dart';

/// In-memory stand-in for a real backend. Every call waits [latency] to
/// simulate the network. Data resets when the app restarts.
class FakeAccountRepository implements AccountRepository {
  FakeAccountRepository({this.latency = const Duration(milliseconds: 1500)});

  final Duration latency;

  int _nextId = 1;
  AccountSummary _summary = AccountSummary(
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

  @override
  Future<AccountSummary> applyTransaction({
    required int amountMinor,
    required String title,
  }) async {
    await Future<void>.delayed(latency);
    _summary = AccountSummary(
      balanceMinor: _summary.balanceMinor + amountMinor,
      lastTransaction: Transaction(
        id: 'tx-${_nextId++}',
        title: title,
        amountMinor: amountMinor,
        createdAt: DateTime.now(),
      ),
    );
    return _summary;
  }
}
