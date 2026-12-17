import '../domain/entities/product.dart';
import '../domain/repositories/catalog_repository.dart';
import 'datasources/seed_products.dart';

class MockCatalogRepository implements CatalogRepository {
  @override
  Future<List<Product>> getProducts() async {
    await Future<void>.delayed(const Duration(milliseconds: 900));
    return kSeedProducts;
  }
}
