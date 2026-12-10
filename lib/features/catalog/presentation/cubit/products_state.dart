import 'package:equatable/equatable.dart';

import '../../domain/entities/product.dart';
import '../../domain/repositories/catalog_repository.dart';

enum ProductsStatus { initial, loading, success, failure }

class ProductsState extends Equatable {
  const ProductsState({
    this.status = ProductsStatus.initial,
    this.products = const [],
    this.categoryId,
    this.query = '',
    this.sort = ProductSort.featured,
    this.error,
  });

  final ProductsStatus status;
  final List<Product> products;
  final String? categoryId;
  final String query;
  final ProductSort sort;
  final String? error;

  bool get isLoading => status == ProductsStatus.loading;

  ProductsState copyWith({
    ProductsStatus? status,
    List<Product>? products,
    String? categoryId,
    bool clearCategory = false,
    String? query,
    ProductSort? sort,
    String? error,
  }) {
    return ProductsState(
      status: status ?? this.status,
      products: products ?? this.products,
      categoryId: clearCategory ? null : (categoryId ?? this.categoryId),
      query: query ?? this.query,
      sort: sort ?? this.sort,
      error: error,
    );
  }

  @override
  List<Object?> get props => [status, products, categoryId, query, sort, error];
}
