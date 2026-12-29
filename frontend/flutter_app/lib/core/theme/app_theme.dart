import 'package:flutter/material.dart';

class AppColors {
  static const background = Color(0xFFFFF0F6);
  static const lightPink = Color(0xFFFFE0ED);
  static const softPink = Color(0xFFFFC2D9);
  static const mediumPink = Color(0xFFF48FB8);
  static const primaryPink = Color(0xFFE85D98);
  static const hotPink = Color(0xFFD63384);
  static const deepPink = Color(0xFFA61E5C);

  static const white = Color(0xFFFFFFFF);
  static const text = Color(0xFF40202F);
  static const secondaryText = Color(0xFF9B7183);
  static const border = Color(0xFFF7C5D9);
}

class AppTheme {
  static ThemeData get lightTheme {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.hotPink,
      brightness: Brightness.light,
      primary: AppColors.hotPink,
      secondary: AppColors.mediumPink,
      surface: AppColors.white,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.background,
      fontFamily: 'Roboto',

      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.text,
        elevation: 0,
        centerTitle: false,
      ),

      cardTheme: CardThemeData(
        color: AppColors.white,
        elevation: 2,
        shadowColor: AppColors.softPink.withValues(alpha: 0.35),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.hotPink,
          foregroundColor: AppColors.white,
          elevation: 3,
          shadowColor: AppColors.mediumPink.withValues(alpha: 0.4),
          minimumSize: const Size(double.infinity, 56),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 18,
        ),
        labelStyle: const TextStyle(color: AppColors.secondaryText),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.hotPink, width: 2),
        ),
      ),
    );
  }
}
