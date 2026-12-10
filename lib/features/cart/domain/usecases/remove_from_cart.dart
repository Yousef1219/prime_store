import '../entities/cart_item.dart';
import '../repositories/cart_repository.dart';

class RemoveFromCart {
  const RemoveFromCart(this._repository);

  final CartRepository _repository;

  Future<List<CartItem>> call(String productId) =>
      _repository.remove(productId);
}
