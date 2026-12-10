import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repositories/catalog_repository.dart';
import 'browse_state.dart';

class BrowseCubit extends Cubit<BrowseState> {
  BrowseCubit(this._repository) : super(const BrowseState());

  final CatalogRepository _repository;

  Future<void> load() async {
    emit(state.copyWith(status: BrowseStatus.loading));
    try {
      final categories = await _repository.getCategories();
      final brands = await _repository.getBrands();
      emit(state.copyWith(
        status: BrowseStatus.success,
        categories: categories,
        brands: brands,
        selectedCategoryId: categories.firstWhere((c) => c.isRoot).id,
      ));
    } catch (error) {
      emit(state.copyWith(status: BrowseStatus.failure, error: '$error'));
    }
  }

  void selectCategory(String id) =>
      emit(state.copyWith(selectedCategoryId: id));
}
