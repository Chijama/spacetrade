import 'package:spacetrade/features/transactions/domain/transaction.dart';

/// What the dashboard needs to know about the account right now.
final class AccountSummary {
  const AccountSummary({required this.balanceMinor, this.lastTransaction});

  final int balanceMinor;
  final Transaction? lastTransaction;

  @override
  bool operator ==(Object other) =>
      other is AccountSummary &&
      other.balanceMinor == balanceMinor &&
      other.lastTransaction == lastTransaction;

  @override
  int get hashCode => Object.hash(balanceMinor, lastTransaction);
}
