// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Calm, low-anxiety dark-mode color palette for CalmStudy AI.
/// Strictly avoids harsh bright reds anywhere in the interface.
class CalmColors {
  static const Color bg = Color(0xFF0F172A); // Deep calm slate
  static const Color surface = Color(0xFF1E293B); // Card surface
  static const Color surfaceElevated = Color(0xFF273549);
  static const Color border = Color(0xFF334155);
  static const Color textPrimary = Color(0xFFF8FAFC);
  static const Color textSecondary = Color(0xFFCBD5E1);
  static const Color textMuted = Color(0xFF94A3B8);

  static const Color sky = Color(0xFF38BDF8); // Primary calm accent
  static const Color emerald = Color(0xFF34D399); // Correct / active privacy
  static const Color amber = Color(0xFFFBBF24); // Gentle hint / deep concept
}

ThemeData buildCalmDarkTheme() {
  final base = ThemeData.dark(useMaterial3: true);
  final textTheme = GoogleFonts.interTextTheme(base.textTheme).apply(
    bodyColor: CalmColors.textPrimary,
    displayColor: CalmColors.textPrimary,
  );

  return base.copyWith(
    scaffoldBackgroundColor: CalmColors.bg,
    colorScheme: const ColorScheme.dark(
      primary: CalmColors.sky,
      secondary: CalmColors.emerald,
      tertiary: CalmColors.amber,
      surface: CalmColors.surface,
      onPrimary: CalmColors.bg,
      onSecondary: CalmColors.bg,
      onSurface: CalmColors.textPrimary,
      // Warm amber instead of harsh red even for error slots
      error: CalmColors.amber,
      onError: CalmColors.bg,
    ),
    textTheme: textTheme,
    cardTheme: CardThemeData(
      color: CalmColors.surface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: CalmColors.border, width: 1),
      ),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: CalmColors.bg,
      foregroundColor: CalmColors.textPrimary,
      elevation: 0,
      scrolledUnderElevation: 0,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: CalmColors.sky,
        foregroundColor: CalmColors.bg,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        textStyle: GoogleFonts.inter(
          fontWeight: FontWeight.w600,
          fontSize: 14,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: CalmColors.textPrimary,
        side: const BorderSide(color: CalmColors.border),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),
  );
}
