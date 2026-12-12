class ProductSizeModel {
  final String id;
  final String nameAr;
  final String nameEn;
  final double priceModifier;

  const ProductSizeModel({
    required this.id,
    required this.nameAr,
    required this.nameEn,
    this.priceModifier = 0.0,
  });

  String getName(bool isArabic) => isArabic ? nameAr : nameEn;

  Map<String, dynamic> toJson() => {
        'id': id,
        'nameAr': nameAr,
        'nameEn': nameEn,
        'priceModifier': priceModifier,
      };

  factory ProductSizeModel.fromJson(Map<String, dynamic> json) =>
      ProductSizeModel(
        id: json['id'] as String,
        nameAr: json['nameAr'] as String,
        nameEn: json['nameEn'] as String,
        priceModifier: (json['priceModifier'] as num?)?.toDouble() ?? 0.0,
      );
}

class ProductAddOnModel {
  final String id;
  final String nameAr;
  final String nameEn;
  final double price;

  const ProductAddOnModel({
    required this.id,
    required this.nameAr,
    required this.nameEn,
    this.price = 0.0,
  });

  String getName(bool isArabic) => isArabic ? nameAr : nameEn;

  Map<String, dynamic> toJson() => {
        'id': id,
        'nameAr': nameAr,
        'nameEn': nameEn,
        'price': price,
      };

  factory ProductAddOnModel.fromJson(Map<String, dynamic> json) =>
      ProductAddOnModel(
        id: json['id'] as String,
        nameAr: json['nameAr'] as String,
        nameEn: json['nameEn'] as String,
        price: (json['price'] as num?)?.toDouble() ?? 0.0,
      );
}

class BranchOverride {
  final bool isAvailable;
  final double? customPrice;

  const BranchOverride({
    required this.isAvailable,
    this.customPrice,
  });

  Map<String, dynamic> toJson() => {
        'isAvailable': isAvailable,
        'customPrice': customPrice,
      };

  factory BranchOverride.fromJson(Map<String, dynamic> json) => BranchOverride(
        isAvailable: json['isAvailable'] as bool? ?? true,
        customPrice: (json['customPrice'] as num?)?.toDouble(),
      );
}

class ProductModel {
  final String id;
  final String categoryId;
  final String nameAr;
  final String nameEn;
  final String descAr;
  final String descEn;
  final String imageUrl;
  final double basePrice;
  final bool isAvailable;
  final bool isFeatured;
  final int sortOrder;
  final List<ProductSizeModel> sizes;
  final List<ProductAddOnModel> addOns;
  final Map<String, BranchOverride> branchOverrides;

  const ProductModel({
    required this.id,
    required this.categoryId,
    required this.nameAr,
    required this.nameEn,
    required this.descAr,
    required this.descEn,
    required this.imageUrl,
    required this.basePrice,
    this.isAvailable = true,
    this.isFeatured = false,
    this.sortOrder = 0,
    this.sizes = const [],
    this.addOns = const [],
    this.branchOverrides = const {},
  });

  String getName(bool isArabic) => isArabic ? nameAr : nameEn;
  String getDescription(bool isArabic) => isArabic ? descAr : descEn;

  double getEffectivePrice(String? branchId) {
    if (branchId != null && branchOverrides.containsKey(branchId)) {
      final overridePrice = branchOverrides[branchId]?.customPrice;
      if (overridePrice != null) return overridePrice;
    }
    return basePrice;
  }

  bool isAvailableForBranch(String? branchId) {
    if (!isAvailable) return false;
    if (branchId != null && branchOverrides.containsKey(branchId)) {
      return branchOverrides[branchId]!.isAvailable;
    }
    return true;
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'categoryId': categoryId,
        'nameAr': nameAr,
        'nameEn': nameEn,
        'descAr': descAr,
        'descEn': descEn,
        'imageUrl': imageUrl,
        'basePrice': basePrice,
        'isAvailable': isAvailable,
        'isFeatured': isFeatured,
        'sortOrder': sortOrder,
        'sizes': sizes.map((s) => s.toJson()).toList(),
        'addOns': addOns.map((a) => a.toJson()).toList(),
        'branchOverrides': branchOverrides
            .map((key, value) => MapEntry(key, value.toJson())),
      };

  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
        id: json['id'] as String,
        categoryId: json['categoryId'] as String,
        nameAr: json['nameAr'] as String,
        nameEn: json['nameEn'] as String,
        descAr: json['descAr'] as String? ?? '',
        descEn: json['descEn'] as String? ?? '',
        imageUrl: json['imageUrl'] as String? ?? '',
        basePrice: (json['basePrice'] as num).toDouble(),
        isAvailable: json['isAvailable'] as bool? ?? true,
        isFeatured: json['isFeatured'] as bool? ?? false,
        sortOrder: json['sortOrder'] as int? ?? 0,
        sizes: (json['sizes'] as List<dynamic>?)
                ?.map((e) => ProductSizeModel.fromJson(e as Map<String, dynamic>))
                .toList() ??
            const [],
        addOns: (json['addOns'] as List<dynamic>?)
                ?.map((e) => ProductAddOnModel.fromJson(e as Map<String, dynamic>))
                .toList() ??
            const [],
        branchOverrides: (json['branchOverrides'] as Map<String, dynamic>?)?.map(
              (k, v) => MapEntry(k, BranchOverride.fromJson(v as Map<String, dynamic>)),
            ) ??
            const {},
      );
}
