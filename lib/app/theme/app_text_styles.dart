import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Semantic text styles. Size and weight are fixed; color comes from
/// [AppColors], so each theme gets matching text colors automatically.
@immutable
class AppTextStyles extends ThemeExtension<AppTextStyles> {
  const AppTextStyles({
    required this.displayLarge,
    required this.headingLarge,
    required this.headingMedium,
    required this.bodyLarge,
    required this.bodyMedium,
    required this.bodySmall,
    required this.button,
    required this.caption,
  });

  factory AppTextStyles.from(AppColors colors) {
    return AppTextStyles(
      displayLarge: TextStyle(
        fontSize: 40,
        fontWeight: FontWeight.w700,
        color: colors.textPrimary,
      ),
      headingLarge: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        color: colors.textPrimary,
      ),
      headingMedium: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: colors.textPrimary,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: colors.textPrimary,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: colors.textPrimary,
      ),
      bodySmall: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: colors.textSecondary,
      ),
      button: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: colors.textOnBrand,
      ),
      caption: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: colors.textSecondary,
      ),
    );
  }

  static final AppTextStyles light = AppTextStyles.from(AppColors.light);
  static final AppTextStyles dark = AppTextStyles.from(AppColors.dark);

  /// Size 40, weight 700 (bold). Color: textPrimary. Balance figure.
  final TextStyle displayLarge;

  /// Size 28, weight 600 (semi-bold). Color: textPrimary.
  final TextStyle headingLarge;

  /// Size 22, weight 600 (semi-bold). Color: textPrimary.
  final TextStyle headingMedium;

  /// Size 16, weight 400 (regular). Color: textPrimary.
  final TextStyle bodyLarge;

  /// Size 14, weight 400 (regular). Color: textPrimary.
  final TextStyle bodyMedium;

  /// Size 12, weight 400 (regular). Color: textSecondary.
  final TextStyle bodySmall;

  /// Size 16, weight 600 (semi-bold). Color: textOnBrand.
  final TextStyle button;

  /// Size 12, weight 500 (medium). Color: textSecondary.
  final TextStyle caption;

  @override
  AppTextStyles copyWith({
    TextStyle? displayLarge,
    TextStyle? headingLarge,
    TextStyle? headingMedium,
    TextStyle? bodyLarge,
    TextStyle? bodyMedium,
    TextStyle? bodySmall,
    TextStyle? button,
    TextStyle? caption,
  }) {
    return AppTextStyles(
      displayLarge: displayLarge ?? this.displayLarge,
      headingLarge: headingLarge ?? this.headingLarge,
      headingMedium: headingMedium ?? this.headingMedium,
      bodyLarge: bodyLarge ?? this.bodyLarge,
      bodyMedium: bodyMedium ?? this.bodyMedium,
      bodySmall: bodySmall ?? this.bodySmall,
      button: button ?? this.button,
      caption: caption ?? this.caption,
    );
  }

  @override
  AppTextStyles lerp(ThemeExtension<AppTextStyles>? other, double t) {
    if (other is! AppTextStyles) return this;
    return AppTextStyles(
      displayLarge: TextStyle.lerp(displayLarge, other.displayLarge, t)!,
      headingLarge: TextStyle.lerp(headingLarge, other.headingLarge, t)!,
      headingMedium: TextStyle.lerp(headingMedium, other.headingMedium, t)!,
      bodyLarge: TextStyle.lerp(bodyLarge, other.bodyLarge, t)!,
      bodyMedium: TextStyle.lerp(bodyMedium, other.bodyMedium, t)!,
      bodySmall: TextStyle.lerp(bodySmall, other.bodySmall, t)!,
      button: TextStyle.lerp(button, other.button, t)!,
      caption: TextStyle.lerp(caption, other.caption, t)!,
    );
  }
}

extension AppTextStylesContext on BuildContext {
  AppTextStyles get textStyles => Theme.of(this).extension<AppTextStyles>()!;
}
