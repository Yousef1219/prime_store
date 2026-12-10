import '../../domain/entities/product.dart';

class ProductModel extends Product {
  const ProductModel({
    required super.id,
    required super.name,
    required super.brand,
    required super.categoryId,
    required super.subCategoryId,
    required super.price,
    required super.rating,
    required super.reviews,
    required super.colour,
    required super.sizes,
    required super.images,
    required super.description,
    required super.tags,
    super.oldPrice,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as String,
      name: json['name'] as String,
      brand: json['brand'] as String,
      categoryId: json['categoryId'] as String,
      subCategoryId: json['subCategoryId'] as String,
      price: (json['price'] as num).toDouble(),
      oldPrice: (json['oldPrice'] as num?)?.toDouble(),
      rating: (json['rating'] as num).toDouble(),
      reviews: json['reviews'] as int,
      colour: json['colour'] as String,
      sizes: (json['sizes'] as List).cast<String>(),
      images: (json['images'] as List).cast<String>(),
      description: json['description'] as String,
      tags: (json['tags'] as List).cast<String>(),
    );
  }
}
