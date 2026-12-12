import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'flyby_colors.dart';

/// FLYBY Unified Master Theme Implementation
/// Single Central Control for Colors & Local Typography
abstract class AppTheme {
  /// Centralized Font Configuration (Change Font Families here in one single place)
  static const String primaryArabicFont = 'Tajawal';
  static const String headingArabicFont = 'Amiri';
  static const String primaryEnglishFont = 'Tajawal';
  static const String headingEnglishFont = 'Amiri';

  static TextStyle getTextStyle({
    required double fontSize,
    required FontWeight fontWeight,
    required Color color,
    double height = 1.3,
    bool isArabic = false,
    bool isHeading = false,
  }) {
    final family = isArabic
        ? (isHeading ? headingArabicFont : primaryArabicFont)
        : (isHeading ? headingEnglishFont : primaryEnglishFont);

    return TextStyle(
      fontFamily: family,
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
    );
  }

  static ShadThemeData getShadTheme({required bool isArabic}) {
    final family = isArabic ? primaryArabicFont : primaryEnglishFont;

    return ShadThemeData(
      brightness: Brightness.light,
      colorScheme: const ShadColorScheme(
        background: FlybyColors.background, // Cream #EEEBDD (80%)
        foreground: FlybyColors.textPrimary,
        card: FlybyColors.background,       // Cream #EEEBDD
        cardForeground: FlybyColors.textPrimary,
        popover: FlybyColors.surfaceCard,
        popoverForeground: FlybyColors.textPrimary,
        primary: FlybyColors.burgundy,      // Burgundy #3D111A (18%)
        primaryForeground: FlybyColors.background, // Cream #EEEBDD
        secondary: FlybyColors.grayishBlue, // Grayish Blue #ADC4D4 (2%)
        secondaryForeground: FlybyColors.burgundy,
        muted: FlybyColors.surfaceWarm,
        mutedForeground: FlybyColors.textSecondary,
        accent: FlybyColors.grayishBlueLight,
        accentForeground: FlybyColors.burgundy,
        destructive: FlybyColors.error,
        destructiveForeground: Colors.white,
        border: Color(0xFFDDD8C7),
        input: FlybyColors.border,
        ring: FlybyColors.grayishBlue,
        selection: FlybyColors.grayishBlueLight,
      ),
      radius: BorderRadius.circular(12),
      textTheme: ShadTextTheme(
        family: family,
      ),
    );
  }

  static ThemeData getMaterialTheme({required bool isArabic}) {
    final textTheme = _buildTextTheme(isArabic: isArabic);

    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: FlybyColors.background,
      fontFamily: isArabic ? primaryArabicFont : primaryEnglishFont,
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: FlybyColors.burgundy,
        onPrimary: FlybyColors.background,
        primaryContainer: FlybyColors.burgundyLight,
        onPrimaryContainer: FlybyColors.background,
        secondary: FlybyColors.grayishBlue,
        onSecondary: FlybyColors.burgundyDark,
        secondaryContainer: FlybyColors.grayishBlueLight,
        onSecondaryContainer: FlybyColors.burgundy,
        tertiary: FlybyColors.grayishBlue,
        onTertiary: FlybyColors.burgundy,
        surface: FlybyColors.surfaceCard,
        onSurface: FlybyColors.textPrimary,
        error: FlybyColors.error,
        onError: Colors.white,
        outline: FlybyColors.border,
        shadow: FlybyColors.black,
      ),

      textTheme: textTheme,

      appBarTheme: AppBarTheme(
        backgroundColor: FlybyColors.background,
        foregroundColor: FlybyColors.burgundy,
        elevation: 0,
        centerTitle: true,
        scrolledUnderElevation: 0,
        titleTextStyle: getTextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: FlybyColors.burgundy, isArabic: isArabic),
      ),

      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: FlybyColors.background,
        selectedItemColor: FlybyColors.burgundy,
        unselectedItemColor: FlybyColors.burgundy.withValues(alpha: 0.65),
        selectedIconTheme: const IconThemeData(size: 22, color: FlybyColors.burgundy),
        unselectedIconTheme: IconThemeData(size: 20, color: FlybyColors.burgundy.withValues(alpha: 0.65)),
        type: BottomNavigationBarType.fixed,
        elevation: 4,
      ),

      cardTheme: CardThemeData(
        color: FlybyColors.surfaceCard,
        elevation: 2,
        shadowColor: FlybyColors.black.withValues(alpha: 0.05),
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: FlybyColors.border, width: 1),
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: FlybyColors.burgundy,
          foregroundColor: FlybyColors.background,
          minimumSize: const Size(54, 40),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          elevation: 1,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: getTextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.white, isArabic: isArabic),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: FlybyColors.burgundy,
          side: const BorderSide(color: FlybyColors.burgundy, width: 1.2),
          minimumSize: const Size(54, 40),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: getTextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: FlybyColors.burgundy, isArabic: isArabic),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: FlybyColors.burgundy,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          textStyle: getTextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: FlybyColors.burgundy, isArabic: isArabic),
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: FlybyColors.surfaceCard,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: FlybyColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: FlybyColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: FlybyColors.burgundy, width: 2),
        ),
      ),
    );
  }

  static TextTheme _buildTextTheme({required bool isArabic}) {
    return TextTheme(
      displayLarge: getTextStyle(fontSize: 38, fontWeight: FontWeight.bold, color: FlybyColors.textPrimary, height: 1.2, isArabic: isArabic, isHeading: true),
      displayMedium: getTextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: FlybyColors.textPrimary, height: 1.25, isArabic: isArabic, isHeading: true),
      displaySmall: getTextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: FlybyColors.textPrimary, height: 1.25, isArabic: isArabic, isHeading: true),
      headlineLarge: getTextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: FlybyColors.textPrimary, height: 1.3, isArabic: isArabic),
      headlineMedium: getTextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: FlybyColors.textPrimary, height: 1.3, isArabic: isArabic),
      headlineSmall: getTextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: FlybyColors.textPrimary, height: 1.3, isArabic: isArabic),
      titleLarge: getTextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: FlybyColors.textPrimary, height: 1.3, isArabic: isArabic),
      titleMedium: getTextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: FlybyColors.textPrimary, height: 1.3, isArabic: isArabic),
      bodyLarge: getTextStyle(fontSize: 16, fontWeight: FontWeight.normal, color: FlybyColors.textPrimary, height: 1.5, isArabic: isArabic),
      bodyMedium: getTextStyle(fontSize: 14, fontWeight: FontWeight.normal, color: FlybyColors.textSecondary, height: 1.4, isArabic: isArabic),
      labelLarge: getTextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white, isArabic: isArabic),
    );
  }
}
