import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../core/flyby_colors.dart';

class LiquidParticleBackground extends StatefulWidget {
  final Widget child;

  const LiquidParticleBackground({super.key, required this.child});

  @override
  State<LiquidParticleBackground> createState() => _LiquidParticleBackgroundState();
}

class _LiquidParticleBackgroundState extends State<LiquidParticleBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<_Particle> _particles = [];
  final math.Random _random = math.Random();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..repeat();

    for (int i = 0; i < 20; i++) {
      _particles.add(
        _Particle(
          x: _random.nextDouble(),
          y: _random.nextDouble(),
          radius: _random.nextDouble() * 2.5 + 1.5,
          speed: _random.nextDouble() * 0.0008 + 0.0003,
          opacity: _random.nextDouble() * 0.4 + 0.2,
        ),
      );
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
      child: AnimatedBuilder(
        animation: _controller,
        child: widget.child,
        builder: (context, child) {
          for (var p in _particles) {
            p.y -= p.speed;
            if (p.y < 0) p.y = 1.0;
          }
          return CustomPaint(
            painter: _ParticlePainter(particles: _particles),
            child: child,
          );
        },
      ),
    );
  }
}

class _Particle {
  double x;
  double y;
  double radius;
  double speed;
  double opacity;

  _Particle({
    required this.x,
    required this.y,
    required this.radius,
    required this.speed,
    required this.opacity,
  });
}

class _ParticlePainter extends CustomPainter {
  final List<_Particle> particles;

  _ParticlePainter({required this.particles});

  @override
  void paint(Canvas canvas, Size size) {
    final particlePaint = Paint()
      ..color = FlybyColors.grayishBlue
      ..style = PaintingStyle.fill;

    for (var p in particles) {
      particlePaint.color = FlybyColors.grayishBlue.withValues(alpha: p.opacity);
      canvas.drawCircle(
        Offset(p.x * size.width, p.y * size.height),
        p.radius,
        particlePaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _ParticlePainter oldDelegate) => true;
}
