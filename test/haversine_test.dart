import 'package:flutter_test/flutter_test.dart';
import 'package:flyby/packages/location_services/haversine_calculator.dart';

void main() {
  group('HaversineCalculator Tests', () {
    test('Calculates accurate distance between Dubai Marina and Abu Dhabi Corniche', () {
      // Dubai Marina (~25.07725, 55.13322) to Abu Dhabi Corniche (~24.47890, 54.34000)
      final distance = HaversineCalculator.calculateDistance(
        startLat: 25.07725,
        startLng: 55.13322,
        endLat: 24.47890,
        endLng: 54.34000,
      );

      // Distance should be approximately 104 km
      expect(distance, greaterThan(95.0));
      expect(distance, lessThan(115.0));
    });

    test('Zero distance for identical coordinates', () {
      final distance = HaversineCalculator.calculateDistance(
        startLat: 25.07725,
        startLng: 55.13322,
        endLat: 25.07725,
        endLng: 55.13322,
      );

      expect(distance, equals(0.0));
    });
  });
}
