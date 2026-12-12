import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../shared_models/category_model.dart';
import '../shared_models/product_model.dart';
import 'mock_data.dart';

abstract class CatalogRepository {
  Future<List<CategoryModel>> getCategories();
  Future<List<ProductModel>> getProducts({String? categoryId, String? branchId});
  Future<ProductModel?> getProductById(String id);
}

class MockCatalogRepository implements CatalogRepository {
  @override
  Future<List<CategoryModel>> getCategories() async {
    await Future.delayed(const Duration(milliseconds: 150));
    final list = MockData.categories.where((c) => c.isActive).toList();
    list.sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
    return list;
  }

  @override
  Future<List<ProductModel>> getProducts({String? categoryId, String? branchId}) async {
    await Future.delayed(const Duration(milliseconds: 200));
    var list = MockData.products.where((p) => p.isAvailableForBranch(branchId)).toList();
    if (categoryId != null && categoryId != 'all') {
      list = list.where((p) => p.categoryId == categoryId).toList();
    }
    list.sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
    return list;
  }

  @override
  Future<ProductModel?> getProductById(String id) async {
    try {
      return MockData.products.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }
}

final catalogRepositoryProvider = Provider<CatalogRepository>((ref) {
  return MockCatalogRepository();
});
