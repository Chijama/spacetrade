import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spacetrade/features/widgets_bridge/data/home_widget_sync_service.dart';
import 'package:spacetrade/features/widgets_bridge/domain/widget_sync_service.dart';

/// The single place that decides which [WidgetSyncService] the app uses.
final widgetSyncServiceProvider = Provider<WidgetSyncService>(
  (ref) => HomeWidgetSyncService(),
);
