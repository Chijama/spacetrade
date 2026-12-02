import 'package:flutter/material.dart';
import 'package:spacetrade/app/theme/app_text_styles.dart';
import 'package:spacetrade/app/theme/theme_mode_selector.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('TapPay', style: context.textStyles.displayLarge),
            const SizedBox(height: 24),
            const ThemeModeSelector(),
          ],
        ),
      ),
    );
  }
}
