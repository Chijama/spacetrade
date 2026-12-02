import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spacetrade/app/shell/home_shell.dart';
import 'package:spacetrade/app/theme/app_theme.dart';
import 'package:spacetrade/app/theme/theme_mode_selector.dart';
import 'package:spacetrade/core/storage/storage_providers.dart';
import 'package:spacetrade/features/dashboard/data/account_repository_provider.dart';
import 'package:spacetrade/features/dashboard/data/fake_account_repository.dart';
import 'package:spacetrade/features/dashboard/domain/wallet.dart';
import 'package:spacetrade/features/widgets_bridge/data/widget_sync_service_provider.dart';
import 'package:spacetrade/features/widgets_bridge/domain/widget_sync_service.dart';

class _NoOpWidgetSync implements WidgetSyncService {
  @override
  Future<void> sync(Wallet wallet) async {}
}

Future<void> _pump(WidgetTester tester, Size size) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        accountRepositoryProvider.overrideWithValue(
          FakeAccountRepository(latency: Duration.zero),
        ),
        widgetSyncServiceProvider.overrideWithValue(_NoOpWidgetSync()),
      ],
      child: MaterialApp(theme: AppTheme.light, home: const HomeShell()),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('phone width uses a bottom navigation bar', (tester) async {
    await _pump(tester, const Size(390, 844));

    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationRail), findsNothing);
    expect(find.text('₦6,000,000.00'), findsOneWidget);
  });

  testWidgets('tablet width uses a navigation rail', (tester) async {
    await _pump(tester, const Size(1024, 768));

    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
  });

  testWidgets('the Settings tab shows the theme selector', (tester) async {
    await _pump(tester, const Size(390, 844));

    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();

    expect(find.byType(ThemeModeSelector), findsOneWidget);
  });
}
