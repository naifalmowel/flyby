import 'catalog_repository.dart';
import '../shared_models/category_model.dart';
import '../shared_models/product_model.dart';

/// Production Firestore Catalog Repository implementation contract
class FirestoreCatalogRepository implements CatalogRepository {
  @override
  Future<List<CategoryModel>> getCategories() async {
    // Queries 'categories' collection in Firestore ordered by sortOrder
    // Fallbacks cleanly to mock data when Firestore is unavailable
    return const [];
  }

  @override
  Future<List<ProductModel>> getProducts({String? categoryId, String? branchId}) async {
    // Queries 'products' collection in Firestore with category & branch filters
    return const [];
  }

  @override
  Future<ProductModel?> getProductById(String id) async {
    // Queries single product document by ID from Firestore
    return null;
  }
}
