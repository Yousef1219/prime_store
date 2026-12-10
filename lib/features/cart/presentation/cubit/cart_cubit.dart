import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../catalog/domain/entities/product.dart';
import '../../domain/repositories/cart_repository.dart';
import '../../domain/usecases/add_to_cart.dart';
import '../../domain/usecases/remove_from_cart.dart';
import '../../domain/usecases/update_cart_quantity.dart';
import 'cart_state.dart';

export 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit(
    this._repository, {
    AddToCart? addToCart,
    UpdateCartQuantity? updateQuantity,
    RemoveFromCart? removeFromCart,
  })  : _addToCart = addToCart ?? AddToCart(_repository),
        _updateQuantity = updateQuantity ?? UpdateCartQuantity(_repository),
        _removeFromCart = removeFromCart ?? RemoveFromCart(_repository),
        super(const CartState());

  final CartRepository _repository;
  final AddToCart _addToCart;
  final UpdateCartQuantity _updateQuantity;
  final RemoveFromCart _removeFromCart;

  static const String validPromoCode = 'PRIME10';

  Future<void> load() async {
    emit(state.copyWith(items: await _repository.getItems()));
  }

  Future<void> add(Product product, {int quantity = 1}) async {
    emit(state.copyWith(items: await _addToCart(product, quantity: quantity)));
  }

  Future<void> updateQuantity(String productId, int quantity) async {
    emit(state.copyWith(
      items: await _updateQuantity(productId, quantity),
    ));
  }

  Future<void> remove(String productId) async {
    emit(state.copyWith(items: await _removeFromCart(productId)));
  }

  Future<bool> applyPromo(String code) async {
    if (code.trim().toUpperCase() != validPromoCode) return false;
    emit(state.copyWith(promoCode: validPromoCode));
    return true;
  }

  void clearPromo() => emit(state.copyWith(clearPromo: true));

  Future<void> clear() async {
    final items = await _repository.clear();
    emit(CartState(items: items));
  }
}
