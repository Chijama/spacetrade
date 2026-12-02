import 'package:spacetrade/core/utils/currency.dart';
import 'package:spacetrade/features/dashboard/domain/account_summary.dart';

abstract interface class AccountRepository {
  Future<AccountSummary> fetchSummary();

  /// TEMP: demo only, until the transfer feature exists.
  /// Records a transaction in the [currency] wallet ([amountMinor] positive =
  /// credit, negative = debit) and returns the updated summary.
  Future<AccountSummary> applyTransaction({
    required Currency currency,
    required int amountMinor,
    required String title,
  });
}
