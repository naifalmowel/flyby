import 'package:flutter/material.dart';
import '../core/flyby_colors.dart';
import '../shared_models/offer_model.dart';

class OfferBannerCard extends StatelessWidget {
  final OfferModel offer;
  final bool isArabic;
  final VoidCallback onTap;

  const OfferBannerCard({
    super.key,
    required this.offer,
    required this.isArabic,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final title = offer.getTitle(isArabic);
    final desc = offer.getDescription(isArabic);

    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: InkWell(
        onTap: onTap,
        child: Container(
          height: 170,
          color: FlybyColors.burgundyDark,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.network(
                offer.bannerUrl,
                cacheWidth: 600,
                fit: BoxFit.cover,
                errorBuilder: (_, __, _) => Container(
                  color: FlybyColors.burgundy,
                  child: const Center(
                    child: Icon(Icons.local_offer, size: 48, color: FlybyColors.grayishBlue),
                  ),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      Colors.black.withValues(alpha: 0.85),
                      Colors.transparent,
                    ],
                  ),
                ),
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    if (offer.discountPercentage != null)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        margin: const EdgeInsets.only(bottom: 4),
                        decoration: BoxDecoration(
                          color: FlybyColors.burgundy,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '${offer.discountPercentage!.toInt()}% ${isArabic ? 'خصم' : 'OFF'}',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 11,
                            color: FlybyColors.background,
                          ),
                        ),
                      ),
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      desc,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
