import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import '../../packages/cart/cart_notifier.dart';
import '../../packages/core/flyby_colors.dart';
import '../../packages/design_system/flyby_logo.dart';
import '../../packages/localization/localization_provider.dart';
import '../screens/about_screen.dart';
import '../screens/branches_screen.dart';
import '../screens/cart_screen.dart';
import '../screens/contact_screen.dart';
import '../screens/home_screen.dart';
import '../screens/menu_screen.dart';
import '../screens/offers_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      ShellRoute(
        builder: (context, state, child) {
          return AppShell(child: child);
        },
        routes: [
          GoRoute(
            path: '/',
            builder: (context, state) => const HomeScreen(),
          ),
          GoRoute(
            path: '/menu',
            builder: (context, state) => const MenuScreen(),
          ),
          GoRoute(
            path: '/offers',
            builder: (context, state) => const OffersScreen(),
          ),
          GoRoute(
            path: '/branches',
            builder: (context, state) => const BranchesScreen(),
          ),
          GoRoute(
            path: '/cart',
            builder: (context, state) => const CartScreen(),
          ),
          GoRoute(
            path: '/about',
            builder: (context, state) => const AboutScreen(),
          ),
          GoRoute(
            path: '/contact',
            builder: (context, state) => const ContactScreen(),
          ),
        ],
      ),
    ],
  );
});

class AppShell extends ConsumerStatefulWidget {
  final Widget child;

  const AppShell({super.key, required this.child});

  @override
  ConsumerState<AppShell> createState() => _AppShellState();
}

class _AppShellState extends ConsumerState<AppShell> {
  bool _isScrolled = false;

  int _calculateSelectedIndex(BuildContext context) {
    final String location = GoRouterState.of(context).matchedLocation;
    if (location == '/') return 0;
    if (location.startsWith('/menu')) return 1;
    if (location.startsWith('/contact')) return 2;
    if (location.startsWith('/cart')) return 3;
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final strings = ref.watch(stringsProvider);
    final localeNotifier = ref.read(localeProvider.notifier);
    final cartState = ref.watch(cartProvider);
    final isArabic = strings.isArabic;
    final isDesktop = MediaQuery.of(context).size.width > 900;
    final selectedIndex = _calculateSelectedIndex(context);

    final navFgColor = _isScrolled ? FlybyColors.burgundy : Colors.white;

    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(isDesktop ? 80 : 80),
          child: NotificationListener<ScrollNotification>(
            onNotification: (notification) {
              if (notification.metrics.axis == Axis.vertical) {
                final isScrolled = notification.metrics.pixels > 20;
                if (isScrolled != _isScrolled) {
                  setState(() => _isScrolled = isScrolled);
                }
              }
              return false;
            },
            child: SafeArea(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 500),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                decoration: BoxDecoration(
                  color: _isScrolled
                      ? FlybyColors.background.withValues(alpha: 0.96)
                      : Colors.transparent,
                  boxShadow: _isScrolled
                      ? [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.06),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ]
                      : [],
                ),
                child: isDesktop
                    ? Container(
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 6),
                        child: Row(
                          children: [
                            // Official Brand Logo
                            Align(
                              alignment: Alignment.topLeft,
                              child: InkWell(
                                onTap: () => context.go('/'),
                                child: const FlybyLogo(height: 68),
                              ),
                            ),
                            const SizedBox(width: 32),
                            // Web Navigation Links & Actions
                            Expanded(
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    _WebNavLink(label: strings.navHome, path: '/', isSelected: selectedIndex == 0, isScrolled: _isScrolled),
                                    _WebNavLink(label: strings.navMenu, path: '/menu', isSelected: selectedIndex == 1, isScrolled: _isScrolled),
                                    _WebNavLink(label: strings.navOffers, path: '/offers', isSelected: false, isScrolled: _isScrolled),
                                    _WebNavLink(label: strings.navContact, path: '/contact', isSelected: selectedIndex == 2, isScrolled: _isScrolled),
                                    _WebNavLink(label: strings.navAbout, path: '/about', isSelected: false, isScrolled: _isScrolled),
                                    const SizedBox(width: 20),
                                    // Language Switcher
                                    TextButton.icon(
                                      style: TextButton.styleFrom(foregroundColor: navFgColor),
                                      onPressed: () => localeNotifier.toggleLanguage(),
                                      icon: Icon(LucideIcons.globe, size: 18, color: navFgColor),
                                      label: Text(
                                        isArabic ? 'English' : 'العربية',
                                        style: TextStyle(color: navFgColor, fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                    const SizedBox(width: 14),
                                    // Cart Button
                                    ElevatedButton.icon(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: FlybyColors.burgundy,
                                        foregroundColor: FlybyColors.background,
                                        elevation: 2,
                                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                      ),
                                      onPressed: () => context.go('/cart'),
                                      icon: const Icon(LucideIcons.shoppingBag, size: 18),
                                      label: Text('${strings.navCart} (${cartState.itemCount})'),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                    : Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        child: Row(
                          children: [
                            // Mobile Header Logo
                            InkWell(
                              onTap: () => context.go('/'),
                              child: const FlybyLogo(height: 70),
                            ),
                            const Spacer(),
                            // Language Toggle
                            IconButton(
                              icon: Icon(LucideIcons.globe, color: navFgColor, size: 20),
                              tooltip: isArabic ? 'English' : 'العربية',
                              onPressed: () => localeNotifier.toggleLanguage(),
                            ),
                            // Shopping Bag Cart Link
                            Stack(
                              alignment: Alignment.center,
                              children: [
                                IconButton(
                                  icon: Icon(LucideIcons.shoppingBag, color: navFgColor, size: 24),
                                  onPressed: () => context.go('/cart'),
                                ),
                                if (cartState.itemCount > 0)
                                  Positioned(
                                    top: 4,
                                    right: isArabic ? null : 4,
                                    left: isArabic ? 4 : null,
                                    child: Container(
                                      padding: const EdgeInsets.all(4),
                                      decoration: const BoxDecoration(
                                        color: FlybyColors.burgundy,
                                        shape: BoxShape.circle,
                                      ),
                                      child: Text(
                                        '${cartState.itemCount}',
                                        style: const TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.bold,
                                          color: FlybyColors.background,
                                          height: 1.0,
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        ),
                      ),
              ),
            ),
          ),
        ),
        body: NotificationListener<ScrollNotification>(
          onNotification: (notification) {
            if (notification.metrics.axis == Axis.vertical) {
              final isScrolled = notification.metrics.pixels > 20;
              if (isScrolled != _isScrolled) {
                setState(() => _isScrolled = isScrolled);
              }
            }
            return false;
          },
          child: widget.child,
        ),
        bottomNavigationBar: isDesktop
            ? null
            : BottomNavigationBar(
                backgroundColor: FlybyColors.background,
                selectedItemColor: FlybyColors.burgundy,
                unselectedItemColor: FlybyColors.burgundy.withValues(alpha: 0.65),
                showSelectedLabels: true,
                showUnselectedLabels: true,
                selectedFontSize: 11,
                unselectedFontSize: 11,
                type: BottomNavigationBarType.fixed,
                currentIndex: selectedIndex,
                onTap: (index) {
                  switch (index) {
                    case 0:
                      context.go('/');
                      break;
                    case 1:
                      context.go('/menu');
                      break;
                    case 2:
                      context.go('/contact');
                      break;
                    case 3:
                      context.go('/cart');
                      break;
                  }
                },
                items: [
                  BottomNavigationBarItem(
                    icon: const Icon(LucideIcons.house, size: 20),
                    activeIcon: const Icon(LucideIcons.house, size: 22),
                    label: strings.navHome,
                  ),
                  BottomNavigationBarItem(
                    icon: const Icon(LucideIcons.coffee, size: 20),
                    activeIcon: const Icon(LucideIcons.coffee, size: 22),
                    label: strings.navMenu,
                  ),
                  BottomNavigationBarItem(
                    icon: const Icon(LucideIcons.messageSquare, size: 20),
                    activeIcon: const Icon(LucideIcons.messageSquare, size: 22),
                    label: strings.navContact,
                  ),
                  BottomNavigationBarItem(
                    icon: Stack(
                      children: [
                        const Icon(LucideIcons.shoppingBag, size: 20),
                        if (cartState.itemCount > 0)
                          Positioned(
                            right: 0,
                            top: 0,
                            child: CircleAvatar(
                              radius: 5,
                              backgroundColor: FlybyColors.burgundy,
                            ),
                          ),
                      ],
                    ),
                    activeIcon: const Icon(LucideIcons.shoppingBag, size: 22),
                    label: strings.navCart,
                  ),
                ],
              ),
      ),
    );
  }
}

class _WebNavLink extends StatelessWidget {
  final String label;
  final String path;
  final bool isSelected;
  final bool isScrolled;

  const _WebNavLink({
    required this.label,
    required this.path,
    required this.isSelected,
    required this.isScrolled,
  });

  @override
  Widget build(BuildContext context) {
    final color = isScrolled
        ? (isSelected ? FlybyColors.burgundy : FlybyColors.textSecondary)
        : (isSelected ? Colors.white : Colors.white70);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: TextButton(
        onPressed: () => context.go(path),
        child: Text(
          label,
          style: TextStyle(
            color: color,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
            fontSize: 15,
          ),
        ),
      ),
    );
  }
}
