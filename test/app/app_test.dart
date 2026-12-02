import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spacetrade/app/app.dart';
import 'package:spacetrade/app/theme/theme_notifier.dart';
import 'package:spacetrade/core/storage/storage_providers.dart';
import 'package:spacetrade/features/onboarding/presentation/onboarding_screen.dart';
import 'package:spacetrade/features/onboarding/presentation/splash_screen.dart';

void main() {
  testWidgets('app starts on splash, applies saved theme, then shows onboarding', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({ThemeNotifier.storageKey: 'dark'});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
        child: const TapPayApp(),
      ),
    );

    expect(find.text('tappay.'), findsOneWidget);
    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.themeMode, ThemeMode.dark);

    // Asset precaching does real I/O, so let it finish outside fake time.
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );
    await tester.pump(SplashScreen.minDuration);
    await tester.pumpAndSettle();

    expect(find.byType(OnboardingScreen), findsOneWidget);
  });
}
