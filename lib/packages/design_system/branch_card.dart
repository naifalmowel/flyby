import 'package:flutter/material.dart';
import '../core/flyby_colors.dart';
import '../location_services/location_service.dart';
import '../shared_models/branch_model.dart';

class BranchCard extends StatelessWidget {
  final BranchModel branch;
  final bool isArabic;
  final bool isSelected;
  final VoidCallback onSelect;

  const BranchCard({
    super.key,
    required this.branch,
    required this.isArabic,
    required this.isSelected,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final name = branch.getName(isArabic);
    final address = branch.getAddress(isArabic);
    final hours = branch.getWorkingHours(isArabic);
    final kmText = isArabic ? 'كم' : 'km away';

    return Card(
      elevation: isSelected ? 3 : 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(
          color: isSelected ? FlybyColors.burgundy : FlybyColors.border,
          width: isSelected ? 2 : 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Branch Image with Memory Caching
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    branch.imageUrl,
                    cacheWidth: 300,
                    width: 70,
                    height: 70,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, _) => Container(
                      width: 70,
                      height: 70,
                      color: FlybyColors.surfaceWarm,
                      child: const Icon(Icons.storefront, color: FlybyColors.burgundy),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                // Branch Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              name,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: FlybyColors.textPrimary,
                              ),
                            ),
                          ),
                          if (branch.distanceInKm != null)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: FlybyColors.burgundyLight.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                '${branch.distanceInKm} $kmText',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                  color: FlybyColors.burgundy,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.location_on_outlined, size: 14, color: FlybyColors.greyishBlue),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              address,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontSize: 12, color: FlybyColors.textSecondary),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.access_time, size: 14, color: FlybyColors.greyishBlue),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              hours,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontSize: 12, color: FlybyColors.textSecondary),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Services Tags
            if (branch.services.isNotEmpty)
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: branch.services.map((service) {
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: FlybyColors.background,
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: FlybyColors.border),
                    ),
                    child: Text(
                      service,
                      style: const TextStyle(fontSize: 11, color: FlybyColors.burgundy),
                    ),
                  );
                }).toList(),
              ),
            const SizedBox(height: 12),
            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isSelected ? FlybyColors.grayishBlue : FlybyColors.burgundy,
                      foregroundColor: isSelected ? FlybyColors.burgundy : Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                    ),
                    onPressed: onSelect,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          isSelected ? Icons.check_circle : Icons.check,
                          size: 16,
                          color: isSelected ? FlybyColors.burgundy : Colors.white,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          isSelected
                              ? (isArabic ? 'الفرع المحدد' : 'Selected')
                              : (isArabic ? 'اختيار هذا الفرع' : 'Select Branch'),
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  onPressed: () {
                    LocationService.openMapDirections(branch.lat, branch.lng, name);
                  },
                  tooltip: isArabic ? 'فتح الاتجاهات' : 'Get Directions',
                  style: IconButton.styleFrom(
                    backgroundColor: FlybyColors.greyishBlue.withValues(alpha: 0.15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  icon: const Icon(Icons.directions, color: FlybyColors.burgundy),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
