import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spacetrade/app/router/app_router.dart';
import 'package:spacetrade/app/theme/app_theme.dart';
import 'package:spacetrade/app/theme/theme_notifier.dart';

class TapPayApp extends ConsumerWidget {
  const TapPayApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'TapPay',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeMode,
      routerConfig: router,
      // No-ops unless a DevicePreview ancestor is enabled (debug only).
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
    );
  }
}
