import 'package:flutter/material.dart';
import 'package:spacetrade/app/theme/app_text_styles.dart';
import 'package:spacetrade/app/theme/theme_mode_selector.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textStyles = context.textStyles;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text('Settings', style: textStyles.subHeadingBold),
            const SizedBox(height: 24),
            Text('Appearance', style: textStyles.captionMedium),
            const SizedBox(height: 8),
            const ThemeModeSelector(),
          ],
        ),
      ),
    );
  }
}
