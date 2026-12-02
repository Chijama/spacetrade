import 'package:spacetrade/features/dashboard/domain/account_summary.dart';

/// Everything the dashboard screen can be showing.
sealed class DashboardState {
  const DashboardState();
}

final class DashboardLoading extends DashboardState {
  const DashboardLoading();
}

/// The account loaded but has no transactions yet.
final class DashboardEmpty extends DashboardState {
  const DashboardEmpty();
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
