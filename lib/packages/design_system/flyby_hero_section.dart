import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import '../core/app_theme.dart';
import '../core/flyby_colors.dart';

/// Reusable FLYBY Editorial Luxury Hero Section Component
class FlybyHeroSection extends StatefulWidget {
  final bool isArabic;
  final String eyebrow;
  final String headline;
  final String description;
  final String primaryCtaLabel;
  final String secondaryCtaLabel;
  final VoidCallback onPrimaryCta;
  final VoidCallback onSecondaryCta;

  const FlybyHeroSection({
    super.key,
    required this.isArabic,
    required this.eyebrow,
    required this.headline,
    required this.description,
    required this.primaryCtaLabel,
    required this.secondaryCtaLabel,
    required this.onPrimaryCta,
    required this.onSecondaryCta,
  });

  @override
  State<FlybyHeroSection> createState() => _FlybyHeroSectionState();
}

class _FlybyHeroSectionState extends State<FlybyHeroSection>
    with SingleTickerProviderStateMixin {
  late AnimationController _entranceController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _entranceController,
      curve: Curves.easeOut,
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _entranceController,
      curve: Curves.easeOutCubic,
    ));

    _entranceController.forward();
  }

  @override
  void dispose() {
    _entranceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 900;
    final screenHeight = MediaQuery.of(context).size.height;
    final heroHeight = isDesktop
        ? (screenHeight * 0.70).clamp(540.0, 780.0)
        : (screenHeight * 0.85).clamp(520.0, 720.0);

    return Container(
      width: double.infinity,
      color: FlybyColors.background, // Cream #EEEBDD (80%)
      padding: EdgeInsets.only(
        top: isDesktop ? 96 : 80,
        bottom: isDesktop ? 40 : 24,
        left: isDesktop ? 64 : 20,
        right: isDesktop ? 64 : 20,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1280),
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: SlideTransition(
              position: _slideAnimation,
              child: isDesktop
                  ? SizedBox(
                      height: heroHeight - 110,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // Left Content (42% Width Editorial Typography)
                          Expanded(
                            flex: 42,
                            child: FlybyHeroContent(
                              isArabic: widget.isArabic,
                              isDesktop: true,
                              eyebrow: widget.eyebrow,
                              headline: widget.headline,
                              description: widget.description,
                              primaryCtaLabel: widget.primaryCtaLabel,
                              secondaryCtaLabel: widget.secondaryCtaLabel,
                              onPrimaryCta: widget.onPrimaryCta,
                              onSecondaryCta: widget.onSecondaryCta,
                            ),
                          ),
                          const SizedBox(width: 48),
                          // Right Visual (58% Width Coffee Pour Visual)
                          const Expanded(
                            flex: 58,
                            child: FlybyHeroVideo(),
                          ),
                        ],
                      ),
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Mobile Editorial Typography
                        FlybyHeroContent(
                          isArabic: widget.isArabic,
                          isDesktop: false,
                          eyebrow: widget.eyebrow,
                          headline: widget.headline,
                          description: widget.description,
                          primaryCtaLabel: widget.primaryCtaLabel,
                          secondaryCtaLabel: widget.secondaryCtaLabel,
                          onPrimaryCta: widget.onPrimaryCta,
                          onSecondaryCta: widget.onSecondaryCta,
                        ),
                        const SizedBox(height: 20),
                        // Mobile Coffee Pour Visual Container
                        const SizedBox(
                          height: 260,
                          width: double.infinity,
                          child: FlybyHeroVideo(),
                        ),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Hero Content Typography Block
class FlybyHeroContent extends StatelessWidget {
  final bool isArabic;
  final bool isDesktop;
  final String eyebrow;
  final String headline;
  final String description;
  final String primaryCtaLabel;
  final String secondaryCtaLabel;
  final VoidCallback onPrimaryCta;
  final VoidCallback onSecondaryCta;

  const FlybyHeroContent({
    super.key,
    required this.isArabic,
    required this.isDesktop,
    required this.eyebrow,
    required this.headline,
    required this.description,
    required this.primaryCtaLabel,
    required this.secondaryCtaLabel,
    required this.onPrimaryCta,
    required this.onSecondaryCta,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Eyebrow Badge
        ShadBadge(
          backgroundColor: FlybyColors.burgundy.withValues(alpha: 0.12),
          foregroundColor: FlybyColors.burgundy,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          child: Text(
            eyebrow.toUpperCase(),
            style: AppTheme.getTextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: FlybyColors.burgundy,
              isArabic: isArabic,
            ).copyWith(letterSpacing: 1.2),
          ),
        ),
        const SizedBox(height: 16),

        // Large Editorial Headline
        Text(
          headline,
          textAlign: TextAlign.start,
          style: AppTheme.getTextStyle(
            fontSize: isDesktop ? 44 : 28,
            fontWeight: FontWeight.w900,
            color: FlybyColors.burgundy,
            height: 1.15,
            isArabic: isArabic,
            isHeading: true,
          ),
        ),
        const SizedBox(height: 14),

        // Description Body
        Text(
          description,
          textAlign: TextAlign.start,
          style: AppTheme.getTextStyle(
            fontSize: isDesktop ? 16 : 14,
            fontWeight: FontWeight.normal,
            color: FlybyColors.textSecondary,
            height: 1.5,
            isArabic: isArabic,
          ),
        ),
        const SizedBox(height: 24),

        // Minimal Action Buttons
        FlybyHeroActions(
          primaryLabel: primaryCtaLabel,
          secondaryLabel: secondaryCtaLabel,
          onPrimary: onPrimaryCta,
          onSecondary: onSecondaryCta,
        ),
      ],
    );
  }
}

/// Minimal Hero Action Buttons
class FlybyHeroActions extends StatelessWidget {
  final String primaryLabel;
  final String secondaryLabel;
  final VoidCallback onPrimary;
  final VoidCallback onSecondary;

  const FlybyHeroActions({
    super.key,
    required this.primaryLabel,
    required this.secondaryLabel,
    required this.onPrimary,
    required this.onSecondary,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        ShadButton(
          size: ShadButtonSize.sm,
          backgroundColor: FlybyColors.burgundy,
          foregroundColor: FlybyColors.background,
          onPressed: onPrimary,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                primaryLabel,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, letterSpacing: 0.5),
              ),
              const SizedBox(width: 6),
              const Icon(LucideIcons.arrowRight, size: 14),
            ],
          ),
        ),
        ShadButton.outline(
          size: ShadButtonSize.sm,
          backgroundColor: Colors.transparent,
          foregroundColor: FlybyColors.burgundy,
          onPressed: onSecondary,
          child: Text(
            secondaryLabel,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, letterSpacing: 0.5),
          ),
        ),
      ],
    );
  }
}

/// Coffee Pour Visual Display Component
class FlybyHeroVideo extends StatelessWidget {
  const FlybyHeroVideo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: FlybyColors.surfaceCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: FlybyColors.border, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Poster Fallback & High-Res Coffee Pour Asset
          Image.asset(
            'assets/images/cover.webp',
            fit: BoxFit.cover,
            errorBuilder: (_, __, _) => Container(color: FlybyColors.surfaceWarm),
          ),

          // Delicate Gradient Vignette Overlay
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  FlybyColors.burgundy.withValues(alpha: 0.15),
                ],
              ),
            ),
          ),

          // Floating Brand Badge Accent
          Positioned(
            bottom: 16,
            right: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: FlybyColors.burgundy.withValues(alpha: 0.88),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(LucideIcons.coffee, size: 14, color: FlybyColors.grayishBlue),
                  const SizedBox(width: 6),
                  const Text(
                    'FLYBY • UAE',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.0,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
