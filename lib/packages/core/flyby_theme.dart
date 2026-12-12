import 'package:flutter/material.dart';
import 'flyby_colors.dart';

abstract class FlybyTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: FlybyColors.background,
      colorScheme: const ColorScheme.light(
        primary: FlybyColors.burgundy,
        onPrimary: Colors.white,
        primaryContainer: FlybyColors.burgundyLight,
        secondary: FlybyColors.grayishBlue,
        onSecondary: Colors.white,
        secondaryContainer: FlybyColors.grayishBlueLight,
        surface: FlybyColors.surfaceCard,
        onSurface: FlybyColors.textPrimary,
        error: FlybyColors.error,
        onError: Colors.white,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: FlybyColors.burgundy,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Colors.white,
        selectedItemColor: FlybyColors.burgundy,
        unselectedItemColor: FlybyColors.grayishBlue,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),
      cardTheme: CardThemeData(
        color: FlybyColors.surfaceCard,
        elevation: 2,
        shadowColor: Colors.black.withValues(alpha: 0.06),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: const BorderSide(color: FlybyColors.border, width: 1),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: FlybyColors.burgundy,
          foregroundColor: Colors.white,
          minimumSize: const Size(54, 42),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: FlybyColors.burgundy,
          side: const BorderSide(color: FlybyColors.burgundy, width: 1.5),
          minimumSize: const Size(54, 42),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }
}
