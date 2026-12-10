import 'package:equatable/equatable.dart';

import 'cart_item.dart';

/// Totals shown on the Shopping Bag screen. VAT is included in the listed
/// prices, which is how the design presents it.
class CartSummary extends Equatable {
  const CartSummary({
    required this.items,
    required this.subtotal,
    required this.discount,
    required this.delivery,
    required this.total,
  });

  static const double freeDeliveryFrom = 1500;
  static const double deliveryFee = 60;

  final List<CartItem> items;
  final double subtotal;
  final double discount;
  final double delivery;
  final double total;

  int get itemCount => items.fold(0, (sum, item) => sum + item.quantity);

  bool get isEmpty => items.isEmpty;

  static const CartSummary empty = CartSummary(
    items: [],
    subtotal: 0,
    discount: 0,
    delivery: 0,
    total: 0,
  );

  factory CartSummary.fromItems(List<CartItem> items, {double discount = 0}) {
    final subtotal = items.fold<double>(0, (sum, item) => sum + item.lineTotal);
    final delivery =
        subtotal == 0 || subtotal >= freeDeliveryFrom ? 0.0 : deliveryFee;
    return CartSummary(
      items: items,
      subtotal: subtotal,
      discount: discount,
      delivery: delivery,
      total: (subtotal - discount + delivery).clamp(0, double.infinity),
    );
  }

  @override
  List<Object?> get props => [items, subtotal, discount, delivery, total];
}
