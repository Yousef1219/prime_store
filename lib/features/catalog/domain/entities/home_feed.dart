import 'package:equatable/equatable.dart';

import 'brand.dart';
import 'product.dart';
import 'product_category.dart';

class HomeFeed extends Equatable {
  const HomeFeed({
    required this.categories,
    required this.brands,
    required this.offers,
    required this.featured,
    required this.bestSellers,
    required this.topRated,
  });

  final List<ProductCategory> categories;
  final List<Brand> brands;
  final List<Product> offers;
  final List<Product> featured;
  final List<Product> bestSellers;
  final List<Product> topRated;

  @override
  List<Object?> get props =>
      [categories, brands, offers, featured, bestSellers, topRated];
}
