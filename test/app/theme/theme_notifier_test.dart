import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spacetrade/app/theme/theme_notifier.dart';
import 'package:spacetrade/core/storage/storage_providers.dart';

Future<(ProviderContainer, SharedPreferences)> _setUp(
  Map<String, Object> saved,
) async {
  SharedPreferences.setMockInitialValues(saved);
  final prefs = await SharedPreferences.getInstance();
  final container = ProviderContainer(
    overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
  );
  addTearDown(container.dispose);
  return (container, prefs);
}

void main() {
  test('defaults to system when nothing is saved', () async {
    final (container, _) = await _setUp({});

    expect(container.read(themeModeProvider), ThemeMode.system);
  });

  test('falls back to system when the saved value is unknown', () async {
    final (container, _) = await _setUp({ThemeNotifier.storageKey: 'blue'});

    expect(container.read(themeModeProvider), ThemeMode.system);
  });

  test('restores a saved mode', () async {
    final (container, _) = await _setUp({ThemeNotifier.storageKey: 'dark'});

    expect(container.read(themeModeProvider), ThemeMode.dark);
  });

  test('setMode updates the state and saves it', () async {
    final (container, prefs) = await _setUp({});

    await container.read(themeModeProvider.notifier).setMode(ThemeMode.light);

    expect(container.read(themeModeProvider), ThemeMode.light);
    expect(prefs.getString(ThemeNotifier.storageKey), 'light');
  });
}
