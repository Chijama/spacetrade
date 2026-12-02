import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spacetrade/core/storage/storage_providers.dart';
import 'package:spacetrade/core/utils/currency.dart';
import 'package:spacetrade/features/dashboard/data/account_repository_provider.dart';
import 'package:spacetrade/features/dashboard/data/fake_account_repository.dart';
import 'package:spacetrade/features/dashboard/domain/account_repository.dart';
import 'package:spacetrade/features/dashboard/domain/account_summary.dart';
import 'package:spacetrade/features/dashboard/domain/wallet.dart';
import 'package:spacetrade/features/dashboard/presentation/dashboard_notifier.dart';
import 'package:spacetrade/features/dashboard/presentation/dashboard_state.dart';
import 'package:spacetrade/features/dashboard/presentation/selected_currency_notifier.dart';
import 'package:spacetrade/features/widgets_bridge/data/widget_sync_service_provider.dart';
import 'package:spacetrade/features/widgets_bridge/domain/widget_sync_service.dart';

class _StubRepository implements AccountRepository {
  _StubRepository(this._fetch);

  final Future<AccountSummary> Function() _fetch;

  @override
  Future<AccountSummary> fetchSummary() => _fetch();

  @override
  Future<AccountSummary> applyTransaction({
    required Currency currency,
    required int amountMinor,
    required String title,
  }) =>
      throw UnimplementedError();
}

class _RecordingWidgetSync implements WidgetSyncService {
  final List<Wallet> synced = [];

  @override
  Future<void> sync(Wallet wallet) async => synced.add(wallet);
}

Future<(ProviderContainer, _RecordingWidgetSync)> _setUp(
  AccountRepository repository,
) async {
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  final widgetSync = _RecordingWidgetSync();
  final container = ProviderContainer(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(prefs),
      accountRepositoryProvider.overrideWithValue(repository),
      widgetSyncServiceProvider.overrideWithValue(widgetSync),
    ],
  );
  addTearDown(container.dispose);
  return (container, widgetSync);
}

DashboardSuccess _success(ProviderContainer container) =>
    container.read(dashboardProvider) as DashboardSuccess;

void main() {
  test('starts loading, then shows the account and syncs the NGN wallet',
      () async {
    final (container, widgetSync) =
        await _setUp(FakeAccountRepository(latency: Duration.zero));

    expect(container.read(dashboardProvider), isA<DashboardLoading>());
    await pumpEventQueue();

    expect(
      _success(container).summary.walletFor(Currency.ngn).balanceMinor,
      600000000,
    );
    expect(widgetSync.synced.single.currency, Currency.ngn);
    expect(widgetSync.synced.single.balanceMinor, 600000000);
  });

  test('loads successfully even when no wallet has transactions', () async {
    final (container, _) = await _setUp(
      _StubRepository(
        () async => const AccountSummary(displayName: 'Jimmy', wallets: []),
      ),
    );

    container.read(dashboardProvider);
    await pumpEventQueue();

    final wallet = _success(container).summary.walletFor(Currency.ngn);
    expect(wallet.hasTransactions, isFalse);
    expect(wallet.balanceMinor, 0);
  });

  test('fails when loading throws', () async {
    final (container, widgetSync) = await _setUp(
      _StubRepository(() async => throw Exception('network down')),
    );

    container.read(dashboardProvider);
    await pumpEventQueue();

    expect(container.read(dashboardProvider), isA<DashboardFailure>());
    expect(widgetSync.synced, isEmpty);
  });

  test('simulateCredit adds to that wallet only and syncs the widget',
      () async {
    final (container, widgetSync) =
        await _setUp(FakeAccountRepository(latency: Duration.zero));
    container.read(dashboardProvider);
    await pumpEventQueue();

    await container
        .read(dashboardProvider.notifier)
        .simulateCredit(Currency.ngn);

    final state = _success(container);
    final ngn = state.summary.walletFor(Currency.ngn);
    expect(state.isUpdating, isFalse);
    expect(ngn.lastTransaction!.title, 'Demo credit');
    expect(ngn.lastTransaction!.amountMinor, greaterThan(0));
    expect(ngn.balanceMinor, 600000000 + ngn.lastTransaction!.amountMinor);
    expect(state.summary.walletFor(Currency.usd).balanceMinor, 1250000);
    expect(widgetSync.synced.last, ngn);
  });

  test('simulateDebit never takes more than the balance', () async {
    final (container, _) =
        await _setUp(FakeAccountRepository(latency: Duration.zero));
    container.read(dashboardProvider);
    await pumpEventQueue();

    await container.read(dashboardProvider.notifier).simulateDebit(Currency.gbp);

    final gbp = _success(container).summary.walletFor(Currency.gbp);
    expect(gbp.lastTransaction!.amountMinor, lessThan(0));
    expect(gbp.balanceMinor, greaterThanOrEqualTo(0));
  });

  test('simulateDebit does nothing on an empty wallet', () async {
    final (container, _) = await _setUp(
      _StubRepository(
        () async => const AccountSummary(displayName: 'Jimmy', wallets: []),
      ),
    );
    container.read(dashboardProvider);
    await pumpEventQueue();

    // The stub throws if applyTransaction is reached.
    await container.read(dashboardProvider.notifier).simulateDebit(Currency.ngn);

    expect(_success(container).isUpdating, isFalse);
  });

  test('switching currency resyncs the widget with the new wallet', () async {
    final (container, widgetSync) =
        await _setUp(FakeAccountRepository(latency: Duration.zero));
    container.read(dashboardProvider);
    await pumpEventQueue();

    await container
        .read(selectedCurrencyProvider.notifier)
        .select(Currency.usd);

    expect(widgetSync.synced.last.currency, Currency.usd);
    expect(widgetSync.synced.last.balanceMinor, 1250000);
  });

  test('refresh keeps the simulated balance', () async {
    final (container, _) =
        await _setUp(FakeAccountRepository(latency: Duration.zero));
    container.read(dashboardProvider);
    await pumpEventQueue();
    final notifier = container.read(dashboardProvider.notifier);

    await notifier.simulateCredit(Currency.usd);
    final changed =
        _success(container).summary.walletFor(Currency.usd).balanceMinor;
    await notifier.refresh();

    expect(
      _success(container).summary.walletFor(Currency.usd).balanceMinor,
      changed,
    );
  });
}
