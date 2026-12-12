import 'package:flutter/material.dart';
import '../core/flyby_colors.dart';
import '../shared_models/product_model.dart';
import 'flyby_button.dart';

class CoffeeBuilderStudio extends StatefulWidget {
  final ProductModel product;
  final bool isArabic;
  final Function({
    required ProductSizeModel? selectedSize,
    required List<ProductAddOnModel> selectedAddOns,
    required int quantity,
  }) onAddToCart;

  const CoffeeBuilderStudio({
    super.key,
    required this.product,
    required this.isArabic,
    required this.onAddToCart,
  });

  @override
  State<CoffeeBuilderStudio> createState() => _CoffeeBuilderStudioState();
}

class _CoffeeBuilderStudioState extends State<CoffeeBuilderStudio> {
  ProductSizeModel? _selectedSize;
  final List<ProductAddOnModel> _selectedAddOns = [];
  int _quantity = 1;
  double _coffeeRatio = 0.5; // 0.0 Milk to 1.0 Extra Espresso
  double _sweetnessLevel = 0.5; // Sweetness

  @override
  void initState() {
    super.initState();
    if (widget.product.sizes.isNotEmpty) {
      _selectedSize = widget.product.sizes.first;
    }
  }

  double _calculateTotal() {
    double total = widget.product.basePrice;
    if (_selectedSize != null) {
      total += _selectedSize!.priceModifier;
    }
    for (var addOn in _selectedAddOns) {
      total += addOn.price;
    }
    return total * _quantity;
  }

  @override
  Widget build(BuildContext context) {
    final name = widget.product.getName(widget.isArabic);
    final currencyText = widget.isArabic ? 'د.إ' : 'AED';

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(16),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 750, maxHeight: 680),
        child: Container(
          decoration: BoxDecoration(
            gradient: FlybyColors.burgundyGradient,
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: FlybyColors.borderAccent, width: 1.5),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.6),
                blurRadius: 30,
                spreadRadius: 4,
              ),
            ],
          ),
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              // Header Bar
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.science, color: FlybyColors.grayishBlue, size: 24),
                      const SizedBox(width: 10),
                      Text(
                        widget.isArabic ? 'استوديو تخصيص القهوة - FLYBY LAB' : 'FLYBY LAB — Coffee Studio',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          letterSpacing: 1.0,
                        ),
                      ),
                    ],
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.white70),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              const Divider(color: FlybyColors.borderAccent, height: 24),

              Expanded(
                child: Row(
                  children: [
                    // Visual Beaker Cup Dynamic Liquid Animation Side
                    Expanded(
                      flex: 2,
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.25),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: FlybyColors.borderAccent),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              name,
                              style: const TextStyle(
                                color: FlybyColors.background,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 16),
                            // Beaker Layer Stack
                            Container(
                              width: 110,
                              height: 200,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(color: Colors.white70, width: 2),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(14),
                                child: Column(
                                  children: [
                                    // Milk Layer
                                    Expanded(
                                      flex: ((1.0 - _coffeeRatio) * 100).toInt().clamp(1, 100),
                                      child: Container(
                                        color: Colors.white.withValues(alpha: 0.9),
                                        child: const Center(
                                          child: Text('Milk', style: TextStyle(fontSize: 10, color: Colors.black)),
                                        ),
                                      ),
                                    ),
                                    // Espresso Layer
                                    Expanded(
                                      flex: (_coffeeRatio * 100).toInt().clamp(1, 100),
                                      child: Container(
                                        color: FlybyColors.burgundyDark,
                                        child: const Center(
                                          child: Text('Espresso', style: TextStyle(fontSize: 10, color: Colors.white)),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              '${_calculateTotal().toStringAsFixed(2)} $currencyText',
                              style: const TextStyle(
                                color: FlybyColors.grayishBlue,
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 20),

                    // Controls Sliders & Selection Options Side
                    Expanded(
                      flex: 3,
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Coffee Ratio Slider
                            Text(
                              widget.isArabic ? 'نسبة القهوة للحليب:' : 'Coffee Ratio:',
                              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                            ),
                            Slider(
                              value: _coffeeRatio,
                              activeColor: FlybyColors.grayishBlue,
                              inactiveColor: Colors.white24,
                              onChanged: (v) => setState(() => _coffeeRatio = v),
                            ),
                            const SizedBox(height: 12),

                            // Sweetness Slider
                            Text(
                              widget.isArabic ? 'درجة الحلاوة:' : 'Sweetness Level:',
                              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                            ),
                            Slider(
                              value: _sweetnessLevel,
                              activeColor: FlybyColors.grayishBlue,
                              inactiveColor: Colors.white24,
                              onChanged: (v) => setState(() => _sweetnessLevel = v),
                            ),
                            const SizedBox(height: 16),

                            // Sizes Options
                            if (widget.product.sizes.isNotEmpty) ...[
                              Text(
                                widget.isArabic ? 'الحجم:' : 'Select Size:',
                                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 8),
                              Wrap(
                                spacing: 8,
                                children: widget.product.sizes.map((s) {
                                  final isSel = _selectedSize?.id == s.id;
                                  return ChoiceChip(
                                    label: Text(s.getName(widget.isArabic)),
                                    selected: isSel,
                                    selectedColor: FlybyColors.grayishBlue,
                                    backgroundColor: Colors.white10,
                                    labelStyle: TextStyle(
                                      color: isSel ? FlybyColors.burgundy : Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    onSelected: (_) => setState(() => _selectedSize = s),
                                  );
                                }).toList(),
                              ),
                              const SizedBox(height: 16),
                            ],

                            // Add-Ons Options
                            if (widget.product.addOns.isNotEmpty) ...[
                              Text(
                                widget.isArabic ? 'الإضافات الخاصة:' : 'Special Add-Ons:',
                                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 8),
                              Column(
                                children: widget.product.addOns.map((a) {
                                  final isSel = _selectedAddOns.any((item) => item.id == a.id);
                                  return CheckboxListTile(
                                    title: Text(a.getName(widget.isArabic), style: const TextStyle(color: Colors.white, fontSize: 13)),
                                    subtitle: Text('+${a.price} $currencyText', style: const TextStyle(color: FlybyColors.grayishBlue, fontSize: 11)),
                                    value: isSel,
                                    activeColor: FlybyColors.grayishBlue,
                                    checkColor: FlybyColors.burgundy,
                                    contentPadding: EdgeInsets.zero,
                                    onChanged: (val) {
                                      setState(() {
                                        if (val == true) {
                                          _selectedAddOns.add(a);
                                        } else {
                                          _selectedAddOns.removeWhere((item) => item.id == a.id);
                                        }
                                      });
                                    },
                                  );
                                }).toList(),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),
              // Bottom Action Button
              FlybyButton(
                text: widget.isArabic ? 'اعتماد وصناعة الطلب ☕' : 'Craft & Add to Order ☕',
                variant: FlybyButtonVariant.primary,
                width: double.infinity,
                onPressed: () {
                  widget.onAddToCart(
                    selectedSize: _selectedSize,
                    selectedAddOns: _selectedAddOns,
                    quantity: _quantity,
                  );
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
