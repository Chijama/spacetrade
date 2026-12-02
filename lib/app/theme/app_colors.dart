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
    required this.bgBrandDeep,
    required this.bgLight,
    required this.bgDisabled,
    required this.bgSuccess,
    required this.bgError,
    required this.bgOverlay,
    required this.bgSelected,
    required this.bgAccent,
    required this.textPrimary,
    required this.textSecondary,
    required this.textDisabled,
    required this.textOnBrand,
    required this.textOnBrandDeep,
    required this.textOnLight,
    required this.textOnAccent,
    required this.textError,
    required this.textSuccess,
    required this.iconPrimary,
    required this.iconSecondary,
    required this.iconOnBrand,
    required this.iconBrand,
    required this.borderDefault,
    required this.borderInput,
    required this.borderFocus,
    required this.borderError,
    required this.borderSelected,
    required this.success,
    required this.error,
    required this.warning,
    required this.info,
  });

  /// Light: gray50 (#F8FAFC) | Dark: darkBackground (#0B1D16). Screen background.
  final Color bgSurface;

  /// Light: white (#FFFFFF) | Dark: darkBackground (#0B1D16). Cards, sheets.
  final Color bgCard;

  /// Light: primary500 (#00DC8A) | Dark: primary500 (#00DC8A). Primary buttons.
  final Color bgBrand;

  /// Light: primary950 (#00160E) | Dark: primary950 (#00160E). Deep brand
  /// surface (onboarding). Same in both themes, as in Figma.
  final Color bgBrandDeep;

  /// Light: white (#FFFFFF) | Dark: white (#FFFFFF). Light button that sits on
  /// deep brand surfaces (onboarding "Login").
  final Color bgLight;

  /// Light: gray100 (#F1F5F9) | Dark: gray700 (#334155). Disabled controls.
  final Color bgDisabled;

  /// Light: primary50 (#E6FCF3) | Dark: primary900 (#002C1C). Success banners.
  final Color bgSuccess;

  /// Light: errorAlpha10 (10% #FF5555) | Dark: errorAlpha20 (20% #FF5555). Error banners.
  final Color bgError;

  /// Light: blackAlpha50 (50% black) | Dark: blackAlpha50 (50% black). Scrim behind modals.
  final Color bgOverlay;

  /// Light: primary50 (#E6FCF3) | Dark: primary900 (#002C1C). Selected list row.
  final Color bgSelected;

  /// Light: secondary500 (#FFD600) | Dark: secondary500 (#FFD600). Accent
  /// badges (the coin on the amount screen).
  final Color bgAccent;

  /// Light: gray900 (#0F172A) | Dark: gray50 (#F8FAFC). Main text.
  final Color textPrimary;

  /// Light: gray500 (#64748B) | Dark: gray400 (#94A3B8). Supporting text.
  final Color textSecondary;

  /// Light: gray400 (#94A3B8) | Dark: gray600 (#475569). Disabled text.
  final Color textDisabled;

  /// Light: gray900 (#0F172A) | Dark: gray900 (#0F172A). Text on brand green
  /// (white on #00DC8A is ~1.8:1 and fails contrast; gray900 is ~9.8:1).
  final Color textOnBrand;

  /// Light: white (#FFFFFF) | Dark: white (#FFFFFF). Text on [bgBrandDeep].
  final Color textOnBrandDeep;

  /// Light: gray900 (#0F172A) | Dark: gray900 (#0F172A). Text on [bgLight].
  final Color textOnLight;

  /// Light: gray900 (#0F172A) | Dark: gray900 (#0F172A). Text on [bgAccent].
  final Color textOnAccent;

  /// Light: error (#FF5555) | Dark: error (#FF5555). Error messages.
  final Color textError;

  /// Light: primary700 (#008453) | Dark: primary500 (#00DC8A). Success messages.
  final Color textSuccess;

  /// Light: gray900 (#0F172A) | Dark: gray50 (#F8FAFC). Main icons.
  final Color iconPrimary;

  /// Light: gray500 (#64748B) | Dark: gray400 (#94A3B8). Supporting icons.
  final Color iconSecondary;

  /// Light: gray900 (#0F172A) | Dark: gray900 (#0F172A). Icons on brand green.
  final Color iconOnBrand;

  /// Light: primary700 (#008453) | Dark: primary500 (#00DC8A). Active nav item.
  /// Light deviates from Figma's #00DC8A, which is ~1.8:1 on white.
  final Color iconBrand;

  /// Light: gray200 (#E2E8F0) | Dark: gray700 (#334155). Dividers, outlines.
  final Color borderDefault;

  /// Light: gray800 (#1E293B) | Dark: gray300 (#CBD5E1). Text field outline.
  /// Darker than [borderDefault]: inputs need a clear edge, cards don't.
  final Color borderInput;

  /// Light: primary600 (#00B06E) | Dark: primary500 (#00DC8A). Focused input outline.
  final Color borderFocus;

  /// Light: error (#FF5555) | Dark: error (#FF5555). Invalid input outline.
  final Color borderError;

  /// Light: primary500 (#00DC8A) | Dark: primary500 (#00DC8A). Selected list row.
  final Color borderSelected;

  /// Light: success (#00DC8A) | Dark: success (#00DC8A). Success status.
  final Color success;

  /// Light: error (#FF5555) | Dark: error (#FF5555). Error status.
  final Color error;

  /// Light: warning (#FFAD4E) | Dark: warning (#FFAD4E). Warning status.
  final Color warning;

  /// Light: info (#0085FF) | Dark: info (#0085FF). Informational status.
  final Color info;

  static const AppColors light = AppColors(
    bgSurface: AppPalette.gray50,
    bgCard: AppPalette.white,
    bgBrand: AppPalette.primary500,
    bgBrandDeep: AppPalette.primary950,
    bgLight: AppPalette.white,
    bgDisabled: AppPalette.gray100,
    bgSuccess: AppPalette.primary50,
    bgError: AppPalette.errorAlpha10,
    bgOverlay: AppPalette.blackAlpha50,
    bgSelected: AppPalette.primary50,
    bgAccent: AppPalette.secondary500,
    textPrimary: AppPalette.gray900,
    textSecondary: AppPalette.gray500,
    textDisabled: AppPalette.gray400,
    textOnBrand: AppPalette.gray900,
    textOnBrandDeep: AppPalette.white,
    textOnLight: AppPalette.gray900,
    textOnAccent: AppPalette.gray900,
    textError: AppPalette.error,
    textSuccess: AppPalette.primary700,
    iconPrimary: AppPalette.gray900,
    iconSecondary: AppPalette.gray500,
    iconOnBrand: AppPalette.gray900,
    iconBrand: AppPalette.primary700,
    borderDefault: AppPalette.gray200,
    borderInput: AppPalette.gray800,
    borderFocus: AppPalette.primary600,
    borderError: AppPalette.error,
    borderSelected: AppPalette.primary500,
    success: AppPalette.success,
    error: AppPalette.error,
    warning: AppPalette.warning,
    info: AppPalette.info,
  );

  static const AppColors dark = AppColors(
    bgSurface: AppPalette.darkBackground,
    bgCard: AppPalette.darkBackground,
    bgBrand: AppPalette.primary500,
    bgBrandDeep: AppPalette.primary950,
    bgLight: AppPalette.white,
    bgDisabled: AppPalette.gray700,
    bgSuccess: AppPalette.primary900,
    bgError: AppPalette.errorAlpha20,
    bgOverlay: AppPalette.blackAlpha50,
    bgSelected: AppPalette.primary900,
    bgAccent: AppPalette.secondary500,
    textPrimary: AppPalette.gray50,
    textSecondary: AppPalette.gray400,
    textDisabled: AppPalette.gray600,
    textOnBrand: AppPalette.gray900,
    textOnBrandDeep: AppPalette.white,
    textOnLight: AppPalette.gray900,
    textOnAccent: AppPalette.gray900,
    textError: AppPalette.error,
    textSuccess: AppPalette.primary500,
    iconPrimary: AppPalette.gray50,
    iconSecondary: AppPalette.gray400,
    iconOnBrand: AppPalette.gray900,
    iconBrand: AppPalette.primary500,
    borderDefault: AppPalette.gray700,
    borderInput: AppPalette.gray300,
    borderFocus: AppPalette.primary500,
    borderError: AppPalette.error,
    borderSelected: AppPalette.primary500,
    success: AppPalette.success,
    error: AppPalette.error,
    warning: AppPalette.warning,
    info: AppPalette.info,
  );

  @override
  AppColors copyWith({
    Color? bgSurface,
    Color? bgCard,
    Color? bgBrand,
    Color? bgBrandDeep,
    Color? bgLight,
    Color? bgDisabled,
    Color? bgSuccess,
    Color? bgError,
    Color? bgOverlay,
    Color? bgSelected,
    Color? bgAccent,
    Color? textPrimary,
    Color? textSecondary,
    Color? textDisabled,
    Color? textOnBrand,
    Color? textOnBrandDeep,
    Color? textOnLight,
    Color? textOnAccent,
    Color? textError,
    Color? textSuccess,
    Color? iconPrimary,
    Color? iconSecondary,
    Color? iconOnBrand,
    Color? iconBrand,
    Color? borderDefault,
    Color? borderInput,
    Color? borderFocus,
    Color? borderError,
    Color? borderSelected,
    Color? success,
    Color? error,
    Color? warning,
    Color? info,
  }) {
    return AppColors(
      bgSurface: bgSurface ?? this.bgSurface,
      bgCard: bgCard ?? this.bgCard,
      bgBrand: bgBrand ?? this.bgBrand,
      bgBrandDeep: bgBrandDeep ?? this.bgBrandDeep,
      bgLight: bgLight ?? this.bgLight,
      bgDisabled: bgDisabled ?? this.bgDisabled,
      bgSuccess: bgSuccess ?? this.bgSuccess,
      bgError: bgError ?? this.bgError,
      bgOverlay: bgOverlay ?? this.bgOverlay,
      bgSelected: bgSelected ?? this.bgSelected,
      bgAccent: bgAccent ?? this.bgAccent,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textDisabled: textDisabled ?? this.textDisabled,
      textOnBrand: textOnBrand ?? this.textOnBrand,
      textOnBrandDeep: textOnBrandDeep ?? this.textOnBrandDeep,
      textOnLight: textOnLight ?? this.textOnLight,
      textOnAccent: textOnAccent ?? this.textOnAccent,
      textError: textError ?? this.textError,
      textSuccess: textSuccess ?? this.textSuccess,
      iconPrimary: iconPrimary ?? this.iconPrimary,
      iconSecondary: iconSecondary ?? this.iconSecondary,
      iconOnBrand: iconOnBrand ?? this.iconOnBrand,
      iconBrand: iconBrand ?? this.iconBrand,
      borderDefault: borderDefault ?? this.borderDefault,
      borderInput: borderInput ?? this.borderInput,
      borderFocus: borderFocus ?? this.borderFocus,
      borderError: borderError ?? this.borderError,
      borderSelected: borderSelected ?? this.borderSelected,
      success: success ?? this.success,
      error: error ?? this.error,
      warning: warning ?? this.warning,
      info: info ?? this.info,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      bgSurface: Color.lerp(bgSurface, other.bgSurface, t)!,
      bgCard: Color.lerp(bgCard, other.bgCard, t)!,
      bgBrand: Color.lerp(bgBrand, other.bgBrand, t)!,
      bgBrandDeep: Color.lerp(bgBrandDeep, other.bgBrandDeep, t)!,
      bgLight: Color.lerp(bgLight, other.bgLight, t)!,
      bgDisabled: Color.lerp(bgDisabled, other.bgDisabled, t)!,
      bgSuccess: Color.lerp(bgSuccess, other.bgSuccess, t)!,
      bgError: Color.lerp(bgError, other.bgError, t)!,
      bgOverlay: Color.lerp(bgOverlay, other.bgOverlay, t)!,
      bgSelected: Color.lerp(bgSelected, other.bgSelected, t)!,
      bgAccent: Color.lerp(bgAccent, other.bgAccent, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textDisabled: Color.lerp(textDisabled, other.textDisabled, t)!,
      textOnBrand: Color.lerp(textOnBrand, other.textOnBrand, t)!,
      textOnBrandDeep: Color.lerp(textOnBrandDeep, other.textOnBrandDeep, t)!,
      textOnLight: Color.lerp(textOnLight, other.textOnLight, t)!,
      textOnAccent: Color.lerp(textOnAccent, other.textOnAccent, t)!,
      textError: Color.lerp(textError, other.textError, t)!,
      textSuccess: Color.lerp(textSuccess, other.textSuccess, t)!,
      iconPrimary: Color.lerp(iconPrimary, other.iconPrimary, t)!,
      iconSecondary: Color.lerp(iconSecondary, other.iconSecondary, t)!,
      iconOnBrand: Color.lerp(iconOnBrand, other.iconOnBrand, t)!,
      iconBrand: Color.lerp(iconBrand, other.iconBrand, t)!,
      borderDefault: Color.lerp(borderDefault, other.borderDefault, t)!,
      borderInput: Color.lerp(borderInput, other.borderInput, t)!,
      borderFocus: Color.lerp(borderFocus, other.borderFocus, t)!,
      borderError: Color.lerp(borderError, other.borderError, t)!,
      borderSelected: Color.lerp(borderSelected, other.borderSelected, t)!,
      success: Color.lerp(success, other.success, t)!,
      error: Color.lerp(error, other.error, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      info: Color.lerp(info, other.info, t)!,
    );
  }
}

extension AppColorsContext on BuildContext {
  AppColors get colors => Theme.of(this).extension<AppColors>()!;
}
