import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_text_styles.dart';

class AppTheme {
  const AppTheme._();

  static final ThemeData light = _build(
    brightness: Brightness.light,
    colors: AppColors.light,
    textStyles: AppTextStyles.light,
  );

  static final ThemeData dark = _build(
    brightness: Brightness.dark,
    colors: AppColors.dark,
    textStyles: AppTextStyles.dark,
  );

  static ThemeData _build({
    required Brightness brightness,
    required AppColors colors,
    required AppTextStyles textStyles,
  }) {
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      fontFamily: AppTextStyles.fontFamily,
      scaffoldBackgroundColor: colors.bgSurface,
      colorScheme: ColorScheme(
        brightness: brightness,
        primary: colors.bgBrand,
        onPrimary: colors.textOnBrand,
        secondary: colors.bgBrand,
        onSecondary: colors.textOnBrand,
        error: colors.error,
        onError: colors.textOnBrand,
        surface: colors.bgCard,
        onSurface: colors.textPrimary,
      ),
      dividerTheme: DividerThemeData(color: colors.borderDefault),
      extensions: [colors, textStyles],
    );
  }
}
