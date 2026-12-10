import '../entities/product.dart';
import '../repositories/catalog_repository.dart';

class GetProductDetails {
  const GetProductDetails(this._repository);

  final CatalogRepository _repository;

  Future<Product> call(String id) => _repository.getProductById(id);

  Future<List<Product>> related(Product product) =>
      _repository.getRelatedProducts(product);
}
