import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// FLYBY Official Brand Palette (Strict 80% Beige / 18% Burgundy / 2% Grayish Blue)
abstract class FlybyColors {
  /// BURGUNDY / VERY DARK RED (#3D111A) — 18% Primary UI, Headers, Primary Buttons
  static const Color burgundy = Color(0xFF3D111A);
  static const Color burgundyDark = Color(0xFF2B0A11);
  static const Color burgundyLight = Color(0xFF5A1A27);

  /// BEIGE / CREAM (#EEEBDD) — 80% Dominant Background & Light Surfaces
  static const Color background = Color(0xFFEEEBDD);
  static const Color surfaceCard = Color(0xFFFFFFFF);
  static const Color surfaceWarm = Color(0xFFE5E1D0);

  /// GRAYISH BLUE (#ADC4D4) — 2% Accents, Badges, Secondary Highlights
  static const Color grayishBlue = Color(0xFFADC4D4);
  static const Color greyishBlue = grayishBlue;
  static const Color grayishBlueDark = Color(0xFF7C9AA8);
  static const Color grayishBlueLight = Color(0xFFD8E5EE);

  /// BLACK / OBSIDIAN (#000000) — Deep Text & Contrast
  static const Color black = Color(0xFF000000);
  static const Color obsidian = Color(0xFF0D0D0D);

  /// Text Colors
  static const Color textPrimary = Color(0xFF21090E);
  static const Color textSecondary = Color(0xFF524D41);
  static const Color textMuted = Color(0xFF8C8678);

  /// Borders & Dividers
  static const Color border = Color(0xFFDDD8C7);
  static const Color borderAccent = Color(0x66ADC4D4);

  /// Status Colors
  static const Color whatsappGreen = Color(0xFF25D366);
  static const Color success = Color(0xFF1B5E20);
  static const Color error = Color(0xFFC62828);

  /// Brand Gradients
  static const LinearGradient burgundyGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [burgundyLight, burgundy, burgundyDark],
  );

  static const LinearGradient blueAccentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [grayishBlueLight, grayishBlue, grayishBlueDark],
  );
}

/// Custom Compact Flyby Toast Notification
/// Half screen width, elevated above bottom nav bar, with icon & burgundy border
void showFlybyToast(
  BuildContext context,
  String message, {
  IconData icon = LucideIcons.shoppingBag,
}) {
  final screenWidth = MediaQuery.of(context).size.width;
  final halfWidth = screenWidth * 0.5;

  final toastContent = Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(icon, size: 16, color: FlybyColors.burgundy),
      const SizedBox(width: 8),
      Expanded(
        child: Text(
          message,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: FlybyColors.burgundy,
          ),
        ),
      ),
    ],
  );

  try {
    ShadToaster.of(context).show(
      ShadToast(
        backgroundColor: FlybyColors.background,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        border: ShadBorder.all(
          color: FlybyColors.burgundy,
          width: 1.2,
        ),
        shadows: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        description: SizedBox(
          width: halfWidth.clamp(180.0, 360.0),
          child: toastContent,
        ),
      ),
    );
  } catch (_) {
    try {
      ScaffoldMessenger.maybeOf(context)?.clearSnackBars();
      ScaffoldMessenger.maybeOf(context)?.showSnackBar(
        SnackBar(
          elevation: 4,
          behavior: SnackBarBehavior.floating,
          margin: EdgeInsets.only(
            bottom: 82, // Elevated well above bottom navigation bar
            left: screenWidth * 0.25, // Centered 50% screen width
            right: screenWidth * 0.25,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          backgroundColor: FlybyColors.background,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: const BorderSide(color: FlybyColors.burgundy, width: 1.2),
          ),
          content: toastContent,
        ),
      );
    } catch (_) {}
  }
}
