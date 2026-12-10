import '../../../catalog/domain/entities/product.dart';
import '../entities/cart_item.dart';

abstract class CartRepository {
  Future<List<CartItem>> getItems();

  Future<List<CartItem>> add(Product product, {int quantity = 1});

  Future<List<CartItem>> remove(String productId);

  Future<List<CartItem>> updateQuantity(String productId, int quantity);

  Future<List<CartItem>> clear();
}
