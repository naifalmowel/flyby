import 'package:flutter/material.dart';
import '../core/flyby_colors.dart';
import '../shared_models/product_model.dart';

class PerspectiveCarousel extends StatefulWidget {
  final List<ProductModel> products;
  final bool isArabic;
  final Function(ProductModel) onSelectProduct;

  const PerspectiveCarousel({
    super.key,
    required this.products,
    required this.isArabic,
    required this.onSelectProduct,
  });

  @override
  State<PerspectiveCarousel> createState() => _PerspectiveCarouselState();
}

class _PerspectiveCarouselState extends State<PerspectiveCarousel> {
  late PageController _pageController;
  double _currentPage = 0.0;
  int? _hoveredIndex;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.65)
      ..addListener(() {
        setState(() {
          _currentPage = _pageController.page ?? 0.0;
        });
      });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.products.isEmpty) return const SizedBox.shrink();

    return SizedBox(
      height: 380,
      child: PageView.builder(
        controller: _pageController,
        itemCount: widget.products.length,
        itemBuilder: (context, index) {
          final product = widget.products[index];
          final difference = index - _currentPage;
          final scale = (1 - (difference.abs() * 0.2)).clamp(0.8, 1.0);
          final rotateY = difference * 0.25;

          final isHovered = _hoveredIndex == index;

          return Transform(
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001)
              ..rotateY(rotateY)
              ..scale(scale),
            alignment: Alignment.center,
            child: MouseRegion(
              onEnter: (_) => setState(() => _hoveredIndex = index),
              onExit: (_) => setState(() => _hoveredIndex = null),
              child: GestureDetector(
                onTap: () => widget.onSelectProduct(product),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 16),
                  decoration: BoxDecoration(
                    color: FlybyColors.surfaceCard,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: isHovered ? FlybyColors.grayishBlue : FlybyColors.border,
                      width: isHovered ? 2 : 1,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: FlybyColors.burgundy.withValues(alpha: isHovered ? 0.25 : 0.08),
                        blurRadius: isHovered ? 24 : 12,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            flex: 3,
                            child: Stack(
                              children: [
                                Image.network(
                                  product.imageUrl,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, _) => Container(
                                    color: FlybyColors.surfaceWarm,
                                    child: const Center(
                                      child: Icon(Icons.local_cafe, size: 64, color: FlybyColors.burgundy),
                                    ),
                                  ),
                                ),
                                Container(
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.bottomCenter,
                                      end: Alignment.topCenter,
                                      colors: [
                                        Colors.black.withValues(alpha: 0.8),
                                        Colors.transparent,
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    product.getName(widget.isArabic),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                      color: FlybyColors.textPrimary,
                                    ),
                                  ),
                                  Text(
                                    product.getDescription(widget.isArabic),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: FlybyColors.textSecondary,
                                      height: 1.3,
                                    ),
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        '${product.basePrice.toStringAsFixed(2)} ${widget.isArabic ? 'د.إ' : 'AED'}',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 18,
                                          color: FlybyColors.burgundy,
                                        ),
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                        decoration: BoxDecoration(
                                          gradient: FlybyColors.blueAccentGradient,
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: Text(
                                          widget.isArabic ? 'اكتشف النكهة' : 'Discover',
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 12,
                                            color: FlybyColors.obsidian,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),

                      // Floating Ingredient Chips Explosion on Hover
                      if (isHovered) ...[
                        _FloatingIngredientChip(
                          text: widget.isArabic ? '✨ خلطة إسبريسو' : '✨ Espresso Shot',
                          top: 20,
                          left: 20,
                        ),
                        _FloatingIngredientChip(
                          text: widget.isArabic ? '🥛 حليب طازج' : '🥛 Fresh Milk',
                          top: 60,
                          right: 20,
                        ),
                        _FloatingIngredientChip(
                          text: widget.isArabic ? '🍯 حليب مكثف محلى' : '🍯 Sweet Condensed',
                          bottom: 120,
                          left: 30,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _FloatingIngredientChip extends StatelessWidget {
  final String text;
  final double? top;
  final double? bottom;
  final double? left;
  final double? right;

  const _FloatingIngredientChip({
    required this.text,
    this.top,
    this.bottom,
    this.left,
    this.right,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: top,
      bottom: bottom,
      left: left,
      right: right,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: FlybyColors.obsidian.withValues(alpha: 0.85),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: FlybyColors.grayishBlue, width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.3),
              blurRadius: 8,
            ),
          ],
        ),
        child: Text(
          text,
          style: const TextStyle(
            color: FlybyColors.grayishBlue,
            fontWeight: FontWeight.bold,
            fontSize: 11,
          ),
        ),
      ),
    );
  }
}
