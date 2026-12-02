import 'dart:async';
import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spacetrade/features/dashboard/data/account_repository_provider.dart';
import 'package:spacetrade/features/dashboard/domain/account_summary.dart';
import 'package:spacetrade/features/dashboard/presentation/dashboard_state.dart';
import 'package:spacetrade/features/widgets_bridge/data/widget_sync_service_provider.dart';

final dashboardProvider =
    NotifierProvider<DashboardNotifier, DashboardState>(DashboardNotifier.new);

class DashboardNotifier extends Notifier<DashboardState> {
  final Random _random = Random();

  @override
  DashboardState build() {
    unawaited(_load());
    return const DashboardLoading();
  }

  Future<void> refresh() {
    state = const DashboardLoading();
    return _load();
  }

  /// TEMP: demo only, until the transfer feature exists. Applies a random
  /// credit or debit so the home widget has a balance change to show.
  Future<void> simulateBalanceChange() async {
    final current = state;
    if (current is! DashboardSuccess || current.isUpdating) return;

    state = DashboardSuccess(current.summary, isUpdating: true);
    final amountMinor = _randomAmount(current.summary.balanceMinor);
    try {
      final summary =
          await ref.read(accountRepositoryProvider).applyTransaction(
                amountMinor: amountMinor,
                title: amountMinor > 0 ? 'Demo credit' : 'Demo debit',
              );
      if (!ref.mounted) return;
      _publish(summary);
    } catch (_) {
      if (!ref.mounted) return;
      state = DashboardSuccess(current.summary);
    }
  }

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

  /// Shows [summary] and sends it to the home screen widget.
  void _publish(AccountSummary summary) {
    state = summary.lastTransaction == null
        ? const DashboardEmpty()
        : DashboardSuccess(summary);
    unawaited(ref.read(widgetSyncServiceProvider).sync(summary));
  }

  /// Between 1.00 and 500.99; a debit only if the balance can cover it.
  int _randomAmount(int balanceMinor) {
    final amount = 100 + _random.nextInt(50000);
    final isDebit = _random.nextBool() && amount <= balanceMinor;
    return isDebit ? -amount : amount;
  }
}
