import '../entities/product.dart';
import '../repositories/catalog_repository.dart';

class GetProducts {
  const GetProducts(this._repository);

  final CatalogRepository _repository;

  Future<List<Product>> call({
    String? categoryId,
    String? query,
    ProductSort sort = ProductSort.featured,
  }) =>
      _repository.getProducts(categoryId: categoryId, query: query, sort: sort);
}
