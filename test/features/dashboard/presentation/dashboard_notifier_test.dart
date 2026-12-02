import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spacetrade/features/dashboard/data/account_repository_provider.dart';
import 'package:spacetrade/features/dashboard/data/fake_account_repository.dart';
import 'package:spacetrade/features/dashboard/domain/account_repository.dart';
import 'package:spacetrade/features/dashboard/domain/account_summary.dart';
import 'package:spacetrade/features/dashboard/presentation/dashboard_notifier.dart';
import 'package:spacetrade/features/dashboard/presentation/dashboard_state.dart';
import 'package:spacetrade/features/widgets_bridge/data/widget_sync_service_provider.dart';
import 'package:spacetrade/features/widgets_bridge/domain/widget_sync_service.dart';

class _StubRepository implements AccountRepository {
  _StubRepository(this._fetch);

  final Future<AccountSummary> Function() _fetch;

  @override
  Future<AccountSummary> fetchSummary() => _fetch();

  @override
  Future<AccountSummary> applyTransaction({
    required int amountMinor,
    required String title,
  }) =>
      throw UnimplementedError();
}

class _RecordingWidgetSync implements WidgetSyncService {
  final List<AccountSummary> synced = [];

  @override
  Future<void> sync(AccountSummary summary) async => synced.add(summary);
}

(ProviderContainer, _RecordingWidgetSync) _setUp(AccountRepository repository) {
  final widgetSync = _RecordingWidgetSync();
  final container = ProviderContainer(
    overrides: [
      accountRepositoryProvider.overrideWithValue(repository),
      widgetSyncServiceProvider.overrideWithValue(widgetSync),
    ],
  );
  addTearDown(container.dispose);
  return (container, widgetSync);
}

void main() {
  test('starts loading, then shows the account and syncs the widget', () async {
    final (container, widgetSync) =
        _setUp(FakeAccountRepository(latency: Duration.zero));

    expect(container.read(dashboardProvider), isA<DashboardLoading>());
    await pumpEventQueue();

    final state = container.read(dashboardProvider);
    expect(state, isA<DashboardSuccess>());
    expect((state as DashboardSuccess).summary.balanceMinor, 1250000);
    expect(widgetSync.synced.single.balanceMinor, 1250000);
  });

  test('is empty when the account has no transactions', () async {
    final (container, _) = _setUp(
      _StubRepository(() async => const AccountSummary(balanceMinor: 0)),
    );

    container.read(dashboardProvider);
    await pumpEventQueue();

    expect(container.read(dashboardProvider), isA<DashboardEmpty>());
  });

  test('fails when loading throws', () async {
    final (container, widgetSync) = _setUp(
      _StubRepository(() async => throw Exception('network down')),
    );

    container.read(dashboardProvider);
    await pumpEventQueue();

    expect(container.read(dashboardProvider), isA<DashboardFailure>());
    expect(widgetSync.synced, isEmpty);
  });

  test('simulateBalanceChange applies a transaction and syncs the widget',
      () async {
    final (container, widgetSync) =
        _setUp(FakeAccountRepository(latency: Duration.zero));
    container.read(dashboardProvider);
    await pumpEventQueue();

    await container.read(dashboardProvider.notifier).simulateBalanceChange();

    final state = container.read(dashboardProvider) as DashboardSuccess;
    final transaction = state.summary.lastTransaction!;
    expect(state.isUpdating, isFalse);
    expect(transaction.title, startsWith('Demo'));
    expect(state.summary.balanceMinor, 1250000 + transaction.amountMinor);
    expect(widgetSync.synced.last, state.summary);
  });

  test('refresh keeps the simulated balance', () async {
    final (container, _) = _setUp(FakeAccountRepository(latency: Duration.zero));
    container.read(dashboardProvider);
    await pumpEventQueue();
    final notifier = container.read(dashboardProvider.notifier);

    await notifier.simulateBalanceChange();
    final changed = (container.read(dashboardProvider) as DashboardSuccess)
        .summary
        .balanceMinor;
    await notifier.refresh();

    final state = container.read(dashboardProvider) as DashboardSuccess;
    expect(state.summary.balanceMinor, changed);
  });
}
