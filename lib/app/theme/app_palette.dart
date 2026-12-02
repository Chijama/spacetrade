import 'package:flutter/material.dart';

/// Primitive color tokens from the Figma color page.
/// Raw values only, no meaning attached.
/// Widgets never use these directly; they go through [AppColors].
///
/// Primary/secondary ramps: Figma step x100 (step 0.5 -> 50, 8.5 -> 850).
/// Figma steps 0 and 10 are [white] and [black].
class AppPalette {
  const AppPalette._();

  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color blackAlpha50 = Color(0x80000000);

  // Primary (green), base step 5 = #00DC8A.
  static const Color primary50 = Color(0xFFE6FCF3);
  static const Color primary100 = Color(0xFFCCF8E8);
  static const Color primary150 = Color(0xFFB3F5DC);
  static const Color primary200 = Color(0xFF99F1D0);
  static const Color primary300 = Color(0xFF66EAB9);
  static const Color primary400 = Color(0xFF33E3A1);
  static const Color primary500 = Color(0xFF00DC8A);
  static const Color primary600 = Color(0xFF00B06E);
  static const Color primary700 = Color(0xFF008453);
  static const Color primary800 = Color(0xFF005837);
  static const Color primary850 = Color(0xFF004229);
  static const Color primary900 = Color(0xFF002C1C);
  static const Color primary950 = Color(0xFF00160E);

  // Secondary (yellow), base step 5 = #FFD600.
  static const Color secondary50 = Color(0xFFFFFBE6);
  static const Color secondary100 = Color(0xFFFFF7CC);
  static const Color secondary150 = Color(0xFFFFF3B3);
  static const Color secondary200 = Color(0xFFFFEF99);
  static const Color secondary300 = Color(0xFFFFE666);
  static const Color secondary400 = Color(0xFFFFDE33);
  static const Color secondary500 = Color(0xFFFFD600);
  static const Color secondary600 = Color(0xFFCCAB00);
  static const Color secondary700 = Color(0xFF998000);
  static const Color secondary800 = Color(0xFF665600);
  static const Color secondary850 = Color(0xFF4D4000);
  static const Color secondary900 = Color(0xFF332B00);
  static const Color secondary950 = Color(0xFF1A1500);

  // Gray.
  static const Color gray50 = Color(0xFFF8FAFC);
  static const Color gray100 = Color(0xFFF1F5F9);
  static const Color gray200 = Color(0xFFE2E8F0);
  static const Color gray300 = Color(0xFFCBD5E1);
  static const Color gray400 = Color(0xFF94A3B8);
  static const Color gray500 = Color(0xFF64748B);
  static const Color gray600 = Color(0xFF475569);
  static const Color gray700 = Color(0xFF334155);
  static const Color gray800 = Color(0xFF1E293B);
  static const Color gray900 = Color(0xFF0F172A);

  // Dark-mode screen and card background from Figma; not part of a ramp.
  static const Color darkBackground = Color(0xFF0B1D16);

  // Semantics.
  static const Color info = Color(0xFF0085FF);
  static const Color success = Color(0xFF00DC8A);
  static const Color warning = Color(0xFFFFAD4E);
  static const Color error = Color(0xFFFF5555);

  // Figma has no error ramp. Tinted backgrounds use the error color at low
  // opacity, so one value reads correctly on light and dark surfaces.
  static const Color errorAlpha10 = Color(0x1AFF5555);
  static const Color errorAlpha20 = Color(0x33FF5555);
}
