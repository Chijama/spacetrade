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

  static OutlineInputBorder _outline(Color color, {double width = 1}) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: color, width: width),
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
      inputDecorationTheme: InputDecorationTheme(
        isDense: true,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        hintStyle: textStyles.captionRegular.copyWith(
          color: colors.textDisabled,
        ),
        errorStyle: textStyles.captionRegular.copyWith(
          color: colors.textError,
        ),
        border: _outline(colors.borderDefault),
        enabledBorder: _outline(colors.borderDefault),
        disabledBorder: _outline(colors.bgDisabled),
        focusedBorder: _outline(colors.borderFocus, width: 1.5),
        errorBorder: _outline(colors.borderError),
        focusedErrorBorder: _outline(colors.borderError, width: 1.5),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: colors.bgCard,
        dragHandleColor: colors.borderDefault,
        showDragHandle: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: colors.bgCard,
        indicatorColor: Colors.transparent,
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            color: states.contains(WidgetState.selected)
                ? colors.iconBrand
                : colors.iconSecondary,
          ),
        ),
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => textStyles.captionMedium.copyWith(
            color: states.contains(WidgetState.selected)
                ? colors.iconBrand
                : colors.iconSecondary,
          ),
        ),
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: colors.bgCard,
        indicatorColor: Colors.transparent,
        selectedIconTheme: IconThemeData(color: colors.iconBrand),
        unselectedIconTheme: IconThemeData(color: colors.iconSecondary),
        selectedLabelTextStyle:
            textStyles.captionMedium.copyWith(color: colors.iconBrand),
        unselectedLabelTextStyle: textStyles.captionMedium,
      ),
      extensions: [colors, textStyles],
    );
  }
}
