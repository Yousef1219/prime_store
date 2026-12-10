import '../entities/cart_item.dart';
import '../repositories/cart_repository.dart';

class UpdateCartQuantity {
  const UpdateCartQuantity(this._repository);

  final CartRepository _repository;

  Future<List<CartItem>> call(String productId, int quantity) =>
      _repository.updateQuantity(productId, quantity);
}
