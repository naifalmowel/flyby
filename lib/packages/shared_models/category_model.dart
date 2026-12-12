class CategoryModel {
  final String id;
  final String nameAr;
  final String nameEn;
  final String icon;
  final int sortOrder;
  final bool isActive;

  const CategoryModel({
    required this.id,
    required this.nameAr,
    required this.nameEn,
    required this.icon,
    required this.sortOrder,
    this.isActive = true,
  });

  String getName(bool isArabic) => isArabic ? nameAr : nameEn;

  Map<String, dynamic> toJson() => {
        'id': id,
        'nameAr': nameAr,
        'nameEn': nameEn,
        'icon': icon,
        'sortOrder': sortOrder,
        'isActive': isActive,
      };

  factory CategoryModel.fromJson(Map<String, dynamic> json) => CategoryModel(
        id: json['id'] as String,
        nameAr: json['nameAr'] as String,
        nameEn: json['nameEn'] as String,
        icon: json['icon'] as String? ?? 'local_cafe',
        sortOrder: json['sortOrder'] as int? ?? 0,
        isActive: json['isActive'] as bool? ?? true,
      );
}
