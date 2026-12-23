// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Clean, airy light-mode palette inspired by parks, leaves, and fresh water.
class RestoreColors {
  RestoreColors._();

  static const Color background = Color(0xFFF6FAF7);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceMuted = Color(0xFFF0F6F2);
  static const Color border = Color(0xFFDCE7DF);

  static const Color primary = Color(0xFF1E7B4C);
  static const Color primaryDark = Color(0xFF145635);
  static const Color primarySoft = Color(0xFFE5F4EC);

  static const Color secondary = Color(0xFF0E7C86);
  static const Color secondarySoft = Color(0xFFE4F4F6);

  static const Color amber = Color(0xFFB45309);
  static const Color amberSoft = Color(0xFFFEF3C7);

  static const Color coral = Color(0xFFC2410C);
  static const Color coralSoft = Color(0xFFFFEDD5);

  static const Color plum = Color(0xFF6D28D9);
  static const Color plumSoft = Color(0xFFF3E8FF);

  static const Color textPrimary = Color(0xFF15241B);
  static const Color textSecondary = Color(0xFF52665A);
  static const Color textMuted = Color(0xFF7B8E82);
  static const Color danger = Color(0xFFB91C1C);
  static const Color dangerSoft = Color(0xFFFEE2E2);
}

/// Builds the light ThemeData for RestoreCrew across web and mobile.
ThemeData buildRestoreTheme() {
  final colorScheme = ColorScheme.fromSeed(
    seedColor: RestoreColors.primary,
    brightness: Brightness.light,
    primary: RestoreColors.primary,
    onPrimary: Colors.white,
    secondary: RestoreColors.secondary,
    onSecondary: Colors.white,
    surface: RestoreColors.surface,
    onSurface: RestoreColors.textPrimary,
    error: RestoreColors.danger,
  );

  final baseText = GoogleFonts.plusJakartaSansTextTheme().apply(
    bodyColor: RestoreColors.textPrimary,
    displayColor: RestoreColors.textPrimary,
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: colorScheme,
    scaffoldBackgroundColor: RestoreColors.background,
    textTheme: baseText,
    appBarTheme: const AppBarTheme(
      backgroundColor: RestoreColors.surface,
      foregroundColor: RestoreColors.textPrimary,
      elevation: 0,
      scrolledUnderElevation: 0,
      surfaceTintColor: Colors.transparent,
    ),
    cardTheme: CardThemeData(
      color: RestoreColors.surface,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: RestoreColors.border),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: RestoreColors.surfaceMuted,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: RestoreColors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: RestoreColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: RestoreColors.primary, width: 1.6),
      ),
      labelStyle: const TextStyle(color: RestoreColors.textSecondary),
      hintStyle: const TextStyle(color: RestoreColors.textMuted),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: RestoreColors.primary,
        foregroundColor: Colors.white,
        minimumSize: const Size(0, 48),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: RestoreColors.textPrimary,
        minimumSize: const Size(0, 46),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        side: const BorderSide(color: RestoreColors.border),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
      ),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: RestoreColors.surface,
      selectedColor: RestoreColors.primarySoft,
      side: const BorderSide(color: RestoreColors.border),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      labelStyle: const TextStyle(
        color: RestoreColors.textSecondary,
        fontWeight: FontWeight.w600,
        fontSize: 13,
      ),
    ),
  );
}
