import 'package:flutter/material.dart';

/// Application-wide design tokens. A deliberate, high-craft palette rather than
/// a generic "primary blue" SaaS look. Shared concept with the web theme.
class AppColors {
  // Brand ink — near-black with a slight cool cast for premium feel.
  static const ink = Color(0xFF14181F);
  static const inkSoft = Color(0xFF1E242E);

  // Primary accent — a confident emerald/teal, distinctive yet calm.
  static const emerald = Color(0xFF0F9D76);
  static const emeraldDark = Color(0xFF0B7A5C);
  static const emeraldSoft = Color(0xFFE6F5EF);

  // Warm sand — used for surfaces and contrast accents.
  static const sand = Color(0xFFF6F1E7);
  static const sandDeep = Color(0xFFEDE4D3);

  // Signal colors.
  static const amber = Color(0xFFE0A106);
  static const danger = Color(0xFFD6453D);
  static const info = Color(0xFF3B7DD8);

  // Text.
  static const textStrong = Color(0xFF14181F);
  static const textMuted = Color(0xFF6B7280);
  static const textOnDark = Color(0xFFEDEFF3);
  static const textOnDarkMuted = Color(0xFF9AA4B2);
}

/// Light and dark ThemeData built from the tokens above.
class AppTheme {
  static final ThemeData light = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.sand,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.emerald,
      brightness: Brightness.light,
      primary: AppColors.emerald,
      surface: Colors.white,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      foregroundColor: AppColors.textStrong,
      elevation: 0,
      centerTitle: false,
    ),
    cardTheme: CardTheme(
      color: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: AppColors.sandDeep),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.sand,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.emerald, width: 2),
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.emerald,
      foregroundColor: Colors.white,
    ),
    fontFamily: 'Inter',
  );

  static final ThemeData dark = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.ink,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.emerald,
      brightness: Brightness.dark,
      primary: AppColors.emerald,
      surface: AppColors.inkSoft,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.ink,
      foregroundColor: AppColors.textOnDark,
      elevation: 0,
      centerTitle: false,
    ),
    cardTheme: CardTheme(
      color: AppColors.inkSoft,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.white.withOpacity(0.06)),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.inkSoft,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.emerald, width: 2),
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.emerald,
      foregroundColor: Colors.white,
    ),
    fontFamily: 'Inter',
  );
}
