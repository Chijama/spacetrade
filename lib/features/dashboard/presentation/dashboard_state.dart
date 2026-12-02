import 'package:spacetrade/features/dashboard/domain/account_summary.dart';

/// Everything the dashboard screen can be showing.
///
/// There is no screen-level "empty" state: the design shows the full
/// dashboard (balance, actions) even with no transactions, so emptiness is
/// handled by the transactions section via `Wallet.hasTransactions`.
sealed class DashboardState {
  const DashboardState();
}

final class DashboardLoading extends DashboardState {
  const DashboardLoading();
}

final class DashboardFailure extends DashboardState {
  const DashboardFailure(this.message);

  final String message;
}

final class DashboardSuccess extends DashboardState {
  const DashboardSuccess(this.summary, {this.isUpdating = false});

  final AccountSummary summary;

  /// True while a balance change is in flight; the current summary stays visible.
  final bool isUpdating;
}
