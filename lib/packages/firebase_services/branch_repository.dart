import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../location_services/haversine_calculator.dart';
import '../location_services/location_service.dart';
import '../shared_models/branch_model.dart';
import 'mock_data.dart';

abstract class BranchRepository {
  Future<List<BranchModel>> getBranches({LocationUserPosition? userPosition});
}

class MockBranchRepository implements BranchRepository {
  @override
  Future<List<BranchModel>> getBranches({LocationUserPosition? userPosition}) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final rawBranches = MockData.branches.where((b) => b.isActive).toList();

    if (userPosition == null) {
      return rawBranches;
    }

    final calculatedBranches = rawBranches.map((branch) {
      final distance = HaversineCalculator.calculateDistance(
        startLat: userPosition.latitude,
        startLng: userPosition.longitude,
        endLat: branch.lat,
        endLng: branch.lng,
      );
      return branch.copyWithDistance(distance);
    }).toList();

    calculatedBranches.sort((a, b) {
      if (a.distanceInKm == null) return 1;
      if (b.distanceInKm == null) return -1;
      return a.distanceInKm!.compareTo(b.distanceInKm!);
    });

    return calculatedBranches;
  }
}

final branchRepositoryProvider = Provider<BranchRepository>((ref) {
  return MockBranchRepository();
});
