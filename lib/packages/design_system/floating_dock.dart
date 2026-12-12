import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import '../cart/cart_notifier.dart';
import '../core/flyby_colors.dart';
import '../localization/localization_provider.dart';

class FloatingDock extends ConsumerWidget {
  const FloatingDock({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = ref.watch(stringsProvider);
    final localeNotifier = ref.read(localeProvider.notifier);
    final cartState = ref.watch(cartProvider);
    final isArabic = strings.isArabic;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: FlybyColors.burgundyDark.withValues(alpha: 0.94),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: FlybyColors.borderAccent, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.35),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Language Switcher Button
          InkWell(
            onTap: () => localeNotifier.toggleLanguage(),
            borderRadius: BorderRadius.circular(20),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: Row(
                children: [
                  const Icon(LucideIcons.globe, color: FlybyColors.grayishBlue, size: 16),
                  const SizedBox(width: 6),
                  Text(
                    isArabic ? 'EN' : 'عربي',
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                ],
              ),
            ),
          ),
          Container(height: 18, width: 1, color: Colors.white24, margin: const EdgeInsets.symmetric(horizontal: 6)),

          // Contact Quick Link
          InkWell(
            onTap: () => context.go('/contact'),
            borderRadius: BorderRadius.circular(20),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: Row(
                children: [
                  const Icon(LucideIcons.messageSquare, color: FlybyColors.grayishBlue, size: 16),
                  const SizedBox(width: 6),
                  Text(
                    strings.navContact,
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 13),
                  ),
                ],
              ),
            ),
          ),
          Container(height: 18, width: 1, color: Colors.white24, margin: const EdgeInsets.symmetric(horizontal: 6)),

          // Shopping Bag Cart Button
          InkWell(
            onTap: () => context.go('/cart'),
            borderRadius: BorderRadius.circular(20),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
              decoration: BoxDecoration(
                color: FlybyColors.background,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.2),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: Row(
                children: [
                  const Icon(LucideIcons.shoppingBag, color: FlybyColors.burgundy, size: 16),
                  const SizedBox(width: 6),
                  Text(
                    '${strings.navCart} (${cartState.itemCount})',
                    style: const TextStyle(
                      color: FlybyColors.burgundy,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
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
