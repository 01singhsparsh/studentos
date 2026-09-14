import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// StudentOS Design System
/// Apple-level polish: soft gradients, glass cards, generous radii,
/// a calm neutral base with one confident accent (Indigo) plus a
/// secondary "Calmer" mint/teal accent for the stress-management module.
class AppColors {
  static const primary = Color(0xFF6C63FF); // Indigo/Violet — "focus"
  static const primaryDark = Color(0xFF4B44CC);
  static const calmerTeal = Color(0xFF2BD4C4); // "Calmer" module accent
  static const warningAmber = Color(0xFFFFB020);
  static const dangerCoral = Color(0xFFFF5C7A);
  static const successMint = Color(0xFF3DDC97);

  static const lightBg = Color(0xFFF5F6FB);
  static const lightSurface = Color(0xFFFFFFFF);
  static const darkBg = Color(0xFF0E0F1A);
  static const darkSurface = Color(0xFF181A2A);

  static const priorityHigh = dangerCoral;
  static const priorityMedium = warningAmber;
  static const priorityLow = successMint;

  static const heroGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF6C63FF), Color(0xFF8F6CFF), Color(0xFF2BD4C4)],
  );

  static const calmGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF2BD4C4), Color(0xFF4FACFE)],
  );
}

class AppRadii {
  static const card = 24.0;
  static const chip = 100.0;
  static const sheet = 32.0;
}

class AppTheme {
  static ThemeData light = _build(Brightness.light);
  static ThemeData dark = _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final bg = isDark ? AppColors.darkBg : AppColors.lightBg;
    final surface = isDark ? AppColors.darkSurface : AppColors.lightSurface;
    final onSurface = isDark ? Colors.white : const Color(0xFF1A1B2E);

    final base = ThemeData(
      brightness: brightness,
      scaffoldBackgroundColor: bg,
      colorScheme: ColorScheme(
        brightness: brightness,
        primary: AppColors.primary,
        onPrimary: Colors.white,
        secondary: AppColors.calmerTeal,
        onSecondary: Colors.black,
        surface: surface,
        onSurface: onSurface,
        error: AppColors.dangerCoral,
        onError: Colors.white,
      ),
      textTheme: GoogleFonts.interTextTheme(
        isDark ? ThemeData.dark().textTheme : ThemeData.light().textTheme,
      ).apply(
        bodyColor: onSurface,
        displayColor: onSurface,
      ),
      useMaterial3: true,
    );

    return base.copyWith(
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.card),
        ),
        margin: EdgeInsets.zero,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: onSurface,
        centerTitle: false,
        titleTextStyle: GoogleFonts.interTight(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: onSurface,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.03),
        contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
