import 'package:flutter/material.dart';

/// Primitive color tokens. Raw values only, no meaning attached.
/// Placeholder colors: replace the values with the Figma ones later.
/// Widgets never use these directly; they go through [AppColors].
class AppPalette {
  const AppPalette._();

  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color blackAlpha50 = Color(0x80000000);

  static const Color gray50 = Color(0xFFF7F8FA);
  static const Color gray100 = Color(0xFFEEF0F4);
  static const Color gray200 = Color(0xFFDDE1E8);
  static const Color gray400 = Color(0xFF9AA3B2);
  static const Color gray600 = Color(0xFF5B6573);
  static const Color gray800 = Color(0xFF2A313C);
  static const Color gray900 = Color(0xFF171B22);
  static const Color gray950 = Color(0xFF0E1116);

  static const Color brand300 = Color(0xFF6E9FFF);
  static const Color brand500 = Color(0xFF1E6BFF);

  static const Color green100 = Color(0xFFD1FADF);
  static const Color green500 = Color(0xFF12B76A);
  static const Color green950 = Color(0xFF0B2E1F);

  static const Color red100 = Color(0xFFFEE4E2);
  static const Color red500 = Color(0xFFF04438);
  static const Color red950 = Color(0xFF3A1411);

  static const Color amber500 = Color(0xFFF79009);
}
