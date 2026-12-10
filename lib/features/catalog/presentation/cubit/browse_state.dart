import 'package:equatable/equatable.dart';

import '../../domain/entities/brand.dart';
import '../../domain/entities/product_category.dart';

enum BrowseStatus { initial, loading, success, failure }

class BrowseState extends Equatable {
  const BrowseState({
    this.status = BrowseStatus.initial,
    this.categories = const [],
    this.brands = const [],
    this.selectedCategoryId,
    this.error,
  });

  final BrowseStatus status;
  final List<ProductCategory> categories;
  final List<Brand> brands;
  final String? selectedCategoryId;
  final String? error;

  List<ProductCategory> get rootCategories =>
      categories.where((category) => category.isRoot).toList();

  ProductCategory? get selectedCategory {
    if (selectedCategoryId == null) return null;
    for (final category in categories) {
      if (category.id == selectedCategoryId) return category;
    }
    return null;
  }

  List<ProductCategory> get subCategories => selectedCategoryId == null
      ? const []
      : categories
          .where((category) => category.parentId == selectedCategoryId)
          .toList();

  BrowseState copyWith({
    BrowseStatus? status,
    List<ProductCategory>? categories,
    List<Brand>? brands,
    String? selectedCategoryId,
    String? error,
  }) {
    return BrowseState(
      status: status ?? this.status,
      categories: categories ?? this.categories,
      brands: brands ?? this.brands,
      selectedCategoryId: selectedCategoryId ?? this.selectedCategoryId,
      error: error,
    );
  }

  @override
  List<Object?> get props =>
      [status, categories, brands, selectedCategoryId, error];
}
