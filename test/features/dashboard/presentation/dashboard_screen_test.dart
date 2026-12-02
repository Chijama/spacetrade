import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spacetrade/app/theme/app_theme.dart';
import 'package:spacetrade/core/storage/storage_providers.dart';
import 'package:spacetrade/features/dashboard/data/account_repository_provider.dart';
import 'package:spacetrade/features/dashboard/data/fake_account_repository.dart';
import 'package:spacetrade/features/dashboard/domain/account_repository.dart';
import 'package:spacetrade/features/dashboard/domain/account_summary.dart';
import 'package:spacetrade/features/dashboard/presentation/dashboard_screen.dart';
import 'package:spacetrade/features/widgets_bridge/data/widget_sync_service_provider.dart';
import 'package:spacetrade/features/widgets_bridge/domain/widget_sync_service.dart';

class _FailingRepository implements AccountRepository {
  @override
  Future<AccountSummary> fetchSummary() async => throw Exception('down');

  @override
  Future<AccountSummary> applyTransaction({
    required int amountMinor,
    required String title,
  }) =>
      throw UnimplementedError();
}

class _NoOpWidgetSync implements WidgetSyncService {
  @override
  Future<void> sync(AccountSummary summary) async {}
}

Future<void> _pump(WidgetTester tester, AccountRepository repository) async {
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        accountRepositoryProvider.overrideWithValue(repository),
        widgetSyncServiceProvider.overrideWithValue(_NoOpWidgetSync()),
      ],
      child: MaterialApp(
        theme: AppTheme.light,
        home: const DashboardScreen(),
      ),
    ),
  );
}

void main() {
  testWidgets('shows a spinner, then the balance and last transaction', (
    tester,
  ) async {
    await _pump(tester, FakeAccountRepository(latency: Duration.zero));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    await tester.pumpAndSettle();

    expect(find.text(r'$12,500.00'), findsOneWidget);
    expect(find.text('Salary'), findsOneWidget);
  });

  testWidgets('the demo button changes the balance', (tester) async {
    await _pump(tester, FakeAccountRepository(latency: Duration.zero));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Simulate balance change (demo)'));
    await tester.pumpAndSettle();

    expect(find.text(r'$12,500.00'), findsNothing);
    expect(find.text('Salary'), findsNothing);
  });

  testWidgets('shows the error message and a retry button on failure', (
    tester,
  ) async {
    await _pump(tester, _FailingRepository());
    await tester.pumpAndSettle();

    expect(
      find.text('Could not load your account. Try again.'),
      findsOneWidget,
    );
    expect(find.text('Retry'), findsOneWidget);
  });
}
