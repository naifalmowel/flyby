import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../packages/cart/cart_notifier.dart';
import '../../packages/core/flyby_colors.dart';
import '../../packages/design_system/offer_banner_card.dart';
import '../../packages/design_system/product_details_dialog.dart';
import '../../packages/firebase_services/catalog_repository.dart';
import '../../packages/firebase_services/offer_repository.dart';
import '../../packages/localization/localization_provider.dart';
import '../../packages/shared_models/offer_model.dart';

class OffersScreen extends ConsumerWidget {
  const OffersScreen({super.key});

  void _handleOfferClick(BuildContext context, WidgetRef ref, OfferModel offer, bool isArabic) async {
    if (offer.associatedProductId != null) {
      final cartState = ref.read(cartProvider);
      final product = await ref.read(catalogRepositoryProvider).getProductById(offer.associatedProductId!);
      if (product != null && context.mounted) {
        showDialog(
          context: context,
          builder: (context) => ProductDetailsDialog(
            product: product,
            isArabic: isArabic,
            selectedBranchId: cartState.selectedBranch?.id,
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
                    ? 'تمت إضافة العرض (${product.nameAr}) إلى السلة بنجاح'
                    : 'Added offer item (${product.nameEn}) to cart',
              );
            },
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = ref.watch(stringsProvider);
    final isArabic = strings.isArabic;
    final cartState = ref.watch(cartProvider);
    final offersAsync = ref.watch(offerRepositoryProvider).getActiveOffers(branchId: cartState.selectedBranch?.id);

    final isDesktop = MediaQuery.of(context).size.width > 900;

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
                Text(
                  strings.activeOffers,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 28,
                    color: FlybyColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 20),
                FutureBuilder<List<OfferModel>>(
                  future: offersAsync,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(
                        child: Padding(
                          padding: EdgeInsets.all(48),
                          child: CircularProgressIndicator(),
                        ),
                      );
                    }
                    final offers = snapshot.data ?? [];
                    if (offers.isEmpty) {
                      return const Center(
                        child: Padding(
                          padding: EdgeInsets.all(48),
                          child: Text('لا تتوفر عروض حالياً في هذا الفرع'),
                        ),
                      );
                    }
                    return ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: offers.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 16),
                      itemBuilder: (context, index) {
                        final offer = offers[index];
                        return OfferBannerCard(
                          offer: offer,
                          isArabic: isArabic,
                          onTap: () => _handleOfferClick(context, ref, offer, isArabic),
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
