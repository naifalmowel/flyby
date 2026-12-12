import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../shared_models/offer_model.dart';
import 'mock_data.dart';

abstract class OfferRepository {
  Future<List<OfferModel>> getActiveOffers({String? branchId});
}

class MockOfferRepository implements OfferRepository {
  @override
  Future<List<OfferModel>> getActiveOffers({String? branchId}) async {
    await Future.delayed(const Duration(milliseconds: 150));
    final list = MockData.offers
        .where((o) => o.isValidNow() && o.isTargetedForBranch(branchId))
        .toList();
    list.sort((a, b) => b.priority.compareTo(a.priority));
    return list;
  }
}

final offerRepositoryProvider = Provider<OfferRepository>((ref) {
  return MockOfferRepository();
});
