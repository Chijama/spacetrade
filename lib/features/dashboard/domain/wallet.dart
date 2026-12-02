import 'package:spacetrade/core/utils/currency.dart';
import 'package:spacetrade/features/transactions/domain/transaction.dart';

/// The account's money in one currency.
final class Wallet {
  const Wallet({
    required this.currency,
    required this.balanceMinor,
    this.lastTransaction,
  });

  /// A wallet the account has never used.
  const Wallet.empty(this.currency) : balanceMinor = 0, lastTransaction = null;

  final Currency currency;
  final int balanceMinor;
  final Transaction? lastTransaction;

  bool get hasTransactions => lastTransaction != null;

  @override
  bool operator ==(Object other) =>
      other is Wallet &&
      other.currency == currency &&
      other.balanceMinor == balanceMinor &&
      other.lastTransaction == lastTransaction;

  @override
  int get hashCode => Object.hash(currency, balanceMinor, lastTransaction);
}
