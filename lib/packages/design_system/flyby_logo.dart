import 'package:flutter/material.dart';
import '../core/flyby_colors.dart';

class FlybyLogo extends StatelessWidget {
  final double height;
  final bool showSlogan;

  const FlybyLogo({
    super.key,
    this.height = 36,
    this.showSlogan = false,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/logo.png',
      height: height,
      fit: BoxFit.contain,
      errorBuilder: (_, __, _) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: const BoxDecoration(
              color: FlybyColors.grayishBlue,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.local_cafe, size: 20, color: FlybyColors.burgundy),
          ),
          const SizedBox(width: 8),
          const Text(
            'FLYBY',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 20,
              letterSpacing: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
