import 'package:spacetrade/features/dashboard/domain/account_summary.dart';

abstract interface class AccountRepository {
  Future<AccountSummary> fetchSummary();
}
