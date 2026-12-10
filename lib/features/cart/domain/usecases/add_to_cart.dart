import '../../../catalog/domain/entities/product.dart';
import '../entities/cart_item.dart';
import '../repositories/cart_repository.dart';

class AddToCart {
  const AddToCart(this._repository);

  final CartRepository _repository;

  Future<List<CartItem>> call(Product product, {int quantity = 1}) =>
      _repository.add(product, quantity: quantity);
}
