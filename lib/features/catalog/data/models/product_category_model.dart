import '../../domain/entities/product_category.dart';

class ProductCategoryModel extends ProductCategory {
  const ProductCategoryModel({
    required super.id,
    required super.name,
    required super.count,
    required super.image,
    super.parentId,
  });

  factory ProductCategoryModel.fromJson(Map<String, dynamic> json) {
    return ProductCategoryModel(
      id: json['id'] as String,
      name: json['name'] as String,
      count: json['count'] as int,
      image: json['image'] as String,
      parentId: json['parentId'] as String?,
    );
  }
}
