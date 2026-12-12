import 'package:flutter/material.dart';
import '../core/flyby_colors.dart';

class LiquidHoverButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;
  final IconData? icon;
  final bool isAccent;

  const LiquidHoverButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.icon,
    this.isAccent = false,
  });

  @override
  State<LiquidHoverButton> createState() => _LiquidHoverButtonState();
}

class _LiquidHoverButtonState extends State<LiquidHoverButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _fillController;
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _fillController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
  }

  @override
  void dispose() {
    _fillController.dispose();
    super.dispose();
  }

  void _onHover(bool hover) {
    setState(() => _isHovered = hover);
    if (hover) {
      _fillController.forward();
    } else {
      _fillController.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    final baseBg = widget.isAccent ? FlybyColors.grayishBlue : FlybyColors.burgundy;
    final fillBg = widget.isAccent ? FlybyColors.burgundy : FlybyColors.grayishBlue;
    final baseFg = widget.isAccent ? FlybyColors.burgundy : FlybyColors.background;
    final fillFg = widget.isAccent ? FlybyColors.background : FlybyColors.burgundy;

    return MouseRegion(
      onEnter: (_) => _onHover(true),
      onExit: (_) => _onHover(false),
      child: AnimatedScale(
        scale: _isHovered ? 1.03 : 1.0,
        duration: const Duration(milliseconds: 150),
        child: Container(
          height: 44,
          decoration: BoxDecoration(
            color: baseBg,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: widget.isAccent ? FlybyColors.burgundy : FlybyColors.borderAccent,
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: baseBg.withValues(alpha: _isHovered ? 0.4 : 0.2),
                blurRadius: _isHovered ? 12 : 6,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          clipBehavior: Clip.antiAlias,
          child: Stack(
            children: [
              // Animated Liquid Fill Rise
              AnimatedBuilder(
                animation: _fillController,
                builder: (context, child) {
                  return FractionallySizedBox(
                    widthFactor: 1.0,
                    heightFactor: _fillController.value,
                    alignment: Alignment.bottomCenter,
                    child: Container(
                      decoration: BoxDecoration(
                        color: fillBg,
                      ),
                    ),
                  );
                },
              ),
              // Button Content
              Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: widget.onPressed,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (widget.icon != null) ...[
                          Icon(
                            widget.icon,
                            size: 18,
                            color: _isHovered ? fillFg : baseFg,
                          ),
                          const SizedBox(width: 8),
                        ],
                        Text(
                          widget.text,
                          style: TextStyle(
                            color: _isHovered ? fillFg : baseFg,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                            letterSpacing: 0.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
