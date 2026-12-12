import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../core/flyby_colors.dart';

class RotatingSealStamp extends StatefulWidget {
  final double size;
  final String text;

  const RotatingSealStamp({
    super.key,
    this.size = 100,
    this.text = 'FLYBY CAFE • EST. 2026 • A STOP WORTH LOVING • ',
  });

  @override
  State<RotatingSealStamp> createState() => _RotatingSealStampState();
}

class _RotatingSealStampState extends State<RotatingSealStamp>
    with SingleTickerProviderStateMixin {
  late AnimationController _rotationController;

  @override
  void initState() {
    super.initState();
    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 16),
    )..repeat();
  }

  @override
  void dispose() {
    _rotationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final stampWidget = SizedBox(
      width: widget.size,
      height: widget.size,
      child: CustomPaint(
        painter: _SealStampPainter(
          text: widget.text,
          color: FlybyColors.grayishBlue,
        ),
      ),
    );

    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: _rotationController,
        child: stampWidget,
        builder: (context, child) {
          return Transform.rotate(
            angle: _rotationController.value * 2 * math.pi,
            child: child,
          );
        },
      ),
    );
  }
}

class _SealStampPainter extends CustomPainter {
  final String text;
  final Color color;

  _SealStampPainter({required this.text, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final radius = size.width / 2 - 8;

    final borderPaint = Paint()
      ..color = color.withValues(alpha: 0.6)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    canvas.drawCircle(Offset(cx, cy), radius, borderPaint);
    canvas.drawCircle(Offset(cx, cy), radius - 16, borderPaint);

    final centerPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(cx, cy), 5, centerPaint);

    final textStyle = TextStyle(
      color: color,
      fontSize: 8.0,
      fontWeight: FontWeight.bold,
      letterSpacing: 1.2,
    );

    final anglePerChar = (2 * math.pi) / text.length;

    for (int i = 0; i < text.length; i++) {
      final char = text[i];
      final charAngle = i * anglePerChar - math.pi / 2;

      final x = cx + (radius - 8) * math.cos(charAngle);
      final y = cy + (radius - 8) * math.sin(charAngle);

      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(charAngle + math.pi / 2);

      final textPainter = TextPainter(
        text: TextSpan(text: char, style: textStyle),
        textDirection: TextDirection.ltr,
      )..layout();

      textPainter.paint(
        canvas,
        Offset(-textPainter.width / 2, -textPainter.height / 2),
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _SealStampPainter oldDelegate) => false;
}
