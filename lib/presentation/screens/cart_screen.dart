import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import '../../packages/cart/cart_notifier.dart';
import '../../packages/core/flyby_colors.dart';
import '../../packages/design_system/branch_card.dart';
import '../../packages/design_system/flyby_button.dart';
import '../../packages/localization/localization_provider.dart';
import '../../packages/whatsapp_orders/whatsapp_order_service.dart';

class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = ref.watch(stringsProvider);
    final isArabic = strings.isArabic;
    final cartState = ref.watch(cartProvider);
    final cartNotifier = ref.read(cartProvider.notifier);
    final isWide = MediaQuery.of(context).size.width > 900;
    final currencyText = isArabic ? 'د.إ' : 'AED';

    return Scaffold(
      backgroundColor: FlybyColors.background,
      body: SingleChildScrollView(
        padding: EdgeInsets.all(isWide ? 28 : 14),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1150),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Clearance Spacing for Floating Header
                SizedBox(height: isWide ? 90 : 80),

                // Header Bar
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      strings.yourCart,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: isWide ? 26 : 20,
                        color: FlybyColors.textPrimary,
                      ),
                    ),
                    if (cartState.items.isNotEmpty)
                      TextButton.icon(
                        onPressed: () => cartNotifier.clearCart(),
                        icon: const Icon(LucideIcons.trash2, size: 16, color: FlybyColors.error),
                        label: Text(
                          isArabic ? 'تفريغ السلة' : 'Clear Cart',
                          style: const TextStyle(color: FlybyColors.error, fontWeight: FontWeight.bold),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 16),

                if (cartState.items.isEmpty) ...[
                  // Empty Cart State
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 60),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: FlybyColors.burgundy.withValues(alpha: 0.1),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(LucideIcons.shoppingBag, size: 54, color: FlybyColors.burgundy),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            strings.emptyCart,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: FlybyColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            isArabic ? 'تصفح القائمة وأضف مشروباتك ومأكولاتك المفضلة' : 'Browse our menu & add your favorite coffee and bakery',
                            style: const TextStyle(color: FlybyColors.textSecondary, fontSize: 13),
                          ),
                          const SizedBox(height: 24),
                          FlybyButton(
                            text: strings.exploreMenu,
                            icon: Icons.restaurant_menu,
                            onPressed: () => context.go('/menu'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ] else ...[
                  // Cart Content Grid
                  Flex(
                    direction: isWide ? Axis.horizontal : Axis.vertical,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Cart Items List
                      Expanded(
                        flex: isWide ? 3 : 0,
                        child: ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: cartState.items.length,
                          separatorBuilder: (_, __) => const SizedBox(height: 12),
                          itemBuilder: (context, index) {
                            final item = cartState.items[index];
                            final name = item.product.getName(isArabic);

                            return ShadCard(
                              padding: const EdgeInsets.all(14),
                              backgroundColor: FlybyColors.surfaceCard,
                              child: Column(
                                children: [
                                  // Top Section: Image & Product Details (Full Width Title)
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(10),
                                        child: Image.network(
                                          item.product.imageUrl,
                                          cacheWidth: 200,
                                          width: 72,
                                          height: 72,
                                          fit: BoxFit.cover,
                                          errorBuilder: (_, __, _) => Container(
                                            width: 72,
                                            height: 72,
                                            color: FlybyColors.surfaceWarm,
                                            child: const Icon(LucideIcons.coffee, color: FlybyColors.burgundy),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              name,
                                              style: const TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 15,
                                                color: FlybyColors.textPrimary,
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            if (item.selectedSize != null)
                                              Text(
                                                '${isArabic ? 'الحجم:' : 'Size:'} ${item.selectedSize!.getName(isArabic)}',
                                                style: const TextStyle(fontSize: 12, color: FlybyColors.textSecondary),
                                              ),
                                            if (item.selectedAddOns.isNotEmpty)
                                              Text(
                                                '${isArabic ? 'الإضافات:' : 'Add-ons:'} ${item.selectedAddOns.map((a) => a.getName(isArabic)).join(', ')}',
                                                style: const TextStyle(fontSize: 12, color: FlybyColors.textSecondary),
                                              ),
                                            const SizedBox(height: 6),
                                            Text(
                                              '${item.totalPrice.toStringAsFixed(2)} $currencyText',
                                              style: const TextStyle(
                                                fontWeight: FontWeight.bold,
                                                color: FlybyColors.burgundy,
                                                fontSize: 14,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  const Divider(height: 12, color: FlybyColors.border),
                                  // Bottom Section: Quantity Controls & Delete Button
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          IconButton(
                                            icon: const Icon(LucideIcons.minusCircle, size: 20, color: FlybyColors.burgundy),
                                            onPressed: () => cartNotifier.updateQuantity(item.id, item.quantity - 1),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.symmetric(horizontal: 8),
                                            child: Text(
                                              '${item.quantity}',
                                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                                            ),
                                          ),
                                          IconButton(
                                            icon: const Icon(LucideIcons.plusCircle, size: 20, color: FlybyColors.burgundy),
                                            onPressed: () => cartNotifier.updateQuantity(item.id, item.quantity + 1),
                                          ),
                                        ],
                                      ),
                                      IconButton(
                                        icon: const Icon(LucideIcons.trash2, color: FlybyColors.error, size: 20),
                                        onPressed: () => cartNotifier.removeFromCart(item.id),
                                        tooltip: isArabic ? 'حذف' : 'Remove',
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                      if (isWide) const SizedBox(width: 24) else const SizedBox(height: 24),

                      // Order Summary & WhatsApp Button Card
                      Expanded(
                        flex: isWide ? 2 : 0,
                        child: ShadCard(
                          backgroundColor: FlybyColors.surfaceCard,
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                isArabic ? 'ملخص وتأكيد الطلب' : 'Order Summary',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                  color: FlybyColors.textPrimary,
                                ),
                              ),
                              const Divider(height: 24, color: FlybyColors.border),
                              // Selected Branch Header
                              Text(
                                strings.selectedBranch,
                                style: const TextStyle(fontSize: 12, color: FlybyColors.textMuted),
                              ),
                              const SizedBox(height: 8),
                              if (cartState.selectedBranch != null)
                                BranchCard(
                                  branch: cartState.selectedBranch!,
                                  isArabic: isArabic,
                                  isSelected: true,
                                  onSelect: () => context.go('/branches'),
                                )
                              else
                                ElevatedButton.icon(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: FlybyColors.burgundy,
                                    foregroundColor: FlybyColors.background,
                                    minimumSize: const Size(double.infinity, 44),
                                  ),
                                  onPressed: () => context.go('/branches'),
                                  icon: const Icon(LucideIcons.mapPin),
                                  label: Text(isArabic ? 'اختر فرع الاستلام' : 'Choose Branch'),
                                ),
                              const SizedBox(height: 20),
                              // Price Calculations
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(strings.subtotal, style: const TextStyle(color: FlybyColors.textSecondary)),
                                  Text(
                                    '${cartState.subtotal.toStringAsFixed(2)} $currencyText',
                                    style: const TextStyle(fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(isArabic ? 'ضريبة القيمة المضافة (5%)' : 'VAT (5%)', style: const TextStyle(color: FlybyColors.textSecondary, fontSize: 12)),
                                  Text(
                                    isArabic ? 'شاملة في السعر' : 'Included in price',
                                    style: const TextStyle(fontSize: 12, color: FlybyColors.textMuted),
                                  ),
                                ],
                              ),
                              const Divider(height: 24, color: FlybyColors.border),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    strings.total,
                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                  ),
                                  Text(
                                    '${cartState.subtotal.toStringAsFixed(2)} $currencyText',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                      color: FlybyColors.burgundy,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 24),
                              // WhatsApp Direct Order Action
                              FlybyButton(
                                text: strings.sendViaWhatsApp,
                                variant: FlybyButtonVariant.whatsapp,
                                icon: Icons.chat,
                                onPressed: () async {
                                  if (cartState.selectedBranch == null) {
                                    showFlybyToast(context, strings.chooseBranchWarning);
                                    return;
                                  }

                                  final result = await WhatsAppOrderService.sendOrder(
                                    cartItems: cartState.items,
                                    branch: cartState.selectedBranch!,
                                    totalAmount: cartState.subtotal,
                                    isArabic: isArabic,
                                  );

                                  if (!result.success && context.mounted) {
                                    showFlybyToast(context, result.errorMessage ?? 'Error opening WhatsApp');
                                  }
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
