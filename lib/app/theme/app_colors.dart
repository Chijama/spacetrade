import 'package:flutter/material.dart';

import 'app_palette.dart';

/// Semantic color tokens: names describe the role ("card background"),
/// not the color. Each theme supplies its own values for the same names.
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.bgSurface,
    required this.bgCard,
    required this.bgBrand,
    required this.bgDisabled,
    required this.bgSuccess,
    required this.bgError,
    required this.bgOverlay,
    required this.textPrimary,
    required this.textSecondary,
    required this.textDisabled,
    required this.textOnBrand,
    required this.textError,
    required this.textSuccess,
    required this.iconPrimary,
    required this.iconSecondary,
    required this.iconOnBrand,
    required this.borderDefault,
    required this.borderFocus,
    required this.borderError,
    required this.success,
    required this.error,
    required this.warning,
  });

  /// Light: gray50 (#F7F8FA) | Dark: gray950 (#0E1116). Screen background.
  final Color bgSurface;

  /// Light: white (#FFFFFF) | Dark: gray900 (#171B22). Cards, sheets.
  final Color bgCard;

  /// Light: brand500 (#1E6BFF) | Dark: brand500 (#1E6BFF). Primary buttons.
  final Color bgBrand;

  /// Light: gray100 (#EEF0F4) | Dark: gray800 (#2A313C). Disabled controls.
  final Color bgDisabled;

  /// Light: green100 (#D1FADF) | Dark: green950 (#0B2E1F). Success banners.
  final Color bgSuccess;

  /// Light: red100 (#FEE4E2) | Dark: red950 (#3A1411). Error banners.
  final Color bgError;

  /// Light: blackAlpha50 (50% black) | Dark: blackAlpha50 (50% black). Scrim behind modals.
  final Color bgOverlay;

  /// Light: gray900 (#171B22) | Dark: gray50 (#F7F8FA). Main text.
  final Color textPrimary;

  /// Light: gray600 (#5B6573) | Dark: gray400 (#9AA3B2). Supporting text.
  final Color textSecondary;

  /// Light: gray400 (#9AA3B2) | Dark: gray600 (#5B6573). Disabled text.
  final Color textDisabled;

  /// Light: white (#FFFFFF) | Dark: white (#FFFFFF). Text on brand-colored backgrounds.
  final Color textOnBrand;

  /// Light: red500 (#F04438) | Dark: red500 (#F04438). Error messages.
  final Color textError;

  /// Light: green500 (#12B76A) | Dark: green500 (#12B76A). Success messages.
  final Color textSuccess;

  /// Light: gray900 (#171B22) | Dark: gray50 (#F7F8FA). Main icons.
  final Color iconPrimary;

  /// Light: gray600 (#5B6573) | Dark: gray400 (#9AA3B2). Supporting icons.
  final Color iconSecondary;

  /// Light: white (#FFFFFF) | Dark: white (#FFFFFF). Icons on brand-colored backgrounds.
  final Color iconOnBrand;

  /// Light: gray200 (#DDE1E8) | Dark: gray800 (#2A313C). Dividers, outlines.
  final Color borderDefault;

  /// Light: brand500 (#1E6BFF) | Dark: brand300 (#6E9FFF). Focused input outline.
  final Color borderFocus;

  /// Light: red500 (#F04438) | Dark: red500 (#F04438). Invalid input outline.
  final Color borderError;

  /// Light: green500 (#12B76A) | Dark: green500 (#12B76A). Success status.
  final Color success;

  /// Light: red500 (#F04438) | Dark: red500 (#F04438). Error status.
  final Color error;

  /// Light: amber500 (#F79009) | Dark: amber500 (#F79009). Warning status.
  final Color warning;

  static const AppColors light = AppColors(
    bgSurface: AppPalette.gray50,
    bgCard: AppPalette.white,
    bgBrand: AppPalette.brand500,
    bgDisabled: AppPalette.gray100,
    bgSuccess: AppPalette.green100,
    bgError: AppPalette.red100,
    bgOverlay: AppPalette.blackAlpha50,
    textPrimary: AppPalette.gray900,
    textSecondary: AppPalette.gray600,
    textDisabled: AppPalette.gray400,
    textOnBrand: AppPalette.white,
    textError: AppPalette.red500,
    textSuccess: AppPalette.green500,
    iconPrimary: AppPalette.gray900,
    iconSecondary: AppPalette.gray600,
    iconOnBrand: AppPalette.white,
    borderDefault: AppPalette.gray200,
    borderFocus: AppPalette.brand500,
    borderError: AppPalette.red500,
    success: AppPalette.green500,
    error: AppPalette.red500,
    warning: AppPalette.amber500,
  );

  static const AppColors dark = AppColors(
    bgSurface: AppPalette.gray950,
    bgCard: AppPalette.gray900,
    bgBrand: AppPalette.brand500,
    bgDisabled: AppPalette.gray800,
    bgSuccess: AppPalette.green950,
    bgError: AppPalette.red950,
    bgOverlay: AppPalette.blackAlpha50,
    textPrimary: AppPalette.gray50,
    textSecondary: AppPalette.gray400,
    textDisabled: AppPalette.gray600,
    textOnBrand: AppPalette.white,
    textError: AppPalette.red500,
    textSuccess: AppPalette.green500,
    iconPrimary: AppPalette.gray50,
    iconSecondary: AppPalette.gray400,
    iconOnBrand: AppPalette.white,
    borderDefault: AppPalette.gray800,
    borderFocus: AppPalette.brand300,
    borderError: AppPalette.red500,
    success: AppPalette.green500,
    error: AppPalette.red500,
    warning: AppPalette.amber500,
  );

  @override
  AppColors copyWith({
    Color? bgSurface,
    Color? bgCard,
    Color? bgBrand,
    Color? bgDisabled,
    Color? bgSuccess,
    Color? bgError,
    Color? bgOverlay,
    Color? textPrimary,
    Color? textSecondary,
    Color? textDisabled,
    Color? textOnBrand,
    Color? textError,
    Color? textSuccess,
    Color? iconPrimary,
    Color? iconSecondary,
    Color? iconOnBrand,
    Color? borderDefault,
    Color? borderFocus,
    Color? borderError,
    Color? success,
    Color? error,
    Color? warning,
  }) {
    return AppColors(
      bgSurface: bgSurface ?? this.bgSurface,
      bgCard: bgCard ?? this.bgCard,
      bgBrand: bgBrand ?? this.bgBrand,
      bgDisabled: bgDisabled ?? this.bgDisabled,
      bgSuccess: bgSuccess ?? this.bgSuccess,
      bgError: bgError ?? this.bgError,
      bgOverlay: bgOverlay ?? this.bgOverlay,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textDisabled: textDisabled ?? this.textDisabled,
      textOnBrand: textOnBrand ?? this.textOnBrand,
      textError: textError ?? this.textError,
      textSuccess: textSuccess ?? this.textSuccess,
      iconPrimary: iconPrimary ?? this.iconPrimary,
      iconSecondary: iconSecondary ?? this.iconSecondary,
      iconOnBrand: iconOnBrand ?? this.iconOnBrand,
      borderDefault: borderDefault ?? this.borderDefault,
      borderFocus: borderFocus ?? this.borderFocus,
      borderError: borderError ?? this.borderError,
      success: success ?? this.success,
      error: error ?? this.error,
      warning: warning ?? this.warning,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      bgSurface: Color.lerp(bgSurface, other.bgSurface, t)!,
      bgCard: Color.lerp(bgCard, other.bgCard, t)!,
      bgBrand: Color.lerp(bgBrand, other.bgBrand, t)!,
      bgDisabled: Color.lerp(bgDisabled, other.bgDisabled, t)!,
      bgSuccess: Color.lerp(bgSuccess, other.bgSuccess, t)!,
      bgError: Color.lerp(bgError, other.bgError, t)!,
      bgOverlay: Color.lerp(bgOverlay, other.bgOverlay, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textDisabled: Color.lerp(textDisabled, other.textDisabled, t)!,
      textOnBrand: Color.lerp(textOnBrand, other.textOnBrand, t)!,
      textError: Color.lerp(textError, other.textError, t)!,
      textSuccess: Color.lerp(textSuccess, other.textSuccess, t)!,
      iconPrimary: Color.lerp(iconPrimary, other.iconPrimary, t)!,
      iconSecondary: Color.lerp(iconSecondary, other.iconSecondary, t)!,
      iconOnBrand: Color.lerp(iconOnBrand, other.iconOnBrand, t)!,
      borderDefault: Color.lerp(borderDefault, other.borderDefault, t)!,
      borderFocus: Color.lerp(borderFocus, other.borderFocus, t)!,
      borderError: Color.lerp(borderError, other.borderError, t)!,
      success: Color.lerp(success, other.success, t)!,
      error: Color.lerp(error, other.error, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
    );
  }
}

extension AppColorsContext on BuildContext {
  AppColors get colors => Theme.of(this).extension<AppColors>()!;
}
