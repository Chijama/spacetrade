import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spacetrade/features/dashboard/data/account_repository_provider.dart';
import 'package:spacetrade/features/dashboard/presentation/dashboard_state.dart';

final dashboardProvider =
    NotifierProvider<DashboardNotifier, DashboardState>(DashboardNotifier.new);

class DashboardNotifier extends Notifier<DashboardState> {
  @override
  DashboardState build() {
    unawaited(_load());
    return const DashboardLoading();
  }

  Future<void> refresh() {
    state = const DashboardLoading();
    return _load();
  }

  Future<void> _load() async {
    try {
      final summary = await ref.read(accountRepositoryProvider).fetchSummary();
      if (!ref.mounted) return;
      state = summary.lastTransaction == null
          ? const DashboardEmpty()
          : DashboardSuccess(summary);
    } catch (_) {
      if (!ref.mounted) return;
      state = const DashboardFailure('Could not load your account. Try again.');
    }
  }
}
