import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spacetrade/app/app.dart';
import 'package:spacetrade/core/storage/storage_providers.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();

  runApp(
    ProviderScope(
      overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
      // Debug-only device frame for checking layouts across screen sizes.
      // Inside ProviderScope so app state survives switching devices.
      child: DevicePreview(
        enabled: !kReleaseMode,
        builder: (_) => const TapPayApp(),
      ),
    ),
  );
}
