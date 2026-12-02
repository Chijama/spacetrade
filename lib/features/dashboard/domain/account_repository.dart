import 'package:spacetrade/core/utils/currency.dart';
import 'package:spacetrade/features/dashboard/domain/account_summary.dart';

/// Thrown when a debit would take a wallet below zero. Nothing is changed.
final class InsufficientBalance implements Exception {
  const InsufficientBalance();
}

abstract interface class AccountRepository {
  Future<AccountSummary> fetchSummary();

  /// The single place money moves. Changes the [currency] wallet's balance by
  /// [amountMinor] (positive = credit, negative = debit) and records the
  /// transaction at the top of its history, in one step. Returns the updated
  /// summary.
  ///
  /// [id] defaults to a generated one; transfers pass their reference.
  /// Throws [InsufficientBalance] if a debit would make the balance negative.
  Future<AccountSummary> applyTransaction({
    required Currency currency,
    required int amountMinor,
    required String title,
    String? id,
    String? note,
  });
}
