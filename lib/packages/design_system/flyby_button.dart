import 'package:flutter/material.dart';
import '../core/flyby_colors.dart';

enum FlybyButtonVariant { primary, secondary, outline, whatsapp, accent }

class FlybyButton extends StatefulWidget {
  final String text;
  final VoidCallback? onPressed;
  final FlybyButtonVariant variant;
  final IconData? icon;
  final bool isLoading;
  final double? width;
  final double height;

  const FlybyButton({
    super.key,
    required this.text,
    this.onPressed,
    this.variant = FlybyButtonVariant.primary,
    this.icon,
    this.isLoading = false,
    this.width,
    this.height = 40,
  });

  @override
  State<FlybyButton> createState() => _FlybyButtonState();
}

class _FlybyButtonState extends State<FlybyButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    Gradient? gradient;
    Color bg = FlybyColors.burgundy;
    Color fg = Colors.white;
    BorderSide side = BorderSide.none;

    switch (widget.variant) {
      case FlybyButtonVariant.primary:
        gradient = FlybyColors.burgundyGradient;
        fg = Colors.white;
        break;
      case FlybyButtonVariant.secondary:
        bg = FlybyColors.greyishBlue;
        fg = FlybyColors.burgundy;
        break;
      case FlybyButtonVariant.outline:
        bg = Colors.transparent;
        fg = Colors.white;
        side = const BorderSide(color: Colors.white, width: 1.2);
        break;
      case FlybyButtonVariant.whatsapp:
        bg = FlybyColors.whatsappGreen;
        fg = Colors.white;
        break;
      case FlybyButtonVariant.accent:
        bg = FlybyColors.grayishBlue;
        fg = FlybyColors.burgundy;
        break;
    }

    Widget content = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (widget.isLoading) ...[
          SizedBox(
            width: 16,
            height: 16,
            child: CircularProgressIndicator(strokeWidth: 2, color: fg),
          ),
          const SizedBox(width: 6),
        ] else if (widget.icon != null) ...[
          Icon(widget.icon, size: 16, color: fg),
          const SizedBox(width: 6),
        ],
        Text(
          widget.text,
          style: TextStyle(
            color: fg,
            fontWeight: FontWeight.bold,
            fontSize: 13,
            letterSpacing: 0.2,
          ),
        ),
      ],
    );

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedScale(
        scale: _isHovered ? 1.02 : 1.0,
        duration: const Duration(milliseconds: 150),
        child: Container(
          width: widget.width,
          height: widget.height,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            gradient: gradient,
            color: gradient == null ? bg : null,
            borderRadius: BorderRadius.circular(10),
            border: Border.fromBorderSide(side),
            boxShadow: [
              BoxShadow(
                color: bg.withValues(alpha: _isHovered ? 0.3 : 0.1),
                blurRadius: _isHovered ? 8 : 3,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(10),
              onTap: widget.isLoading ? null : widget.onPressed,
              child: Center(child: content),
            ),
          ),
        ),
      ),
    );
  }
}
