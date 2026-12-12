class OfferModel {
  final String id;
  final String titleAr;
  final String titleEn;
  final String descAr;
  final String descEn;
  final String bannerUrl;
  final DateTime startDate;
  final DateTime endDate;
  final bool isActive;
  final List<String> targetBranchIds;
  final String? associatedProductId;
  final double? discountPercentage;
  final int priority;

  const OfferModel({
    required this.id,
    required this.titleAr,
    required this.titleEn,
    required this.descAr,
    required this.descEn,
    required this.bannerUrl,
    required this.startDate,
    required this.endDate,
    this.isActive = true,
    this.targetBranchIds = const [],
    this.associatedProductId,
    this.discountPercentage,
    this.priority = 0,
  });

  String getTitle(bool isArabic) => isArabic ? titleAr : titleEn;
  String getDescription(bool isArabic) => isArabic ? descAr : descEn;

  bool isValidNow() {
    final now = DateTime.now();
    return isActive && now.isAfter(startDate) && now.isBefore(endDate);
  }

  bool isTargetedForBranch(String? branchId) {
    if (targetBranchIds.isEmpty) return true;
    if (branchId == null) return true;
    return targetBranchIds.contains(branchId);
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'titleAr': titleAr,
        'titleEn': titleEn,
        'descAr': descAr,
        'descEn': descEn,
        'bannerUrl': bannerUrl,
        'startDate': startDate.toIso8601String(),
        'endDate': endDate.toIso8601String(),
        'isActive': isActive,
        'targetBranchIds': targetBranchIds,
        'associatedProductId': associatedProductId,
        'discountPercentage': discountPercentage,
        'priority': priority,
      };

  factory OfferModel.fromJson(Map<String, dynamic> json) => OfferModel(
        id: json['id'] as String,
        titleAr: json['titleAr'] as String,
        titleEn: json['titleEn'] as String,
        descAr: json['descAr'] as String? ?? '',
        descEn: json['descEn'] as String? ?? '',
        bannerUrl: json['bannerUrl'] as String? ?? '',
        startDate: json['startDate'] is String
            ? DateTime.parse(json['startDate'] as String)
            : DateTime.now(),
        endDate: json['endDate'] is String
            ? DateTime.parse(json['endDate'] as String)
            : DateTime.now().add(const Duration(days: 30)),
        isActive: json['isActive'] as bool? ?? true,
        targetBranchIds: (json['targetBranchIds'] as List<dynamic>?)
                ?.map((e) => e as String)
                .toList() ??
            const [],
        associatedProductId: json['associatedProductId'] as String?,
        discountPercentage: (json['discountPercentage'] as num?)?.toDouble(),
        priority: json['priority'] as int? ?? 0,
      );
}
