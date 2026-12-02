import 'package:spacetrade/core/utils/currency.dart';
import 'package:spacetrade/features/dashboard/domain/account_summary.dart';

abstract interface class AccountRepository {
  Future<AccountSummary> fetchSummary();

  /// The single place money moves. Changes the [currency] wallet's balance by
  /// [amountMinor] (positive = credit, negative = debit) and records the
  /// transaction at the top of its history, in one step. Returns the updated
  /// summary.
  ///
  /// [id] defaults to a generated one; transfers pass their reference.
  Future<AccountSummary> applyTransaction({
    required Currency currency,
    required int amountMinor,
    required String title,
    String? id,
    String? note,
  });
}
