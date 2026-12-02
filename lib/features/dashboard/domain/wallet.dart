import 'package:collection/collection.dart';
import 'package:spacetrade/core/utils/currency.dart';
import 'package:spacetrade/features/transactions/domain/transaction.dart';

/// The account's money in one currency.
final class Wallet {
  const Wallet({
    required this.currency,
    required this.balanceMinor,
    this.transactions = const [],
  });

  /// A wallet the account has never used.
  const Wallet.empty(this.currency)
      : balanceMinor = 0,
        transactions = const [];

  final Currency currency;
  final int balanceMinor;

  /// This wallet's history, newest first.
  final List<Transaction> transactions;

  bool get hasTransactions => transactions.isNotEmpty;

  @override
  bool operator ==(Object other) =>
      other is Wallet &&
      other.currency == currency &&
      other.balanceMinor == balanceMinor &&
      const ListEquality<Transaction>().equals(
        other.transactions,
        transactions,
      );

  @override
  int get hashCode =>
      Object.hash(currency, balanceMinor, Object.hashAll(transactions));
}
