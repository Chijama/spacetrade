import 'package:flutter/foundation.dart';
import 'package:home_widget/home_widget.dart';
import 'package:spacetrade/core/utils/money_formatter.dart';
import 'package:spacetrade/features/dashboard/domain/account_summary.dart';
import 'package:spacetrade/features/widgets_bridge/domain/widget_sync_service.dart';

/// Writes values for the native widget, then asks Android to redraw it.
class HomeWidgetSyncService implements WidgetSyncService {
  /// Key read by TapPayWidgetProvider.kt. Both sides must match.
  static const balanceKey = 'balance';

  /// Class name of the Kotlin AppWidgetProvider to redraw.
  static const androidProviderName = 'TapPayWidgetProvider';

  @override
  Future<void> sync(AccountSummary summary) async {
    try {
      await HomeWidget.saveWidgetData<String>(
        balanceKey,
        formatMinor(summary.balanceMinor),
      );
      await HomeWidget.updateWidget(androidName: androidProviderName);
    } catch (error) {
      debugPrint('Home widget sync failed: $error');
    }
  }
}
