import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repositories/catalog_repository.dart';
import '../../domain/usecases/get_products.dart';
import 'products_state.dart';

class ProductsCubit extends Cubit<ProductsState> {
  ProductsCubit(this._getProducts, {String? categoryId})
      : super(ProductsState(categoryId: categoryId));

  final GetProducts _getProducts;

  Future<void> load() async {
    emit(state.copyWith(status: ProductsStatus.loading));
    try {
      final products = await _getProducts(
        categoryId: state.categoryId,
        query: state.query,
        sort: state.sort,
      );
      emit(state.copyWith(status: ProductsStatus.success, products: products));
    } catch (error) {
      emit(state.copyWith(status: ProductsStatus.failure, error: '$error'));
    }
  }

  void selectCategory(String? id) {
    emit(state.copyWith(categoryId: id, clearCategory: id == null));
    load();
  }

  void search(String query) {
    emit(state.copyWith(query: query));
    load();
  }

  void sortBy(ProductSort sort) {
    emit(state.copyWith(sort: sort));
    load();
  }
}
