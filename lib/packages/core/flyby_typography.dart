import 'package:flutter/material.dart';
import 'app_theme.dart';
import 'flyby_colors.dart';

abstract class FlybyTypography {
  static TextStyle displayHero({required bool isArabic}) {
    return AppTheme.getTextStyle(
      fontSize: 44,
      fontWeight: FontWeight.bold,
      color: Colors.white,
      height: 1.18,
      isArabic: isArabic,
      isHeading: true,
    ).copyWith(
      shadows: [
        Shadow(
          color: Colors.black.withValues(alpha: 0.4),
          blurRadius: 12,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }

  static TextStyle displayLarge({required bool isArabic}) {
    return AppTheme.getTextStyle(
      fontSize: 32,
      fontWeight: FontWeight.bold,
      color: FlybyColors.textPrimary,
      height: 1.25,
      isArabic: isArabic,
      isHeading: true,
    );
  }

  static TextStyle displayMedium({required bool isArabic}) {
    return AppTheme.getTextStyle(
      fontSize: 24,
      fontWeight: FontWeight.bold,
      color: FlybyColors.textPrimary,
      height: 1.3,
      isArabic: isArabic,
      isHeading: true,
    );
  }

  static TextStyle titleLarge({required bool isArabic}) {
    return AppTheme.getTextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w700,
      color: FlybyColors.textPrimary,
      height: 1.3,
      isArabic: isArabic,
    );
  }

  static TextStyle bodyLarge({required bool isArabic}) {
    return AppTheme.getTextStyle(
      fontSize: 16,
      fontWeight: FontWeight.normal,
      color: FlybyColors.textPrimary,
      height: 1.5,
      isArabic: isArabic,
    );
  }

  static TextStyle bodyMedium({required bool isArabic}) {
    return AppTheme.getTextStyle(
      fontSize: 14,
      fontWeight: FontWeight.normal,
      color: FlybyColors.textSecondary,
      height: 1.4,
      isArabic: isArabic,
    );
  }
}
