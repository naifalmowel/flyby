import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import '../../packages/cart/cart_notifier.dart';
import '../../packages/core/flyby_colors.dart';
import '../../packages/design_system/floating_dock.dart';
import '../../packages/design_system/offer_banner_card.dart';
import '../../packages/design_system/product_card.dart';
import '../../packages/design_system/product_details_dialog.dart';
import '../../packages/firebase_services/catalog_repository.dart';
import '../../packages/firebase_services/offer_repository.dart';
import '../../packages/localization/localization_provider.dart';
import '../../packages/shared_models/offer_model.dart';
import '../../packages/shared_models/product_model.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _slowFadeController;
  late Animation<double> _slowFadeAnimation;

  // Cached Futures to guarantee ultra-fast 60fps scrolling without reloads
  Future<List<ProductModel>>? _productsFuture;
  Future<List<OfferModel>>? _offersFuture;
  String? _cachedBranchId;

  @override
  void initState() {
    super.initState();
    // Slow Luxury Image Fade-In Animation (1400ms duration)
    _slowFadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );
    _slowFadeAnimation = CurvedAnimation(
      parent: _slowFadeController,
      curve: Curves.easeOutCubic,
    );
    _slowFadeController.forward();
  }

  @override
  void dispose() {
    _slowFadeController.dispose();
    super.dispose();
  }

  void _loadDataIfNeeded(String? branchId) {
    if (_productsFuture == null || _cachedBranchId != branchId) {
      _cachedBranchId = branchId;
      _productsFuture = ref.read(catalogRepositoryProvider).getProducts(branchId: branchId);
      _offersFuture = ref.read(offerRepositoryProvider).getActiveOffers(branchId: branchId);
    }
  }

  void _openProductDialog(ProductModel product, bool isArabic, String? branchId) {
    showDialog(
      context: context,
      builder: (context) => ProductDetailsDialog(
        product: product,
        isArabic: isArabic,
        selectedBranchId: branchId,
        onAddToCart: ({required selectedSize, required selectedAddOns, required quantity}) {
          ref.read(cartProvider.notifier).addToCart(
                product: product,
                selectedSize: selectedSize,
                selectedAddOns: selectedAddOns,
                quantity: quantity,
              );
          showFlybyToast(
            context,
            isArabic
                ? 'تمت إضافة ${product.nameAr} إلى السلة بنجاح'
                : 'Added ${product.nameEn} to cart successfully',
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final strings = ref.watch(stringsProvider);
    final isArabic = strings.isArabic;
    final cartState = ref.watch(cartProvider);
    final selectedBranch = cartState.selectedBranch;
    final isDesktop = MediaQuery.of(context).size.width > 900;

    _loadDataIfNeeded(selectedBranch?.id);

    final screenHeight = MediaQuery.of(context).size.height;
    final heroHeight = isDesktop
        ? (screenHeight * 0.88).clamp(580.0, 880.0)
        : (screenHeight * 0.78).clamp(480.0, 680.0);

    return Scaffold(
      backgroundColor: FlybyColors.background,
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                // 1. Bab Al Shams Inspired Panoramic Hero Section with Slow Image Fade-In
                SizedBox(
                  height: heroHeight,
                  width: double.infinity,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      // Slow Fade-In Panoramic Cover Image Asset
                      FadeTransition(
                        opacity: _slowFadeAnimation,
                        child: Image.asset(
                          'assets/images/cover.webp',
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, _) => Container(color: FlybyColors.burgundyDark),
                        ),
                      ),

                      // Layered Vignette Gradient Overlay for High Text Legibility
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.black.withValues(alpha: 0.45),
                              Colors.transparent,
                              FlybyColors.burgundyDark.withValues(alpha: 0.75),
                              FlybyColors.burgundyDark,
                            ],
                            stops: const [0.0, 0.35, 0.8, 1.0],
                          ),
                        ),
                      ),

                      // Asymmetrical Luxury Editorial Typography Overlay
                      Positioned.fill(
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: isDesktop ? 64 : 20,
                            vertical: isDesktop ? 48 : 28,
                          ),
                          child: Align(
                            alignment: isArabic ? Alignment.bottomRight : Alignment.bottomLeft,
                            child: ConstrainedBox(
                              constraints: BoxConstraints(maxWidth: isDesktop ? 750 : 500),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.end,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ShadBadge(
                                    backgroundColor: FlybyColors.burgundy,
                                    foregroundColor: FlybyColors.grayishBlue,
                                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
                                    child: Text(
                                      strings.brandSlogan,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12,
                                        letterSpacing: 1.2,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 14),
                                  Text(
                                    strings.welcomeMessage,
                                    textAlign: TextAlign.start,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w900,
                                      fontSize: isDesktop ? 44 : 26,
                                      height: 1.15,
                                      shadows: [
                                        Shadow(
                                          color: Colors.black.withValues(alpha: 0.6),
                                          blurRadius: 12,
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  Text(
                                    strings.heroSubtitle,
                                    textAlign: TextAlign.start,
                                    style: TextStyle(
                                      color: Colors.white.withValues(alpha: 0.90),
                                      fontSize: isDesktop ? 16 : 14,
                                      height: 1.45,
                                    ),
                                  ),
                                  const SizedBox(height: 24),
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      ShadButton(
                                        size: ShadButtonSize.sm,
                                        backgroundColor: FlybyColors.burgundy,
                                        foregroundColor: Colors.white,
                                        onPressed: () => context.go('/menu'),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            const Icon(LucideIcons.coffee, size: 14),
                                            const SizedBox(width: 6),
                                            Text(strings.exploreMenu, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      ShadButton.outline(
                                        size: ShadButtonSize.sm,
                                        backgroundColor: Colors.black.withValues(alpha: 0.35),
                                        foregroundColor: Colors.white,
                                        onPressed: () => context.go('/contact'),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            const Icon(LucideIcons.messageSquare, size: 14),
                                            const SizedBox(width: 6),
                                            Text(strings.navContact, style: const TextStyle(fontSize: 12)),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 20),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Main Content Canvas (Solid Cream Background)
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: isDesktop ? 48 : 16,
                    vertical: isDesktop ? 28 : 16,
                  ),
                  child: SizedBox(
                    width: double.infinity,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 2. Active Campaign Offers Section
                        FutureBuilder(
                          future: _offersFuture,
                          builder: (context, snapshot) {
                            if (!snapshot.hasData || snapshot.data!.isEmpty) {
                              return const SizedBox.shrink();
                            }
                            final offers = snapshot.data!;
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      strings.specialPromotions,
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: isDesktop ? 24 : 20,
                                        color: FlybyColors.textPrimary,
                                      ),
                                    ),
                                    ShadButton.outline(
                                      size: ShadButtonSize.sm,
                                      onPressed: () => context.go('/offers'),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(isArabic ? 'عرض كل العروضات' : 'View All Offers'),
                                          const SizedBox(width: 6),
                                          const Icon(LucideIcons.arrowRight, size: 14),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                SizedBox(
                                  height: 175,
                                  child: ListView.builder(
                                    scrollDirection: Axis.horizontal,
                                    itemCount: offers.length,
                                    itemBuilder: (context, index) {
                                      final offer = offers[index];
                                      return Container(
                                        width: 320,
                                        margin: const EdgeInsets.only(right: 12),
                                        child: OfferBannerCard(
                                          offer: offer,
                                          isArabic: isArabic,
                                          onTap: () => context.go('/offers'),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                                const SizedBox(height: 32),
                              ],
                            );
                          },
                        ),

                        // 3. Category Discovery Showcase
                        Text(
                          isArabic ? 'استكشف التشكيلة الحصرية' : 'Explore Collections',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: isDesktop ? 24 : 20,
                            color: FlybyColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 12),
                        LayoutBuilder(
                          builder: (context, constraints) {
                            final crossAxisCount = constraints.maxWidth > 1000
                                ? 4
                                : (constraints.maxWidth > 600 ? 2 : 2);
                            return GridView.count(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              crossAxisCount: crossAxisCount,
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 12,
                              childAspectRatio: isDesktop ? 1.4 : 1.3,
                              children: [
                                _CategoryVisualCard(
                                  title: isArabic ? 'القهوة الساخنة' : 'Hot Coffee',
                                  subtitle: isArabic ? '12 مشروب ممتاز' : '12 Crafted Drinks',
                                  icon: LucideIcons.coffee,
                                  onTap: () => context.go('/menu'),
                                ),
                                _CategoryVisualCard(
                                  title: isArabic ? 'المشروبات الباردة' : 'Iced Beverages',
                                  subtitle: isArabic ? '14 مشروب منعش' : '14 Iced Specialties',
                                  icon: LucideIcons.snowflake,
                                  onTap: () => context.go('/menu'),
                                ),
                                _CategoryVisualCard(
                                  title: isArabic ? 'المخبوزات الفرنسية' : 'French Bakery',
                                  subtitle: isArabic ? '8 أصناف طازجة' : '8 Fresh Baked Items',
                                  icon: LucideIcons.sparkles,
                                  onTap: () => context.go('/menu'),
                                ),
                                _CategoryVisualCard(
                                  title: isArabic ? 'الحلويات والمادلين' : 'Sweets & Cookies',
                                  subtitle: isArabic ? '10 أصناف فاخرة' : '10 Artisanal Sweets',
                                  icon: LucideIcons.heart,
                                  onTap: () => context.go('/menu'),
                                ),
                              ],
                            );
                          },
                        ),
                        const SizedBox(height: 32),

                        // 4. Full Featured Menu Grid (Full-Width Responsive Web Grid: 5 Cols on Desktop, 2 on Mobile)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              strings.featuredProducts,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: isDesktop ? 24 : 20,
                                color: FlybyColors.textPrimary,
                              ),
                            ),
                            TextButton(
                              onPressed: () => context.go('/menu'),
                              child: Text(isArabic ? 'القائمة الكاملة' : 'Full Menu'),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        FutureBuilder(
                          future: _productsFuture,
                          builder: (context, snapshot) {
                            if (snapshot.connectionState == ConnectionState.waiting) {
                              return const Center(
                                child: Padding(
                                  padding: EdgeInsets.all(32),
                                  child: CircularProgressIndicator(),
                                ),
                              );
                            }
                            final products = snapshot.data ?? [];

                            return LayoutBuilder(
                              builder: (context, constraints) {
                                final crossAxisCount = constraints.maxWidth > 1200
                                    ? 5
                                    : (constraints.maxWidth > 850 ? 4 : (constraints.maxWidth > 550 ? 3 : 2));
                                return GridView.builder(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: crossAxisCount,
                                    crossAxisSpacing: 14,
                                    mainAxisSpacing: 14,
                                    childAspectRatio: 0.74,
                                  ),
                                  itemCount: products.length,
                                  itemBuilder: (context, index) {
                                    final product = products[index];
                                    return ProductCard(
                                      product: product,
                                      isArabic: isArabic,
                                      onTap: () => _openProductDialog(product, isArabic, selectedBranch?.id),
                                      onAddToCart: () => _openProductDialog(product, isArabic, selectedBranch?.id),
                                    );
                                  },
                                );
                              },
                            );
                          },
                        ),
                        const SizedBox(height: 60),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Floating Dock (Shown Only on Desktop Web)
          if (isDesktop)
            const Positioned(
              bottom: 20,
              left: 0,
              right: 0,
              child: Center(
                child: FloatingDock(),
              ),
            ),
        ],
      ),
    );
  }
}

/// Visual Category Banner Card Widget
class _CategoryVisualCard extends StatefulWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  const _CategoryVisualCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  @override
  State<_CategoryVisualCard> createState() => _CategoryVisualCardState();
}

class _CategoryVisualCardState extends State<_CategoryVisualCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedScale(
        scale: _isHovered ? 1.03 : 1.0,
        duration: const Duration(milliseconds: 180),
        child: ShadCard(
          padding: EdgeInsets.zero,
          backgroundColor: FlybyColors.burgundyDark,
          border: ShadBorder.all(
            color: _isHovered ? FlybyColors.grayishBlue : FlybyColors.border,
            width: _isHovered ? 1.5 : 1.0,
          ),
          child: InkWell(
            onTap: widget.onTap,
            borderRadius: BorderRadius.circular(12),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    FlybyColors.burgundyDark,
                    FlybyColors.burgundy,
                  ],
                ),
              ),
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Icon(widget.icon, color: FlybyColors.grayishBlue, size: 22),
                      const Icon(LucideIcons.arrowRight, color: Colors.white70, size: 14),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        widget.subtitle,
                        style: const TextStyle(
                          color: FlybyColors.grayishBlue,
                          fontSize: 11,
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
    );
  }
}
