import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../packages/cart/cart_notifier.dart';
import '../../packages/core/flyby_colors.dart';
import '../../packages/design_system/category_pill.dart';
import '../../packages/design_system/product_card.dart';
import '../../packages/design_system/product_details_dialog.dart';
import '../../packages/firebase_services/catalog_repository.dart';
import '../../packages/localization/localization_provider.dart';
import '../../packages/shared_models/category_model.dart';
import '../../packages/shared_models/product_model.dart';

class MenuScreen extends ConsumerStatefulWidget {
  const MenuScreen({super.key});

  @override
  ConsumerState<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends ConsumerState<MenuScreen> {
  String _selectedCategoryId = 'all';
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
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

    final categoriesAsync = ref.watch(catalogRepositoryProvider).getCategories();
    final productsAsync = ref.watch(catalogRepositoryProvider).getProducts(
          categoryId: _selectedCategoryId,
          branchId: selectedBranch?.id,
        );

    return Scaffold(
      backgroundColor: FlybyColors.background,
      body: SingleChildScrollView(
        padding: EdgeInsets.all(isDesktop ? 28 : 16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1100),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Clearance Spacing for Floating Header
                SizedBox(height: isDesktop ? 90 : 80),

                // Header Title
                Text(
                  strings.navMenu,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: isDesktop ? 28 : 22,
                    color: FlybyColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 12),

                // Search Input Field
                TextField(
                  controller: _searchController,
                  onChanged: (val) => setState(() => _searchQuery = val.trim()),
                  decoration: InputDecoration(
                    hintText: strings.searchPlaceholder,
                    prefixIcon: const Icon(Icons.search, color: FlybyColors.greyishBlue),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _searchQuery = '');
                            },
                          )
                        : null,
                    filled: true,
                    fillColor: FlybyColors.surfaceCard,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: const BorderSide(color: FlybyColors.border),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: const BorderSide(color: FlybyColors.border),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: const BorderSide(color: FlybyColors.burgundy, width: 2),
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // Categories Bar
                FutureBuilder<List<CategoryModel>>(
                  future: categoriesAsync,
                  builder: (context, snapshot) {
                    final categories = snapshot.data ?? [];
                    return SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          CategoryPill(
                            label: strings.allCategories,
                            isSelected: _selectedCategoryId == 'all',
                            icon: Icons.grid_view,
                            onTap: () => setState(() => _selectedCategoryId = 'all'),
                          ),
                          ...categories.map((cat) {
                            return CategoryPill(
                              label: cat.getName(isArabic),
                              isSelected: _selectedCategoryId == cat.id,
                              icon: Icons.local_cafe,
                              onTap: () => setState(() => _selectedCategoryId = cat.id),
                            );
                          }),
                        ],
                      ),
                    );
                  },
                ),
                const SizedBox(height: 10),

                // Products Grid View (2 Columns on Mobile, 4 on Desktop, Unified Tight Gap)
                FutureBuilder<List<ProductModel>>(
                  future: productsAsync,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(
                        child: Padding(
                          padding: EdgeInsets.all(32),
                          child: CircularProgressIndicator(),
                        ),
                      );
                    }
                    var products = snapshot.data ?? [];

                    // Filter search query
                    if (_searchQuery.isNotEmpty) {
                      final q = _searchQuery.toLowerCase();
                      products = products.where((p) {
                        return p.nameAr.toLowerCase().contains(q) ||
                            p.nameEn.toLowerCase().contains(q) ||
                            p.descAr.toLowerCase().contains(q) ||
                            p.descEn.toLowerCase().contains(q);
                      }).toList();
                    }

                    if (products.isEmpty) {
                      return Center(
                        child: Padding(
                          padding: const EdgeInsets.all(32),
                          child: Column(
                            children: [
                              const Icon(Icons.search_off, size: 48, color: FlybyColors.textMuted),
                              const SizedBox(height: 12),
                              Text(
                                strings.noProductsFound,
                                style: const TextStyle(fontSize: 15, color: FlybyColors.textSecondary),
                              ),
                            ],
                          ),
                        ),
                      );
                    }

                    return LayoutBuilder(
                      builder: (context, constraints) {
                        final crossAxisCount = constraints.maxWidth > 900
                            ? 4
                            : (constraints.maxWidth > 600 ? 3 : 2);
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
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
