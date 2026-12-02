import 'dart:async';
import 'dart:math';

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

  /// TEMP: demo only, until the transfer feature exists. Adds a random
  /// amount (1.00 to 500.99) to the [currency] wallet.
  Future<void> simulateCredit(Currency currency) =>
      _apply(currency, isDebit: false);

  /// TEMP: demo only. Takes a random amount, never more than the balance,
  /// from the [currency] wallet. Does nothing if the wallet is empty.
  Future<void> simulateDebit(Currency currency) =>
      _apply(currency, isDebit: true);

  Future<void> _apply(Currency currency, {required bool isDebit}) async {
    final current = state;
    if (current is! DashboardSuccess || current.isUpdating) return;
    final balance = current.summary.walletFor(currency).balanceMinor;
    if (isDebit && balance <= 0) return;

    final amountMinor = isDebit
        ? -(1 + _random.nextInt(min(balance, 50000)))
        : 100 + _random.nextInt(50000);

    state = DashboardSuccess(current.summary, isUpdating: true);
    try {
      final summary =
          await ref.read(accountRepositoryProvider).applyTransaction(
                currency: currency,
                amountMinor: amountMinor,
                title: isDebit ? 'Demo debit' : 'Demo credit',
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
