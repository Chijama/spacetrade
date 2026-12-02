import 'dart:math' show Random;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spacetrade/app/router/app_routes.dart';
import 'package:spacetrade/app/theme/app_theme.dart';
import 'package:spacetrade/core/storage/storage_providers.dart';
import 'package:spacetrade/core/utils/currency.dart';
import 'package:spacetrade/features/dashboard/data/account_repository_provider.dart';
import 'package:spacetrade/features/dashboard/data/fake_account_repository.dart';
import 'package:spacetrade/features/dashboard/domain/wallet.dart';
import 'package:spacetrade/features/dashboard/presentation/dashboard_notifier.dart';
import 'package:spacetrade/features/transfer/data/fake_recipient_directory.dart';
import 'package:spacetrade/features/transfer/data/fake_transfer_repository.dart';
import 'package:spacetrade/features/transfer/data/transfer_providers.dart';
import 'package:spacetrade/features/transfer/domain/recipient.dart';
import 'package:spacetrade/features/transfer/presentation/pin_screen.dart';
import 'package:spacetrade/features/transfer/presentation/transfer_flow_notifier.dart';
import 'package:spacetrade/features/transfer/presentation/transfer_result_screen.dart';
import 'package:spacetrade/features/widgets_bridge/data/widget_sync_service_provider.dart';
import 'package:spacetrade/features/widgets_bridge/domain/widget_sync_service.dart';

class _NoOpWidgetSync implements WidgetSyncService {
  @override
  Future<void> sync(Wallet wallet) async {}
}

const _eunice = Recipient(tapTag: 'eunice', fullName: 'Eunice Okafor');
const _frozen = Recipient(
  tapTag: FakeRecipientDirectory.frozenTapTag,
  fullName: 'Frozen Account',
);

Future<void> _pump(WidgetTester tester, {Recipient recipient = _eunice}) async {
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  final accounts = FakeAccountRepository(latency: Duration.zero);
  final container = ProviderContainer(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(prefs),
      accountRepositoryProvider.overrideWithValue(accounts),
      transferRepositoryProvider.overrideWithValue(
        FakeTransferRepository(
          accounts: accounts,
          latency: Duration.zero,
          random: Random(1),
        ),
      ),
      widgetSyncServiceProvider.overrideWithValue(_NoOpWidgetSync()),
    ],
  );
  addTearDown(container.dispose);
  container.read(dashboardProvider);
  container.read(transferFlowProvider.notifier)
    ..start(recipient)
    ..setAmount(500000, Currency.ngn);

  final router = GoRouter(
    initialLocation: AppRoutes.sendPin,
    routes: [
      GoRoute(path: AppRoutes.sendPin, builder: (_, _) => const PinScreen()),
      GoRoute(
        path: AppRoutes.sendResult,
        builder: (_, _) => const TransferResultScreen(),
      ),
      GoRoute(
        path: AppRoutes.dashboard,
        builder: (_, _) => const Scaffold(body: Text('dashboard-route')),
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
}

Future<void> _enterPin(WidgetTester tester, String pin) async {
  for (final d in pin.split('')) {
    await tester.tap(find.text(d));
    await tester.pump();
  }
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('a wrong PIN shows an error and lets the user retry', (
    tester,
  ) async {
    await _pump(tester);

    await _enterPin(tester, '1111');

    expect(find.text(PinScreen.incorrectPinMessage), findsOneWidget);
    expect(find.text('Confirm PIN'), findsOneWidget);
  });

  testWidgets('the right PIN shows the success screen with a reference', (
    tester,
  ) async {
    await _pump(tester);

    await _enterPin(tester, FakeTransferRepository.mockPin);

    expect(find.text('Transfer successful'), findsOneWidget);
    expect(find.text('You sent ₦5,000.00 to Eunice Okafor'), findsOneWidget);
    expect(find.textContaining(RegExp(r'^TP-\d{8}-')), findsOneWidget);
    expect(find.text('₦5,010.00'), findsOneWidget); // total debit

    await tester.tap(find.text('Back to home'));
    await tester.pumpAndSettle();
    expect(find.text('dashboard-route'), findsOneWidget);
  });

  testWidgets('a refused transfer shows the failure screen and Try again', (
    tester,
  ) async {
    await _pump(tester, recipient: _frozen);

    await _enterPin(tester, FakeTransferRepository.mockPin);

    expect(find.text('Transfer failed'), findsOneWidget);
    expect(find.textContaining("@frozen can't receive money"), findsOneWidget);

    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(find.text('Confirm PIN'), findsOneWidget);
  });
}
