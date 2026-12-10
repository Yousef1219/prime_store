import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/feedback.dart';
import '../../../cart/presentation/cubit/cart_cubit.dart';
import '../../../favorites/presentation/cubit/favorites_cubit.dart';
import '../../domain/entities/product.dart';
import 'product_card.dart';

/// Grid of [ProductCard]s wired to the cart and favorites cubits so every
/// screen behaves the same way.
class ProductGrid extends StatelessWidget {
  const ProductGrid({
    super.key,
    required this.products,
    this.shrinkWrap = false,
    this.physics,
    this.padding = const EdgeInsets.symmetric(horizontal: Insets.page),
    this.crossAxisCount = 2,
    this.childAspectRatio = 0.62,
    this.header,
  });

  final List<Product> products;
  final bool shrinkWrap;
  final ScrollPhysics? physics;
  final EdgeInsets padding;
  final int crossAxisCount;
  final double childAspectRatio;
  final Widget? header;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoritesCubit, Set<String>>(
      builder: (context, savedIds) {
        return BlocBuilder<CartCubit, CartState>(
          builder: (context, cart) {
            return GridView.builder(
              padding: padding,
              shrinkWrap: shrinkWrap,
              physics: physics,
              itemCount: products.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                mainAxisSpacing: Insets.gutter,
                crossAxisSpacing: Insets.gutter,
                childAspectRatio: childAspectRatio,
              ),
              itemBuilder: (context, index) {
                final product = products[index];
                return ProductCard(
                  product: product,
                  saved: savedIds.contains(product.id),
                  inBag: cart.contains(product.id),
                  onTap: () => Navigator.of(context).pushNamed(
                    AppRoutes.product,
                    arguments: product.id,
                  ),
                  onSave: () =>
                      context.read<FavoritesCubit>().toggle(product.id),
                  onAdd: () async {
                    await context.read<CartCubit>().add(product);
                    if (context.mounted) {
                      showPrimeSnack(context, '${product.name} added to bag');
                    }
                  },
                );
              },
            );
          },
        );
      },
    );
  }
}
