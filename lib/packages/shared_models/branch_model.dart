class BranchModel {
  final String id;
  final String nameAr;
  final String nameEn;
  final String addressAr;
  final String addressEn;
  final double lat;
  final double lng;
  final String whatsappNumber;
  final String workingHoursAr;
  final String workingHoursEn;
  final bool isActive;
  final String imageUrl;
  final List<String> services;

  /// Runtime calculated distance in kilometers
  final double? distanceInKm;

  const BranchModel({
    required this.id,
    required this.nameAr,
    required this.nameEn,
    required this.addressAr,
    required this.addressEn,
    required this.lat,
    required this.lng,
    required this.whatsappNumber,
    required this.workingHoursAr,
    required this.workingHoursEn,
    this.isActive = true,
    required this.imageUrl,
    this.services = const [],
    this.distanceInKm,
  });

  String getName(bool isArabic) => isArabic ? nameAr : nameEn;
  String getAddress(bool isArabic) => isArabic ? addressAr : addressEn;
  String getWorkingHours(bool isArabic) => isArabic ? workingHoursAr : workingHoursEn;

  BranchModel copyWithDistance(double? distance) {
    return BranchModel(
      id: id,
      nameAr: nameAr,
      nameEn: nameEn,
      addressAr: addressAr,
      addressEn: addressEn,
      lat: lat,
      lng: lng,
      whatsappNumber: whatsappNumber,
      workingHoursAr: workingHoursAr,
      workingHoursEn: workingHoursEn,
      isActive: isActive,
      imageUrl: imageUrl,
      services: services,
      distanceInKm: distance,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'nameAr': nameAr,
        'nameEn': nameEn,
        'addressAr': addressAr,
        'addressEn': addressEn,
        'lat': lat,
        'lng': lng,
        'whatsappNumber': whatsappNumber,
        'workingHoursAr': workingHoursAr,
        'workingHoursEn': workingHoursEn,
        'isActive': isActive,
        'imageUrl': imageUrl,
        'services': services,
      };

  factory BranchModel.fromJson(Map<String, dynamic> json) => BranchModel(
        id: json['id'] as String,
        nameAr: json['nameAr'] as String,
        nameEn: json['nameEn'] as String,
        addressAr: json['addressAr'] as String? ?? '',
        addressEn: json['addressEn'] as String? ?? '',
        lat: (json['lat'] as num).toDouble(),
        lng: (json['lng'] as num).toDouble(),
        whatsappNumber: json['whatsappNumber'] as String? ?? '',
        workingHoursAr: json['workingHoursAr'] as String? ?? '',
        workingHoursEn: json['workingHoursEn'] as String? ?? '',
        isActive: json['isActive'] as bool? ?? true,
        imageUrl: json['imageUrl'] as String? ?? '',
        services: (json['services'] as List<dynamic>?)
                ?.map((e) => e as String)
                .toList() ??
            const [],
      );
}
