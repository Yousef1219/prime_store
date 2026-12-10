import 'package:equatable/equatable.dart';

/// Pure domain object. No JSON, no Flutter imports.
class Product extends Equatable {
  const Product({
    required this.id,
    required this.name,
    required this.brand,
    required this.categoryId,
    required this.subCategoryId,
    required this.price,
    required this.rating,
    required this.reviews,
    required this.colour,
    required this.sizes,
    required this.images,
    required this.description,
    required this.tags,
    this.oldPrice,
  });

  final String id;
  final String name;
  final String brand;
  final String categoryId;
  final String subCategoryId;
  final double price;
  final double? oldPrice;
  final double rating;
  final int reviews;
  final String colour;
  final List<String> sizes;
  final List<String> images;
  final String description;
  final List<String> tags;

  String get imagePath => 'assets/images/${images.first}';

  List<String> get gallery =>
      images.map((image) => 'assets/images/$image').toList();

  bool get isOnOffer => oldPrice != null && oldPrice! > price;

  int? get discountPercent =>
      isOnOffer ? (((oldPrice! - price) / oldPrice!) * 100).round() : null;

  bool get isFeatured => tags.contains('featured');
  bool get isBestSeller => tags.contains('bestSeller');
  bool get isTopRated => tags.contains('topRated');
  bool get isOffer => tags.contains('offer');

  @override
  List<Object?> get props => [id, name, brand, price, oldPrice, rating, images];
}
