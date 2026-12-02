import 'package:spacetrade/core/utils/currency.dart';
import 'package:spacetrade/features/dashboard/domain/account_repository.dart';
import 'package:spacetrade/features/dashboard/domain/account_summary.dart';
import 'package:spacetrade/features/dashboard/domain/wallet.dart';
import 'package:spacetrade/features/transactions/domain/transaction.dart';

/// In-memory stand-in for a real backend. Every call waits [latency] to
/// simulate the network. Data resets when the app restarts.
class FakeAccountRepository implements AccountRepository {
  FakeAccountRepository({this.latency = const Duration(milliseconds: 1500)});

  final Duration latency;

  int _nextId = 1;
  AccountSummary _summary = AccountSummary(
    displayName: 'Jimmy',
    wallets: [
      // NGN has no transactions, matching the empty state in the design.
      const Wallet(currency: Currency.ngn, balanceMinor: 600000000),
      Wallet(
        currency: Currency.usd,
        balanceMinor: 1250000,
        transactions: [
          Transaction(
            id: 'seed-1',
            title: 'Salary',
            amountMinor: 500000,
            currency: Currency.usd,
            createdAt: DateTime(2026, 12, 1),
          ),
        ],
      ),
      const Wallet(currency: Currency.gbp, balanceMinor: 42000),
      const Wallet(currency: Currency.eur, balanceMinor: 80000),
      const Wallet(currency: Currency.kes, balanceMinor: 1500000),
    ],
  );

  @override
  Future<AccountSummary> fetchSummary() async {
    await Future<void>.delayed(latency);
    return _summary;
  }

  @override
  Future<AccountSummary> applyTransaction({
    required Currency currency,
    required int amountMinor,
    required String title,
    String? id,
    String? note,
  }) async {
    await Future<void>.delayed(latency);
    final current = _summary.walletFor(currency);
    // The ledger's own rule, checked here so no caller can overdraw.
    if (current.balanceMinor + amountMinor < 0) {
      throw const InsufficientBalance();
    }
    final transaction = Transaction(
      id: id ?? 'tx-${_nextId++}',
      title: title,
      amountMinor: amountMinor,
      currency: currency,
      createdAt: DateTime.now(),
      note: note,
    );
    final updated = Wallet(
      currency: currency,
      balanceMinor: current.balanceMinor + amountMinor,
      transactions: [transaction, ...current.transactions],
    );
    _summary = AccountSummary(
      displayName: _summary.displayName,
      wallets: [
        for (final wallet in _summary.wallets)
          if (wallet.currency != currency) wallet,
        updated,
      ]..sort((a, b) => a.currency.index.compareTo(b.currency.index)),
    );
    return _summary;
  }
}
