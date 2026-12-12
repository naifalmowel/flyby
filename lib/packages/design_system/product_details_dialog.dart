import 'package:flutter/material.dart';
import '../core/flyby_colors.dart';
import '../shared_models/product_model.dart';
import 'flyby_button.dart';

class ProductDetailsDialog extends StatefulWidget {
  final ProductModel product;
  final bool isArabic;
  final String? selectedBranchId;
  final Function({
    required ProductSizeModel? selectedSize,
    required List<ProductAddOnModel> selectedAddOns,
    required int quantity,
  }) onAddToCart;

  const ProductDetailsDialog({
    super.key,
    required this.product,
    required this.isArabic,
    this.selectedBranchId,
    required this.onAddToCart,
  });

  @override
  State<ProductDetailsDialog> createState() => _ProductDetailsDialogState();
}

class _ProductDetailsDialogState extends State<ProductDetailsDialog> {
  ProductSizeModel? _selectedSize;
  final Set<String> _selectedAddOnIds = {};
  int _quantity = 1;

  @override
  void initState() {
    super.initState();
    if (widget.product.sizes.isNotEmpty) {
      _selectedSize = widget.product.sizes.first;
    }
  }

  double get _computedUnitPrice {
    double base = widget.product.getEffectivePrice(widget.selectedBranchId);
    if (_selectedSize != null) {
      base += _selectedSize!.priceModifier;
    }
    for (final addOn in widget.product.addOns) {
      if (_selectedAddOnIds.contains(addOn.id)) {
        base += addOn.price;
      }
    }
    return base;
  }

  double get _computedTotalPrice => _computedUnitPrice * _quantity;

  @override
  Widget build(BuildContext context) {
    final name = widget.product.getName(widget.isArabic);
    final desc = widget.product.getDescription(widget.isArabic);
    final currencyText = widget.isArabic ? 'د.إ' : 'AED';

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      clipBehavior: Clip.antiAlias,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 500, maxHeight: 650),
        child: Column(
          children: [
            // Header Image Stack
            Stack(
              children: [
                AspectRatio(
                  aspectRatio: 2.0,
                  child: Image.network(
                    widget.product.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, _) => Container(
                      color: FlybyColors.surfaceWarm,
                      child: const Icon(Icons.local_cafe, size: 64, color: FlybyColors.burgundy),
                    ),
                  ),
                ),
                Positioned(
                  top: 12,
                  right: widget.isArabic ? null : 12,
                  left: widget.isArabic ? 12 : null,
                  child: CircleAvatar(
                    backgroundColor: Colors.black.withOpacity(0.5),
                    child: IconButton(
                      icon: const Icon(Icons.close, color: Colors.white),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ),
                ),
              ],
            ),
            // Body Scroll View
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        color: FlybyColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      desc,
                      style: const TextStyle(
                        fontSize: 14,
                        color: FlybyColors.textSecondary,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Size Selector
                    if (widget.product.sizes.isNotEmpty) ...[
                      Text(
                        widget.isArabic ? 'اختر الحجم:' : 'Select Size:',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                          color: FlybyColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        children: widget.product.sizes.map((size) {
                          final isSelected = _selectedSize?.id == size.id;
                          return ChoiceChip(
                            label: Text(
                              size.priceModifier > 0
                                  ? '${size.getName(widget.isArabic)} (+${size.priceModifier} $currencyText)'
                                  : size.getName(widget.isArabic),
                              style: TextStyle(
                                color: isSelected ? Colors.white : FlybyColors.textPrimary,
                                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                              ),
                            ),
                            selected: isSelected,
                            selectedColor: FlybyColors.burgundy,
                            backgroundColor: FlybyColors.background,
                            onSelected: (selected) {
                              if (selected) {
                                setState(() => _selectedSize = size);
                              }
                            },
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 16),
                    ],
                    // Add-ons Selector
                    if (widget.product.addOns.isNotEmpty) ...[
                      Text(
                        widget.isArabic ? 'الإضافات الاختيارية:' : 'Optional Add-ons:',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                          color: FlybyColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Column(
                        children: widget.product.addOns.map((addOn) {
                          final isChecked = _selectedAddOnIds.contains(addOn.id);
                          return CheckboxListTile(
                            contentPadding: EdgeInsets.zero,
                            activeColor: FlybyColors.burgundy,
                            title: Text(
                              addOn.getName(widget.isArabic),
                              style: const TextStyle(fontSize: 14),
                            ),
                            subtitle: Text(
                              '+${addOn.price.toStringAsFixed(2)} $currencyText',
                              style: const TextStyle(fontSize: 12, color: FlybyColors.burgundy),
                            ),
                            value: isChecked,
                            onChanged: (val) {
                              setState(() {
                                if (val == true) {
                                  _selectedAddOnIds.add(addOn.id);
                                } else {
                                  _selectedAddOnIds.remove(addOn.id);
                                }
                              });
                            },
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 16),
                    ],
                    // Quantity Stepper
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          widget.isArabic ? 'الكمية:' : 'Quantity:',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                            color: FlybyColors.textPrimary,
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: FlybyColors.background,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: FlybyColors.border),
                          ),
                          child: Row(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.remove, size: 18),
                                onPressed: _quantity > 1
                                    ? () => setState(() => _quantity--)
                                    : null,
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 12),
                                child: Text(
                                  '$_quantity',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.add, size: 18),
                                onPressed: () => setState(() => _quantity++),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            // Footer Action
            Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: FlybyColors.border)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          widget.isArabic ? 'الإجمالي:' : 'Total:',
                          style: const TextStyle(fontSize: 12, color: FlybyColors.textSecondary),
                        ),
                        Text(
                          '${_computedTotalPrice.toStringAsFixed(2)} $currencyText',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: FlybyColors.burgundy,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    flex: 2,
                    child: FlybyButton(
                      text: widget.isArabic ? 'إضافة للسلة' : 'Add to Cart',
                      icon: Icons.add_shopping_cart,
                      onPressed: () {
                        final selectedAddOns = widget.product.addOns
                            .where((a) => _selectedAddOnIds.contains(a.id))
                            .toList();
                        widget.onAddToCart(
                          selectedSize: _selectedSize,
                          selectedAddOns: selectedAddOns,
                          quantity: _quantity,
                        );
                        Navigator.of(context).pop();
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
