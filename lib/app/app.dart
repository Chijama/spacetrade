import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spacetrade/app/theme/app_theme.dart';
import 'package:spacetrade/app/theme/theme_notifier.dart';
import 'package:spacetrade/features/dashboard/presentation/dashboard_screen.dart';

class TapPayApp extends ConsumerWidget {
  const TapPayApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);

    return MaterialApp(
      title: 'TapPay',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeMode,
      home: const DashboardScreen(),
    );
  }
}
