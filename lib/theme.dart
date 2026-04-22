import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';



class AppTheme {
  AppTheme._();

  // ─── Color Tokens ───
  static const Color surface = Color(0xFF131318);
  static const Color surfaceContainerLowest = Color(0xFF0E0E13);
  static const Color surfaceContainerLow = Color(0xFF1B1B20);
  static const Color surfaceContainer = Color(0xFF1F1F24);
  static const Color surfaceContainerHigh = Color(0xFF2A292F);
  static const Color surfaceContainerHighest = Color(0xFF35343A);
  static const Color surfaceBright = Color(0xFF39383E);

  static const Color primaryContainer = Color(0xFF6C5CE7);
  static const Color primary = Color(0xFFC6BFFF);
  static const Color onPrimaryContainer = Color(0xFFFAF6FF);

  static const Color secondary = Color(0xFF45EDEE);
  static const Color secondaryContainer = Color(0xFF00D0D1);

  static const Color tertiary = Color(0xFFFFB3B0);
  static const Color tertiaryContainer = Color(0xFFC2484A);

  static const Color onSurface = Color(0xFFE4E1E9);
  static const Color onSurfaceVariant = Color(0xFFC8C4D7);
  static const Color outline = Color(0xFF928EA0);
  static const Color outlineVariant = Color(0xFF474554);

  // ─── Theme Data ───
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: surface,
      colorScheme: const ColorScheme.dark(
        // Core
        primary: Color(0xFFC6BFFF),
        onPrimary: Color(0xFF2900A0),
        primaryContainer: Color(0xFF6C5CE7),
        onPrimaryContainer: Color(0xFFFAF6FF),
        // Secondary — Teal
        secondary: Color(0xFF45EDEE),
        onSecondary: Color(0xFF003737),
        secondaryContainer: Color(0xFF00D0D1),
        onSecondaryContainer: Color(0xFF005455),
        // Tertiary — Coral
        tertiary: Color(0xFFFFB3B0),
        onTertiary: Color(0xFF680210),
        tertiaryContainer: Color(0xFFC2484A),
        onTertiaryContainer: Color(0xFFFFF5F4),
        // Surfaces
        surface: Color(0xFF131318),
        onSurface: Color(0xFFE4E1E9),
        onSurfaceVariant: Color(0xFFC8C4D7),
        outline: Color(0xFF928EA0),
        outlineVariant: Color(0xFF474554),
        error: Color(0xFFFFB4AB),
        // Inverse
        inverseSurface: Color(0xFFE4E1E9),
        onInverseSurface: Color(0xFF303035),
        inversePrimary: Color(0xFF5847D2),
        // Surface containers
        surfaceContainerLowest: Color(0xFF0E0E13),
        surfaceContainerLow: Color(0xFF1B1B20),
        surfaceContainer: Color(0xFF1F1F24),
        surfaceContainerHigh: Color(0xFF2A292F),
        surfaceContainerHighest: Color(0xFF35343A),
        surfaceBright: Color(0xFF39383E),
        surfaceDim: Color(0xFF131318),
        surfaceTint: Color(0xFFC6BFFF),
      ),
      textTheme: GoogleFonts.manropeTextTheme(
        ThemeData.dark().textTheme,
      ).copyWith(
        headlineLarge: GoogleFonts.manrope(
          fontSize: 32,
          fontWeight: FontWeight.w800,
          color: onSurface,
          letterSpacing: -0.5,
        ),
        headlineMedium: GoogleFonts.manrope(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: onSurface,
        ),
        titleLarge: GoogleFonts.manrope(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: onSurface,
        ),
        titleMedium: GoogleFonts.manrope(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: onSurface,
        ),
        bodyLarge: GoogleFonts.manrope(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: onSurfaceVariant,
          height: 1.6,
        ),
        bodyMedium: GoogleFonts.manrope(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: onSurfaceVariant,
          height: 1.6,
        ),
        bodySmall: GoogleFonts.manrope(
          fontSize: 12,
          fontWeight: FontWeight.w400,
          color: outline,
        ),
        labelMedium: GoogleFonts.manrope(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: outline,
          letterSpacing: 0.8,
        ),
        labelSmall: GoogleFonts.manrope(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: outline,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}
