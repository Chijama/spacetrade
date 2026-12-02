import 'package:spacetrade/features/dashboard/domain/account_summary.dart';

/// Pushes account data to the home screen widget.
///
/// Implementations must never throw: a widget failure must not break the app.
abstract interface class WidgetSyncService {
  Future<void> sync(AccountSummary summary);
}
