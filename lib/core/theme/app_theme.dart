// ---------------------------------------------------------------------------
// app_theme.dart
// ---------------------------------------------------------------------------
// Defines the app's visual design system — colours, typography, and widget
// themes — so every screen shares a consistent premium dark look.
// ---------------------------------------------------------------------------

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  AppTheme._(); // Prevent instantiation — all members are static.

  // ── Colour Palette ────────────────────────────────────────────────────────
  static const Color primary        = Color(0xFF6C63FF); // Rich violet
  static const Color primaryLight   = Color(0xFF9D97FF);
  static const Color primaryDark    = Color(0xFF3D35CC);
  static const Color accent         = Color(0xFF00D4AA); // Teal-green
  static const Color accentLight    = Color(0xFF5FFFDD);
  static const Color background     = Color(0xFF0F0F1A); // Deep navy-black
  static const Color surface        = Color(0xFF1C1C2E); // Slightly lighter card
  static const Color surfaceLight   = Color(0xFF252540);
  static const Color correct        = Color(0xFF00C896); // Success green
  static const Color wrong          = Color(0xFFFF4A6E); // Error red
  static const Color textPrimary    = Color(0xFFF0F0FF);
  static const Color textSecondary  = Color(0xFF9090B8);
  static const Color timerLow       = Color(0xFFFF6B35); // Warning orange

  // ── Gradients ─────────────────────────────────────────────────────────────
  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF0F0F1A), Color(0xFF1A1030)],
  );

  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, Color(0xFF9B59B6)],
  );

  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1C1C2E), Color(0xFF252540)],
  );

  // ── Material ThemeData ────────────────────────────────────────────────────
  static ThemeData get darkTheme {
    final base = ThemeData.dark();
    return base.copyWith(
      scaffoldBackgroundColor: background,
      colorScheme: const ColorScheme.dark(
        primary:   primary,
        secondary: accent,
        surface:   surface,
        error:     wrong,
      ),
      textTheme: GoogleFonts.poppinsTextTheme(base.textTheme).copyWith(
        displayLarge: GoogleFonts.poppins(
          fontSize: 32, fontWeight: FontWeight.w700, color: textPrimary,
        ),
        headlineMedium: GoogleFonts.poppins(
          fontSize: 22, fontWeight: FontWeight.w600, color: textPrimary,
        ),
        bodyLarge: GoogleFonts.poppins(
          fontSize: 16, fontWeight: FontWeight.w400, color: textPrimary,
        ),
        bodyMedium: GoogleFonts.poppins(
          fontSize: 14, fontWeight: FontWeight.w400, color: textSecondary,
        ),
        labelLarge: GoogleFonts.poppins(
          fontSize: 15, fontWeight: FontWeight.w600, color: textPrimary,
          letterSpacing: 0.5,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: textPrimary,
          padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          textStyle: GoogleFonts.poppins(
            fontSize: 16, fontWeight: FontWeight.w600,
          ),
          elevation: 8,
          shadowColor: primary.withOpacity(0.4),
        ),
      ),
      cardTheme: CardTheme(
        color: surface,
        elevation: 12,
        shadowColor: primary.withOpacity(0.2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }
}
