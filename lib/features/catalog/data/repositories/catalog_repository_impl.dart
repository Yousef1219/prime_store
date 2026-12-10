import '../../domain/entities/brand.dart';
import '../../domain/entities/home_feed.dart';
import '../../domain/entities/product.dart';
import '../../domain/entities/product_category.dart';
import '../../domain/repositories/catalog_repository.dart';
import '../datasources/catalog_local_data_source.dart';

class CatalogRepositoryImpl implements CatalogRepository {
  CatalogRepositoryImpl(this._dataSource);

  final CatalogLocalDataSource _dataSource;

  @override
  Future<HomeFeed> getHomeFeed() async {
    final snapshot = await _dataSource.load();
    final products = snapshot.products;
    return HomeFeed(
      categories: snapshot.categories.where((c) => c.isRoot).toList(),
      brands: snapshot.brands,
      offers: products.where((p) => p.isOffer).toList(),
      featured: products.where((p) => p.isFeatured).toList(),
      bestSellers: products.where((p) => p.isBestSeller).toList(),
      topRated: (products.toList()
            ..sort((a, b) => b.rating.compareTo(a.rating)))
          .take(6)
          .toList(),
    );
  }

  @override
  Future<List<Product>> getProducts({
    String? categoryId,
    String? query,
    ProductSort sort = ProductSort.featured,
  }) async {
    final snapshot = await _dataSource.load();
    Iterable<Product> items = snapshot.products;

    if (categoryId != null) {
      items = items.where((p) =>
          p.categoryId == categoryId || p.subCategoryId == categoryId);
    }
    if (query != null && query.trim().isNotEmpty) {
      final q = query.toLowerCase();
      items = items.where((p) =>
          p.name.toLowerCase().contains(q) ||
          p.brand.toLowerCase().contains(q) ||
          p.description.toLowerCase().contains(q));
    }

    final list = items.toList();
    switch (sort) {
      case ProductSort.priceLowHigh:
        list.sort((a, b) => a.price.compareTo(b.price));
      case ProductSort.priceHighLow:
        list.sort((a, b) => b.price.compareTo(a.price));
      case ProductSort.rating:
        list.sort((a, b) => b.rating.compareTo(a.rating));
      case ProductSort.featured:
        break;
    }
    return list;
  }

  @override
  Future<Product> getProductById(String id) async {
    final snapshot = await _dataSource.load();
    return snapshot.products.firstWhere((p) => p.id == id);
  }

  @override
  Future<List<Product>> getRelatedProducts(Product product) async {
    final snapshot = await _dataSource.load();
    return snapshot.products
        .where((p) =>
            p.id != product.id &&
            (p.categoryId == product.categoryId ||
                p.subCategoryId == product.subCategoryId))
        .take(4)
        .toList();
  }

  @override
  Future<List<ProductCategory>> getCategories() async {
    final snapshot = await _dataSource.load();
    return snapshot.categories;
  }

  @override
  Future<List<Brand>> getBrands() async {
    final snapshot = await _dataSource.load();
    return snapshot.brands;
  }
}
