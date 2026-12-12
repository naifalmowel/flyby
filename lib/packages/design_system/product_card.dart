import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import '../core/flyby_colors.dart';
import '../shared_models/product_model.dart';

class ProductCard extends StatefulWidget {
  final ProductModel product;
  final bool isArabic;
  final VoidCallback onTap;
  final VoidCallback onAddToCart;

  const ProductCard({
    super.key,
    required this.product,
    required this.isArabic,
    required this.onTap,
    required this.onAddToCart,
  });

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final name = widget.product.getName(widget.isArabic);
    final desc = widget.product.getDescription(widget.isArabic);
    final currencyText = widget.isArabic ? 'د.إ' : 'AED';

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        child: ShadCard(
          padding: EdgeInsets.zero,
          backgroundColor: FlybyColors.surfaceCard,
          border: ShadBorder.all(
            color: _isHovered ? FlybyColors.burgundy : FlybyColors.border,
            width: _isHovered ? 1.5 : 1.0,
          ),
          child: InkWell(
            onTap: widget.onTap,
            borderRadius: BorderRadius.circular(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Image Container
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(7)),
                      child: AspectRatio(
                        aspectRatio: 1.4,
                        child: AnimatedScale(
                          scale: _isHovered ? 1.05 : 1.0,
                          duration: const Duration(milliseconds: 250),
                          child: Image.network(
                            widget.product.imageUrl,
                            cacheWidth: 400,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, _) => Container(
                              color: FlybyColors.surfaceWarm,
                              child: const Icon(LucideIcons.coffee, size: 36, color: FlybyColors.burgundy),
                            ),
                          ),
                        ),
                      ),
                    ),
                    if (widget.product.isFeatured)
                      Positioned(
                        top: 8,
                        left: widget.isArabic ? null : 8,
                        right: widget.isArabic ? 8 : null,
                        child: ShadBadge(
                          backgroundColor: FlybyColors.burgundy,
                          foregroundColor: FlybyColors.background,
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(LucideIcons.sparkles, size: 11, color: FlybyColors.grayishBlue),
                              const SizedBox(width: 4),
                              Text(
                                widget.isArabic ? 'الأكثر طلباً' : 'FEATURED',
                                style: const TextStyle(
                                  fontSize: 9,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),

                // Content Area
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: FlybyColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          desc,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 11,
                            color: FlybyColors.textSecondary,
                            height: 1.25,
                          ),
                        ),
                        const Spacer(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '${widget.product.basePrice.toStringAsFixed(2)} $currencyText',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                                color: FlybyColors.burgundy,
                              ),
                            ),
                            ShadButton.ghost(
                              padding: const EdgeInsets.all(6),
                              size: ShadButtonSize.sm,
                              backgroundColor: FlybyColors.burgundy,
                              foregroundColor: Colors.white,
                              onPressed: widget.onAddToCart,
                              child: const Icon(LucideIcons.shoppingBag, size: 15, color: Colors.white),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
