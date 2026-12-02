import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spacetrade/app/router/app_routes.dart';
import 'package:spacetrade/app/theme/app_theme.dart';
import 'package:spacetrade/core/storage/storage_providers.dart';
import 'package:spacetrade/core/widgets/numeric_keypad.dart';
import 'package:spacetrade/features/dashboard/data/account_repository_provider.dart';
import 'package:spacetrade/features/dashboard/data/fake_account_repository.dart';
import 'package:spacetrade/features/dashboard/domain/wallet.dart';
import 'package:spacetrade/features/dashboard/presentation/selected_currency_notifier.dart';
import 'package:spacetrade/features/transfer/domain/recipient.dart';
import 'package:spacetrade/features/transfer/presentation/amount_screen.dart';
import 'package:spacetrade/features/transfer/presentation/transfer_flow_notifier.dart';
import 'package:spacetrade/features/widgets_bridge/data/widget_sync_service_provider.dart';
import 'package:spacetrade/features/widgets_bridge/domain/widget_sync_service.dart';

class _NoOpWidgetSync implements WidgetSyncService {
  @override
  Future<void> sync(Wallet wallet) async {}
}

const _eunice = Recipient(tapTag: 'eunice', fullName: 'Eunice Okafor');

Future<ProviderContainer> _pump(
  WidgetTester tester, {
  String currency = 'ngn',
}) async {
  SharedPreferences.setMockInitialValues({
    SelectedCurrencyNotifier.storageKey: currency,
  });
  final prefs = await SharedPreferences.getInstance();
  final container = ProviderContainer(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(prefs),
      accountRepositoryProvider.overrideWithValue(
        FakeAccountRepository(latency: Duration.zero),
      ),
      widgetSyncServiceProvider.overrideWithValue(_NoOpWidgetSync()),
    ],
  );
  addTearDown(container.dispose);
  container.read(transferFlowProvider.notifier).start(_eunice);

  final router = GoRouter(
    initialLocation: AppRoutes.sendAmount,
    routes: [
      GoRoute(
        path: AppRoutes.sendAmount,
        builder: (_, _) => const AmountScreen(),
      ),
      GoRoute(
        path: AppRoutes.sendPin,
        builder: (_, _) => const Scaffold(body: Text('pin-route')),
      ),
    ],
  );
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp.router(theme: AppTheme.light, routerConfig: router),
    ),
  );
  await tester.pumpAndSettle();
  return container;
}

Future<void> _type(WidgetTester tester, String digits) async {
  for (final d in digits.split('')) {
    await tester.tap(find.text(d));
  }
  await tester.pump();
}

bool _confirmEnabled(WidgetTester tester) => tester
    .widget<FilledButton>(
      find.ancestor(
        of: find.text('Confirm'),
        matching: find.byType(FilledButton),
      ),
    )
    .enabled;

void main() {
  testWidgets('shows the recipient and blocks an empty amount', (
    tester,
  ) async {
    await _pump(tester);

    expect(find.text('Eunice Okafor'), findsOneWidget);
    expect(find.text('TapTag - @eunice'), findsOneWidget);
    expect(find.text('₦0.00'), findsOneWidget);
    expect(_confirmEnabled(tester), isFalse);
  });

  testWidgets('typing builds whole units and backspace removes a digit', (
    tester,
  ) async {
    await _pump(tester);

    await _type(tester, '5000');
    expect(find.text('₦5,000.00'), findsOneWidget);
    expect(find.textContaining('Fee: ₦10.00'), findsOneWidget);
    expect(_confirmEnabled(tester), isTrue);

    await tester.tap(find.byTooltip(NumericKeypad.backspaceTooltip));
    await tester.pump();
    expect(find.text('₦500.00'), findsOneWidget);
  });

  testWidgets('more than the balance shows an error and blocks Confirm', (
    tester,
  ) async {
    // GBP wallet holds £420.00.
    await _pump(tester, currency: 'gbp');

    await _type(tester, '500');

    expect(find.textContaining('is more than your £420.00 balance'),
        findsOneWidget);
    expect(_confirmEnabled(tester), isFalse);
  });

  testWidgets('Confirm shows the summary, then continues to the PIN', (
    tester,
  ) async {
    final container = await _pump(tester);
    await _type(tester, '5000');

    await tester.tap(find.text('Confirm'));
    await tester.pumpAndSettle();

    expect(find.text('Confirm transfer'), findsOneWidget);
    expect(find.text('₦10.00'), findsOneWidget); // fee
    expect(find.text('₦5,010.00'), findsOneWidget); // total debit

    await tester.tap(find.text('Confirm & enter PIN'));
    await tester.pumpAndSettle();

    expect(find.text('pin-route'), findsOneWidget);
    expect(container.read(transferFlowProvider)!.request!.amountMinor, 500000);
  });
}
