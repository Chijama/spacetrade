import 'dart:async';
import 'dart:math' show Random;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spacetrade/core/utils/currency.dart';
import 'package:spacetrade/features/dashboard/data/account_repository_provider.dart';
import 'package:spacetrade/features/dashboard/domain/account_summary.dart';
import 'package:spacetrade/features/dashboard/presentation/dashboard_state.dart';
import 'package:spacetrade/features/dashboard/presentation/selected_currency_notifier.dart';
import 'package:spacetrade/features/widgets_bridge/data/widget_sync_service_provider.dart';

final dashboardProvider =
    NotifierProvider<DashboardNotifier, DashboardState>(DashboardNotifier.new);

class DashboardNotifier extends Notifier<DashboardState> {
  final Random _random = Random();

  @override
  DashboardState build() {
    // The widget shows the selected wallet, so switching currency resyncs it.
    ref.listen(selectedCurrencyProvider, (_, _) {
      if (state case DashboardSuccess(:final summary)) _syncWidget(summary);
    });
    unawaited(_load());
    return const DashboardLoading();
  }

  Future<void> refresh() {
    state = const DashboardLoading();
    return _load();
  }

  /// Demo top-up behind Add Money (the brief doesn't need a funding journey).
  /// Adds a random amount (1.00 to 500.99) to the [currency] wallet, so the
  /// balance and home widget can be shown changing.
  Future<void> simulateCredit(Currency currency) async {
    final current = state;
    if (current is! DashboardSuccess || current.isUpdating) return;

    state = DashboardSuccess(current.summary, isUpdating: true);
    try {
      final summary =
          await ref.read(accountRepositoryProvider).applyTransaction(
                currency: currency,
                amountMinor: 100 + _random.nextInt(50000),
                title: 'Demo credit',
              );
      if (!ref.mounted) return;
      _publish(summary);
    } catch (_) {
      if (!ref.mounted) return;
      state = DashboardSuccess(current.summary);
    }
  }

  /// Shows a summary that changed elsewhere (a completed transfer), so the
  /// balance, history and home widget update without refetching.
  void applySummary(AccountSummary summary) => _publish(summary);

  Future<void> _load() async {
    try {
      final summary = await ref.read(accountRepositoryProvider).fetchSummary();
      if (!ref.mounted) return;
      _publish(summary);
    } catch (_) {
      if (!ref.mounted) return;
      state = const DashboardFailure('Could not load your account. Try again.');
    }
  }

  /// Shows [summary] and sends the selected wallet to the home screen widget.
  void _publish(AccountSummary summary) {
    state = DashboardSuccess(summary);
    _syncWidget(summary);
  }

  void _syncWidget(AccountSummary summary) {
    final wallet = summary.walletFor(ref.read(selectedCurrencyProvider));
    unawaited(ref.read(widgetSyncServiceProvider).sync(wallet));
  }
}
