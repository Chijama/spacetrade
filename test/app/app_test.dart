import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spacetrade/app/app.dart';
import 'package:spacetrade/app/theme/theme_notifier.dart';
import 'package:spacetrade/core/storage/storage_providers.dart';

void main() {
  testWidgets('app builds and applies the saved theme mode', (tester) async {
    SharedPreferences.setMockInitialValues({ThemeNotifier.storageKey: 'dark'});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
        child: const TapPayApp(),
      ),
    );

    expect(find.text('TapPay'), findsOneWidget);
    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.themeMode, ThemeMode.dark);
  });
}
