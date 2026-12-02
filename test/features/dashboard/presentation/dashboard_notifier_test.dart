import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spacetrade/features/dashboard/data/account_repository_provider.dart';
import 'package:spacetrade/features/dashboard/data/fake_account_repository.dart';
import 'package:spacetrade/features/dashboard/domain/account_repository.dart';
import 'package:spacetrade/features/dashboard/domain/account_summary.dart';
import 'package:spacetrade/features/dashboard/presentation/dashboard_notifier.dart';
import 'package:spacetrade/features/dashboard/presentation/dashboard_state.dart';

class _StubRepository implements AccountRepository {
  _StubRepository(this._fetch);

  final Future<AccountSummary> Function() _fetch;

  @override
  Future<AccountSummary> fetchSummary() => _fetch();
}

ProviderContainer _container(AccountRepository repository) {
  final container = ProviderContainer(
    overrides: [accountRepositoryProvider.overrideWithValue(repository)],
  );
  addTearDown(container.dispose);
  return container;
}

void main() {
  test('starts loading, then shows the account', () async {
    final container = _container(FakeAccountRepository(latency: Duration.zero));

    expect(container.read(dashboardProvider), isA<DashboardLoading>());
    await pumpEventQueue();

    final state = container.read(dashboardProvider);
    expect(state, isA<DashboardSuccess>());
    expect((state as DashboardSuccess).summary.balanceMinor, 1250000);
  });

  test('is empty when the account has no transactions', () async {
    final container = _container(
      _StubRepository(
        () async => const AccountSummary(balanceMinor: 0),
      ),
    );

    container.read(dashboardProvider);
    await pumpEventQueue();

    expect(container.read(dashboardProvider), isA<DashboardEmpty>());
  });

  test('fails when loading throws', () async {
    final container = _container(
      _StubRepository(() async => throw Exception('network down')),
    );

    container.read(dashboardProvider);
    await pumpEventQueue();

    expect(container.read(dashboardProvider), isA<DashboardFailure>());
  });
}
