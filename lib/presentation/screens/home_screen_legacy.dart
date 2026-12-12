import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import '../../packages/cart/cart_notifier.dart';
import '../../packages/core/flyby_colors.dart';
import '../../packages/design_system/branch_card.dart';
import '../../packages/design_system/floating_dock.dart';
import '../../packages/design_system/offer_banner_card.dart';
import '../../packages/design_system/product_card.dart';
import '../../packages/design_system/product_details_dialog.dart';
import '../../packages/firebase_services/branch_repository.dart';
import '../../packages/firebase_services/catalog_repository.dart';
import '../../packages/firebase_services/offer_repository.dart';
import '../../packages/localization/localization_provider.dart';
import '../../packages/location_services/location_service.dart';
import '../../packages/shared_models/branch_model.dart';
import '../../packages/shared_models/offer_model.dart';
import '../../packages/shared_models/product_model.dart';

/// Legacy Backup Version of HomeScreen (Preserved for instant fallback if requested)
class HomeScreenLegacy extends ConsumerStatefulWidget {
  const HomeScreenLegacy({super.key});

  @override
  ConsumerState<HomeScreenLegacy> createState() => _HomeScreenLegacyState();
}

class _HomeScreenLegacyState extends ConsumerState<HomeScreenLegacy> {
  LocationUserPosition? _userPosition;

  Future<List<ProductModel>>? _productsFuture;
  Future<List<OfferModel>>? _offersFuture;
  Future<List<BranchModel>>? _branchesFuture;
  String? _cachedBranchId;
  LocationUserPosition? _cachedUserPosition;

  @override
  void initState() {
    super.initState();
    _fetchLocation();
  }

  Future<void> _fetchLocation() async {
    final pos = await LocationService.getCurrentPosition();
    if (mounted) {
      setState(() {
        _userPosition = pos;
        _branchesFuture = null;
      });
    }
  }

  void _loadDataIfNeeded(String? branchId) {
    if (_productsFuture == null || _cachedBranchId != branchId) {
      _cachedBranchId = branchId;
      _productsFuture = ref.read(catalogRepositoryProvider).getProducts(branchId: branchId);
      _offersFuture = ref.read(offerRepositoryProvider).getActiveOffers(branchId: branchId);
    }
    if (_branchesFuture == null || _cachedUserPosition != _userPosition) {
      _cachedUserPosition = _userPosition;
      _branchesFuture = ref.read(branchRepositoryProvider).getBranches(userPosition: _userPosition);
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
        ? (screenHeight * 0.66).clamp(500.0, 750.0)
        : (screenHeight * 0.75).clamp(480.0, 680.0);

    return Scaffold(
      backgroundColor: FlybyColors.background,
      body: Stack(
        children: [
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.0, end: 1.0),
            duration: const Duration(milliseconds: 350),
            builder: (context, opacityValue, child) {
              return Opacity(
                opacity: opacityValue,
                child: child,
              );
            },
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Stack(
                    children: [
                      SizedBox(
                        height: heroHeight,
                        width: double.infinity,
                        child: Image.asset(
                          'assets/images/cover.webp',
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, _) => Container(
                            color: FlybyColors.background,
                          ),
                        ),
                      ),
                      Container(
                        height: heroHeight,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              FlybyColors.background.withValues(alpha: 0.8),
                              FlybyColors.background.withValues(alpha: 0.35),
                              FlybyColors.burgundy.withValues(alpha: 0.85),
                              FlybyColors.burgundyDark,
                            ],
                            stops: const [0.0, 0.35, 0.75, 1.0],
                          ),
                        ),
                      ),
                      Positioned.fill(
                        child: Padding(
                          padding: EdgeInsets.only(
                            top: isDesktop ? 100 : 85,
                            bottom: 24,
                            left: isDesktop ? 64 : 20,
                            right: isDesktop ? 64 : 20,
                          ),
                          child: Align(
                            alignment: isArabic ? Alignment.centerRight : Alignment.centerLeft,
                            child: ConstrainedBox(
                              constraints: BoxConstraints(maxWidth: isDesktop ? 700 : 500),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ShadBadge(
                                    backgroundColor: FlybyColors.burgundy,
                                    foregroundColor: FlybyColors.grayishBlue,
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                                    child: Text(
                                      strings.brandSlogan,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12,
                                        letterSpacing: 1.0,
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
                                      fontSize: isDesktop ? 38 : 24,
                                      height: 1.18,
                                      shadows: [
                                        Shadow(
                                          color: Colors.black.withValues(alpha: 0.5),
                                          blurRadius: 10,
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  Text(
                                    strings.heroSubtitle,
                                    textAlign: TextAlign.start,
                                    style: TextStyle(
                                      color: Colors.white.withValues(alpha: 0.88),
                                      fontSize: isDesktop ? 16 : 14,
                                      height: 1.45,
                                    ),
                                  ),
                                  const SizedBox(height: 20),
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
                                      const SizedBox(width: 10),
                                      ShadButton.outline(
                                        size: ShadButtonSize.sm,
                                        backgroundColor: Colors.black.withValues(alpha: 0.3),
                                        foregroundColor: Colors.white,
                                        onPressed: () => context.go('/branches'),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            const Icon(LucideIcons.mapPin, size: 14),
                                            const SizedBox(width: 6),
                                            Text(strings.navBranches, style: const TextStyle(fontSize: 12)),
                                          ],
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
                    ],
                  ),
                  Padding(
                    padding: EdgeInsets.all(isDesktop ? 28 : 14),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 1200),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: FlybyColors.surfaceCard,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: FlybyColors.border),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.03),
                                  blurRadius: 8,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: FlybyColors.burgundy.withValues(alpha: 0.1),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(LucideIcons.mapPin, color: FlybyColors.burgundy, size: 20),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        strings.selectedBranch,
                                        style: const TextStyle(fontSize: 10, color: FlybyColors.textMuted, letterSpacing: 0.5),
                                      ),
                                      Text(
                                        selectedBranch != null
                                            ? selectedBranch.getName(isArabic)
                                            : (isArabic ? 'انقر لاختيار الفرع المفضل لديك' : 'Click to select your branch'),
                                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                                      ),
                                    ],
                                  ),
                                ),
                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: FlybyColors.burgundy,
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                                    minimumSize: const Size(40, 36),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                  ),
                                  onPressed: () => context.go('/branches'),
                                  child: Text(isArabic ? 'تغيير' : 'Change', style: const TextStyle(fontSize: 13)),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 24),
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
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 20,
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
                                  const SizedBox(height: 8),
                                  SizedBox(
                                    height: 170,
                                    child: ListView.builder(
                                      scrollDirection: Axis.horizontal,
                                      itemCount: offers.length,
                                      itemBuilder: (context, index) {
                                        final offer = offers[index];
                                        return Container(
                                          width: 310,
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
                                  const SizedBox(height: 24),
                                ],
                              );
                            },
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                strings.featuredProducts,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                  color: FlybyColors.textPrimary,
                                ),
                              ),
                              TextButton(
                                onPressed: () => context.go('/menu'),
                                child: Text(isArabic ? 'القائمة الكاملة' : 'Full Menu'),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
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
                                  final crossAxisCount = constraints.maxWidth > 1000
                                      ? 4
                                      : (constraints.maxWidth > 650 ? 3 : 2);
                                  return GridView.builder(
                                    shrinkWrap: true,
                                    physics: const NeverScrollableScrollPhysics(),
                                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: crossAxisCount,
                                      crossAxisSpacing: 12,
                                      mainAxisSpacing: 12,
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
                          const SizedBox(height: 28),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                strings.nearestBranch,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                  color: FlybyColors.textPrimary,
                                ),
                              ),
                              IconButton(
                                icon: const Icon(LucideIcons.navigation, color: FlybyColors.burgundy, size: 20),
                                onPressed: _fetchLocation,
                                tooltip: strings.locateNearest,
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          FutureBuilder(
                            future: _branchesFuture,
                            builder: (context, snapshot) {
                              if (!snapshot.hasData || snapshot.data!.isEmpty) {
                                return const SizedBox.shrink();
                              }
                              final nearest = snapshot.data!.first;
                              final isCurrSelected = selectedBranch?.id == nearest.id;
                              return BranchCard(
                                branch: nearest,
                                isArabic: isArabic,
                                isSelected: isCurrSelected,
                                onSelect: () {
                                  ref.read(cartProvider.notifier).selectBranch(nearest);
                                  showFlybyToast(
                                    context,
                                    isArabic
                                        ? 'تم اختيار ${nearest.nameAr} كفرع أساسي'
                                        : 'Selected ${nearest.nameEn} as primary branch',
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
          ),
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
