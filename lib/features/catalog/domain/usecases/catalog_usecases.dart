import '../entities/product.dart';
import '../repositories/catalog_repository.dart';

class GetProducts {
  const GetProducts(this._repo);
  final CatalogRepository _repo;
  Future<List<Product>> call() => _repo.getProducts();
}

enum ProductSort {
  popular('Popular'),
  priceLow('Price: low to high'),
  priceHigh('Price: high to low'),
  rating('Top rated');

  const ProductSort(this.label);
  final String label;
}

class FilterProducts {
  const FilterProducts();

  List<Product> call(
    List<Product> all, {
    String query = '',
    ProductCategory? category,
    ProductSort sort = ProductSort.popular,
  }) {
    final q = query.trim().toLowerCase();
    final result = [
      for (final p in all)
        if ((category == null || p.category == category) && p.name.toLowerCase().contains(q)) p,
    ];
    switch (sort) {
      case ProductSort.popular:
        result.sort((a, b) => b.reviews.compareTo(a.reviews));
      case ProductSort.priceLow:
        result.sort((a, b) => a.price.compareTo(b.price));
      case ProductSort.priceHigh:
        result.sort((a, b) => b.price.compareTo(a.price));
      case ProductSort.rating:
        result.sort((a, b) => b.rating.compareTo(a.rating));
    }
    return result;
  }
}
