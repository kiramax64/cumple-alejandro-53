import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  AppColors._();

  static const Color bgMidnight = Color(0xFF05080F);
  static const Color bgDeep = Color(0xFF0A101B);
  static const Color cardSurface = Color(0xFF0C1320);
  static const Color cardSurfaceElevated = Color(0xFF111B2D);
  static const Color cardBorder = Color(0xFF1E2D45);

  static const Color white = Color(0xFFEBF4FC);
  static const Color lightBlue = Color(0xFFBBD4EA);
  static const Color frostCyan = Color(0xFF7DD3FC);

  static const Color beerAmber = Color(0xFFF5B041);
  static const Color beerGold = Color(0xFFFFD166);
  static const Color beerFoam = Color(0xFFFFF8E7);

  static const Color santaRed = Color(0xFFAF1F28);
  static const Color santaRedDark = Color(0xFF781218);
  static const Color santaCream = Color(0xFFF6EFE2);

  static const Color textPrimary = Color(0xFFF4F8FC);
  static const Color textSecondary = Color(0xFFA2B3C8);
  static const Color textMuted = Color(0xFF6B7F98);

  static const Color success = Color(0xFF4ADE80);
  static const Color danger = Color(0xFFFB7185);
}

class AppTheme {
  AppTheme._();

  static ThemeData darkSummer() {
    final baseText = GoogleFonts.plusJakartaSansTextTheme(
      ThemeData.dark().textTheme,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.bgMidnight,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.beerAmber,
        onPrimary: AppColors.bgMidnight,
        secondary: AppColors.frostCyan,
        onSecondary: AppColors.bgMidnight,
        surface: AppColors.cardSurface,
        onSurface: AppColors.textPrimary,
        error: AppColors.danger,
      ),
      textTheme: baseText.copyWith(
        displayLarge: GoogleFonts.outfit(
          fontSize: 56,
          fontWeight: FontWeight.w800,
          letterSpacing: -1.5,
          color: AppColors.textPrimary,
        ),
        headlineMedium: GoogleFonts.outfit(
          fontSize: 32,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.6,
          color: AppColors.textPrimary,
        ),
        titleLarge: GoogleFonts.outfit(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
        ),
        bodyLarge: baseText.bodyLarge?.copyWith(
          color: AppColors.textPrimary,
          height: 1.5,
        ),
        bodyMedium: baseText.bodyMedium?.copyWith(
          color: AppColors.textSecondary,
          height: 1.45,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFF080D17),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.cardBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.cardBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.frostCyan, width: 1.5),
        ),
        hintStyle: const TextStyle(color: AppColors.textMuted),
        labelStyle: const TextStyle(color: AppColors.textSecondary),
      ),
    );
  }
}
