import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../core/flyby_colors.dart';

class Cup3DViewer extends StatefulWidget {
  final double size;
  final bool autoRotate;

  const Cup3DViewer({
    super.key,
    this.size = 200,
    this.autoRotate = true,
  });

  @override
  State<Cup3DViewer> createState() => _Cup3DViewerState();
}

class _Cup3DViewerState extends State<Cup3DViewer> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  double _manualAngleX = 0.2;
  double _manualAngleY = 0.0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    );
    if (widget.autoRotate) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: GestureDetector(
        onPanUpdate: (details) {
          setState(() {
            _manualAngleY += details.delta.dx * 0.01;
            _manualAngleX -= details.delta.dy * 0.01;
          });
        },
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            final angleY = _manualAngleY + (_controller.value * 2 * math.pi);
            return SizedBox(
              width: widget.size,
              height: widget.size,
              child: CustomPaint(
                painter: _Cup3DPainter(
                  angleX: _manualAngleX,
                  angleY: angleY,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _Cup3DPainter extends CustomPainter {
  final double angleX;
  final double angleY;

  _Cup3DPainter({required this.angleX, required this.angleY});

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final radiusTop = size.width * 0.35;
    final radiusBottom = size.width * 0.25;
    final cupHeight = size.height * 0.55;

    final shadowPaint = Paint()
      ..color = Colors.black.withValues(alpha: 0.2)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 12);

    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(cx, cy + cupHeight / 2 + 15),
        width: radiusBottom * 2.2,
        height: radiusBottom * 0.8,
      ),
      shadowPaint,
    );

    final bodyGradient = const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        FlybyColors.burgundyLight,
        FlybyColors.burgundy,
        FlybyColors.burgundyDark,
      ],
      stops: [0.0, 0.5, 1.0],
    );

    final rect = Rect.fromLTWH(0, 0, size.width, size.height);
    final bodyPaint = Paint()
      ..shader = bodyGradient.createShader(rect)
      ..style = PaintingStyle.fill;

    final path = Path();
    final topY = cy - cupHeight / 2;
    final bottomY = cy + cupHeight / 2;

    path.moveTo(cx - radiusTop, topY);
    path.lineTo(cx + radiusTop, topY);
    path.lineTo(cx + radiusBottom, bottomY);
    path.lineTo(cx - radiusBottom, bottomY);
    path.close();

    canvas.drawPath(path, bodyPaint);

    final rimPaint = Paint()
      ..color = FlybyColors.grayishBlue
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.5;

    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(cx, topY),
        width: radiusTop * 2,
        height: radiusTop * 0.4,
      ),
      rimPaint,
    );

    final emblemPaint = Paint()
      ..color = FlybyColors.grayishBlue
      ..style = PaintingStyle.fill;

    final emblemX = cx + math.sin(angleY) * (radiusTop * 0.3);
    canvas.drawCircle(Offset(emblemX, cy), 12, emblemPaint);
  }

  @override
  bool shouldRepaint(covariant _Cup3DPainter oldDelegate) {
    return oldDelegate.angleY != angleY || oldDelegate.angleX != angleX;
  }
}
