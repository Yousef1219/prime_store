import 'package:equatable/equatable.dart';

import '../../domain/entities/cart_item.dart';
import '../../domain/entities/cart_summary.dart';

class CartState extends Equatable {
  const CartState({this.items = const [], this.promoCode});

  final List<CartItem> items;
  final String? promoCode;

  double get discount =>
      promoCode == null ? 0 : CartSummary.fromItems(items).subtotal * 0.10;

  CartSummary get summary => CartSummary.fromItems(items, discount: discount);

  bool contains(String productId) =>
      items.any((item) => item.product.id == productId);

  CartState copyWith({
    List<CartItem>? items,
    String? promoCode,
    bool clearPromo = false,
  }) {
    return CartState(
      items: items ?? this.items,
      promoCode: clearPromo ? null : (promoCode ?? this.promoCode),
    );
  }

  @override
  List<Object?> get props => [items, promoCode];
}
