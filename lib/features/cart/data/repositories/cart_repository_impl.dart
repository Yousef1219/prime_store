import '../../../catalog/domain/entities/product.dart';
import '../../domain/entities/cart_item.dart';
import '../../domain/repositories/cart_repository.dart';

/// In-memory cart. A persistent store can replace this class without the
/// domain or presentation layers changing.
class CartRepositoryImpl implements CartRepository {
  final List<CartItem> _items = [];

  @override
  Future<List<CartItem>> getItems() async => List.unmodifiable(_items);

  @override
  Future<List<CartItem>> add(Product product, {int quantity = 1}) async {
    final index = _items.indexWhere((item) => item.product.id == product.id);
    if (index == -1) {
      _items.add(CartItem(product: product, quantity: quantity));
    } else {
      _items[index] =
          _items[index].copyWith(quantity: _items[index].quantity + quantity);
    }
    return getItems();
  }

  @override
  Future<List<CartItem>> remove(String productId) async {
    _items.removeWhere((item) => item.product.id == productId);
    return getItems();
  }

  @override
  Future<List<CartItem>> updateQuantity(String productId, int quantity) async {
    final index = _items.indexWhere((item) => item.product.id == productId);
    if (index == -1) return getItems();
    if (quantity <= 0) {
      _items.removeAt(index);
    } else {
      _items[index] = _items[index].copyWith(quantity: quantity);
    }
    return getItems();
  }

  @override
  Future<List<CartItem>> clear() async {
    _items.clear();
    return getItems();
  }
}
