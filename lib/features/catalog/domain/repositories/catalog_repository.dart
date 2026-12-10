import '../entities/brand.dart';
import '../entities/home_feed.dart';
import '../entities/product.dart';
import '../entities/product_category.dart';

enum ProductSort { featured, priceLowHigh, priceHighLow, rating }

abstract class CatalogRepository {
  Future<HomeFeed> getHomeFeed();

  Future<List<Product>> getProducts({
    String? categoryId,
    String? query,
    ProductSort sort = ProductSort.featured,
  });

  Future<Product> getProductById(String id);

  Future<List<Product>> getRelatedProducts(Product product);

  Future<List<ProductCategory>> getCategories();

  Future<List<Brand>> getBrands();
}
