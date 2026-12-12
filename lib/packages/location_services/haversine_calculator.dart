import 'dart:math';

abstract class HaversineCalculator {
  /// Earth's radius in kilometers
  static const double earthRadiusKm = 6371.0;

  /// Calculates the geographical distance in kilometers between two lat/lng points
  static double calculateDistance({
    required double startLat,
    required double startLng,
    required double endLat,
    required double endLng,
  }) {
    final dLat = _toRadians(endLat - startLat);
    final dLng = _toRadians(endLng - startLng);

    final lat1Rad = _toRadians(startLat);
    final lat2Rad = _toRadians(endLat);

    final a = sin(dLat / 2) * sin(dLat / 2) +
        sin(dLng / 2) * sin(dLng / 2) * cos(lat1Rad) * cos(lat2Rad);

    final c = 2 * atan2(sqrt(a), sqrt(1 - a));

    final distance = earthRadiusKm * c;
    return double.parse(distance.toStringAsFixed(2));
  }

  static double _toRadians(double degree) {
    return degree * pi / 180.0;
  }
}
