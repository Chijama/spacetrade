import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Semantic text styles from the Figma type scale (Gordita).
/// Seven levels (h1 40, h2 32, h3 24, subHeading 20, body1 16, body2 14,
/// caption 12), each in Bold (w700), Medium (w500) and Regular (w400).
/// Size and weight are fixed; color comes from [AppColors], so each theme
/// gets matching text colors automatically. Override color per use with
/// `copyWith(color: ...)`.
@immutable
class AppTextStyles extends ThemeExtension<AppTextStyles> {
  const AppTextStyles({
    required this.h1Bold,
    required this.h1Medium,
    required this.h1Regular,
    required this.h2Bold,
    required this.h2Medium,
    required this.h2Regular,
    required this.h3Bold,
    required this.h3Medium,
    required this.h3Regular,
    required this.subHeadingBold,
    required this.subHeadingMedium,
    required this.subHeadingRegular,
    required this.body1Bold,
    required this.body1Medium,
    required this.body1Regular,
    required this.body2Bold,
    required this.body2Medium,
    required this.body2Regular,
    required this.captionBold,
    required this.captionMedium,
    required this.captionRegular,
  });

  static const String fontFamily = 'Gordita';

  factory AppTextStyles.from(AppColors colors) {
    TextStyle style(double size, FontWeight weight, Color color) => TextStyle(
      fontFamily: fontFamily,
      fontSize: size,
      fontWeight: weight,
      color: color,
    );

    const bold = FontWeight.w700;
    const medium = FontWeight.w500;
    const regular = FontWeight.w400;
    final primary = colors.textPrimary;
    final secondary = colors.textSecondary;

    return AppTextStyles(
      h1Bold: style(40, bold, primary),
      h1Medium: style(40, medium, primary),
      h1Regular: style(40, regular, primary),
      h2Bold: style(32, bold, primary),
      h2Medium: style(32, medium, primary),
      h2Regular: style(32, regular, primary),
      h3Bold: style(24, bold, primary),
      h3Medium: style(24, medium, primary),
      h3Regular: style(24, regular, primary),
      subHeadingBold: style(20, bold, primary),
      subHeadingMedium: style(20, medium, primary),
      subHeadingRegular: style(20, regular, primary),
      body1Bold: style(16, bold, primary),
      body1Medium: style(16, medium, primary),
      body1Regular: style(16, regular, primary),
      body2Bold: style(14, bold, primary),
      body2Medium: style(14, medium, primary),
      body2Regular: style(14, regular, primary),
      captionBold: style(12, bold, secondary),
      captionMedium: style(12, medium, secondary),
      captionRegular: style(12, regular, secondary),
    );
  }

  static final AppTextStyles light = AppTextStyles.from(AppColors.light);
  static final AppTextStyles dark = AppTextStyles.from(AppColors.dark);

  /// Heading 1. Size 40, weight 700. Color: textPrimary. Balance figure.
  final TextStyle h1Bold;

  /// Heading 1. Size 40, weight 500. Color: textPrimary.
  final TextStyle h1Medium;

  /// Heading 1. Size 40, weight 400. Color: textPrimary.
  final TextStyle h1Regular;

  /// Heading 2. Size 32, weight 700. Color: textPrimary.
  final TextStyle h2Bold;

  /// Heading 2. Size 32, weight 500. Color: textPrimary.
  final TextStyle h2Medium;

  /// Heading 2. Size 32, weight 400. Color: textPrimary.
  final TextStyle h2Regular;

  /// Heading 3. Size 24, weight 700. Color: textPrimary.
  final TextStyle h3Bold;

  /// Heading 3. Size 24, weight 500. Color: textPrimary.
  final TextStyle h3Medium;

  /// Heading 3. Size 24, weight 400. Color: textPrimary.
  final TextStyle h3Regular;

  /// Sub-heading. Size 20, weight 700. Color: textPrimary.
  final TextStyle subHeadingBold;

  /// Sub-heading. Size 20, weight 500. Color: textPrimary.
  final TextStyle subHeadingMedium;

  /// Sub-heading. Size 20, weight 400. Color: textPrimary.
  final TextStyle subHeadingRegular;

  /// Body 1. Size 16, weight 700. Color: textPrimary.
  final TextStyle body1Bold;

  /// Body 1. Size 16, weight 500. Color: textPrimary.
  final TextStyle body1Medium;

  /// Body 1. Size 16, weight 400. Color: textPrimary.
  final TextStyle body1Regular;

  /// Body 2. Size 14, weight 700. Color: textPrimary.
  final TextStyle body2Bold;

  /// Body 2. Size 14, weight 500. Color: textPrimary.
  final TextStyle body2Medium;

  /// Body 2. Size 14, weight 400. Color: textPrimary.
  final TextStyle body2Regular;

  /// Caption. Size 12, weight 700. Color: textSecondary.
  final TextStyle captionBold;

  /// Caption. Size 12, weight 500. Color: textSecondary.
  final TextStyle captionMedium;

  /// Caption. Size 12, weight 400. Color: textSecondary.
  final TextStyle captionRegular;

  @override
  AppTextStyles copyWith({
    TextStyle? h1Bold,
    TextStyle? h1Medium,
    TextStyle? h1Regular,
    TextStyle? h2Bold,
    TextStyle? h2Medium,
    TextStyle? h2Regular,
    TextStyle? h3Bold,
    TextStyle? h3Medium,
    TextStyle? h3Regular,
    TextStyle? subHeadingBold,
    TextStyle? subHeadingMedium,
    TextStyle? subHeadingRegular,
    TextStyle? body1Bold,
    TextStyle? body1Medium,
    TextStyle? body1Regular,
    TextStyle? body2Bold,
    TextStyle? body2Medium,
    TextStyle? body2Regular,
    TextStyle? captionBold,
    TextStyle? captionMedium,
    TextStyle? captionRegular,
  }) {
    return AppTextStyles(
      h1Bold: h1Bold ?? this.h1Bold,
      h1Medium: h1Medium ?? this.h1Medium,
      h1Regular: h1Regular ?? this.h1Regular,
      h2Bold: h2Bold ?? this.h2Bold,
      h2Medium: h2Medium ?? this.h2Medium,
      h2Regular: h2Regular ?? this.h2Regular,
      h3Bold: h3Bold ?? this.h3Bold,
      h3Medium: h3Medium ?? this.h3Medium,
      h3Regular: h3Regular ?? this.h3Regular,
      subHeadingBold: subHeadingBold ?? this.subHeadingBold,
      subHeadingMedium: subHeadingMedium ?? this.subHeadingMedium,
      subHeadingRegular: subHeadingRegular ?? this.subHeadingRegular,
      body1Bold: body1Bold ?? this.body1Bold,
      body1Medium: body1Medium ?? this.body1Medium,
      body1Regular: body1Regular ?? this.body1Regular,
      body2Bold: body2Bold ?? this.body2Bold,
      body2Medium: body2Medium ?? this.body2Medium,
      body2Regular: body2Regular ?? this.body2Regular,
      captionBold: captionBold ?? this.captionBold,
      captionMedium: captionMedium ?? this.captionMedium,
      captionRegular: captionRegular ?? this.captionRegular,
    );
  }

  @override
  AppTextStyles lerp(ThemeExtension<AppTextStyles>? other, double t) {
    if (other is! AppTextStyles) return this;
    TextStyle l(TextStyle a, TextStyle b) => TextStyle.lerp(a, b, t)!;
    return AppTextStyles(
      h1Bold: l(h1Bold, other.h1Bold),
      h1Medium: l(h1Medium, other.h1Medium),
      h1Regular: l(h1Regular, other.h1Regular),
      h2Bold: l(h2Bold, other.h2Bold),
      h2Medium: l(h2Medium, other.h2Medium),
      h2Regular: l(h2Regular, other.h2Regular),
      h3Bold: l(h3Bold, other.h3Bold),
      h3Medium: l(h3Medium, other.h3Medium),
      h3Regular: l(h3Regular, other.h3Regular),
      subHeadingBold: l(subHeadingBold, other.subHeadingBold),
      subHeadingMedium: l(subHeadingMedium, other.subHeadingMedium),
      subHeadingRegular: l(subHeadingRegular, other.subHeadingRegular),
      body1Bold: l(body1Bold, other.body1Bold),
      body1Medium: l(body1Medium, other.body1Medium),
      body1Regular: l(body1Regular, other.body1Regular),
      body2Bold: l(body2Bold, other.body2Bold),
      body2Medium: l(body2Medium, other.body2Medium),
      body2Regular: l(body2Regular, other.body2Regular),
      captionBold: l(captionBold, other.captionBold),
      captionMedium: l(captionMedium, other.captionMedium),
      captionRegular: l(captionRegular, other.captionRegular),
    );
  }
}

extension AppTextStylesContext on BuildContext {
  AppTextStyles get textStyles => Theme.of(this).extension<AppTextStyles>()!;
}
