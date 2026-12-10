import 'package:equatable/equatable.dart';

import '../../../catalog/domain/entities/product.dart';

enum ProductDetailsStatus { initial, loading, success, failure }

class ProductDetailsState extends Equatable {
  const ProductDetailsState({
    this.status = ProductDetailsStatus.initial,
    this.product,
    this.related = const [],
    this.selectedSize,
    this.quantity = 1,
    this.imageIndex = 0,
    this.error,
  });

  final ProductDetailsStatus status;
  final Product? product;
  final List<Product> related;
  final String? selectedSize;
  final int quantity;
  final int imageIndex;
  final String? error;

  double get total => (product?.price ?? 0) * quantity;

  ProductDetailsState copyWith({
    ProductDetailsStatus? status,
    Product? product,
    List<Product>? related,
    String? selectedSize,
    int? quantity,
    int? imageIndex,
    String? error,
  }) {
    return ProductDetailsState(
      status: status ?? this.status,
      product: product ?? this.product,
      related: related ?? this.related,
      selectedSize: selectedSize ?? this.selectedSize,
      quantity: quantity ?? this.quantity,
      imageIndex: imageIndex ?? this.imageIndex,
      error: error,
    );
  }

  @override
  List<Object?> get props =>
      [status, product, related, selectedSize, quantity, imageIndex, error];
}
