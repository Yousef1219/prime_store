import 'package:flutter_test/flutter_test.dart';
import 'package:prime_store/features/cart/domain/entities/cart_item.dart';
import 'package:prime_store/features/cart/domain/entities/cart_summary.dart';
import 'package:prime_store/features/catalog/domain/entities/product.dart';

Product product(double price) => Product(
      id: 'p',
      name: 'Court Low 01',
      brand: 'Nike',
      categoryId: 'shoes',
      subCategoryId: 'sneakers',
      price: price,
      rating: 4.8,
      reviews: 124,
      colour: 'Terracotta/White',
      sizes: const ['42'],
      images: const ['court-low-01.jpg'],
      description: '',
      tags: const [],
    );

void main() {
  group('CartSummary', () {
    test('charges delivery below the free threshold', () {
      final summary = CartSummary.fromItems([
        CartItem(product: product(400), quantity: 1),
      ]);
      expect(summary.subtotal, 400);
      expect(summary.delivery, CartSummary.deliveryFee);
      expect(summary.total, 460);
    });

    test('free delivery from EGP 1,500 and promo discount applied', () {
      final summary = CartSummary.fromItems(
        [CartItem(product: product(2800), quantity: 2)],
        discount: 560,
      );
      expect(summary.subtotal, 5600);
      expect(summary.delivery, 0);
      expect(summary.discount, 560);
      expect(summary.total, 5040);
      expect(summary.itemCount, 2);
    });

    test('empty cart is empty and free', () {
      const summary = CartSummary.empty;
      expect(summary.isEmpty, isTrue);
      expect(summary.total, 0);
      expect(summary.delivery, 0);
    });
  });
}
