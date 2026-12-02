import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spacetrade/app/theme/app_theme.dart';
import 'package:spacetrade/core/storage/storage_providers.dart';
import 'package:spacetrade/core/utils/currency.dart';
import 'package:spacetrade/features/dashboard/data/account_repository_provider.dart';
import 'package:spacetrade/features/dashboard/data/fake_account_repository.dart';
import 'package:spacetrade/features/dashboard/domain/account_repository.dart';
import 'package:spacetrade/features/dashboard/domain/account_summary.dart';
import 'package:spacetrade/features/dashboard/domain/wallet.dart';
import 'package:spacetrade/features/dashboard/presentation/dashboard_screen.dart';
import 'package:spacetrade/features/dashboard/presentation/widgets/transactions_section.dart';
import 'package:spacetrade/features/widgets_bridge/data/widget_sync_service_provider.dart';
import 'package:spacetrade/features/widgets_bridge/domain/widget_sync_service.dart';

class _FailingRepository implements AccountRepository {
  @override
  Future<AccountSummary> fetchSummary() async => throw Exception('down');

  @override
  Future<AccountSummary> applyTransaction({
    required Currency currency,
    required int amountMinor,
    required String title,
    String? id,
    String? note,
  }) =>
      throw UnimplementedError();
}

class _NoOpWidgetSync implements WidgetSyncService {
  @override
  Future<void> sync(Wallet wallet) async {}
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
  testWidgets('shows a spinner, then the NGN wallet with the empty state', (
    tester,
  ) async {
    await _pump(tester, FakeAccountRepository(latency: Duration.zero));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    await tester.pumpAndSettle();

    expect(find.text('Hi, Jimmy'), findsOneWidget);
    expect(find.text('₦6,000,000.00'), findsOneWidget);
    expect(find.text(TransactionsSection.emptyMessage), findsOneWidget);
    expect(find.text('Complete your account setup'), findsOneWidget);
  });

  testWidgets('the eye button hides and shows the balance', (tester) async {
    await _pump(tester, FakeAccountRepository(latency: Duration.zero));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Hide balance'));
    await tester.pump();
    expect(find.text('₦6,000,000.00'), findsNothing);
    expect(find.text('₦ ••••••'), findsOneWidget);

    await tester.tap(find.byTooltip('Show balance'));
    await tester.pump();
    expect(find.text('₦6,000,000.00'), findsOneWidget);
  });

  testWidgets('Add Money changes the balance and shows the transaction', (
    tester,
  ) async {
    await _pump(tester, FakeAccountRepository(latency: Duration.zero));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Add Money'));
    await tester.pumpAndSettle();

    expect(find.text('₦6,000,000.00'), findsNothing);
    expect(find.text('Demo credit'), findsOneWidget);
    expect(find.text(TransactionsSection.emptyMessage), findsNothing);
  });

  testWidgets('picking USD in the currency sheet switches the wallet', (
    tester,
  ) async {
    await _pump(tester, FakeAccountRepository(latency: Duration.zero));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Change currency'));
    await tester.pumpAndSettle();
    expect(find.text('Select Currency'), findsOneWidget);

    await tester.tap(find.text('United States Dollar (USD)'));
    await tester.pumpAndSettle();

    expect(find.text('Select Currency'), findsNothing);
    expect(find.text(r'$12,500.00'), findsOneWidget);
    expect(find.text('Salary'), findsOneWidget);
  });

  testWidgets('the more button opens the quick actions sheet', (
    tester,
  ) async {
    await _pump(tester, FakeAccountRepository(latency: Duration.zero));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('More actions'));
    await tester.pumpAndSettle();
    expect(find.text('Swap Currencies'), findsOneWidget);

    await tester.tap(find.text('Account Statement'));
    await tester.pumpAndSettle();
    expect(find.text('Swap Currencies'), findsNothing);
    expect(find.text('Account Statement is coming soon'), findsOneWidget);
  });

  testWidgets('Send Money opens the send options sheet', (tester) async {
    await _pump(tester, FakeAccountRepository(latency: Duration.zero));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Send Money'));
    await tester.pumpAndSettle();

    expect(find.text('Send money to a TapPay user'), findsOneWidget);
    expect(find.text('Send to bank'), findsOneWidget);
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
