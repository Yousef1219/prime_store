import 'package:equatable/equatable.dart';

class ProductCategory extends Equatable {
  const ProductCategory({
    required this.id,
    required this.name,
    required this.count,
    required this.image,
    this.parentId,
  });

  final String id;
  final String name;
  final int count;
  final String image;
  final String? parentId;

  String get imagePath => 'assets/images/$image';
  bool get isRoot => parentId == null;

  @override
  List<Object?> get props => [id, name, count, image, parentId];
}
