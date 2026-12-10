import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/di/injector.dart';
import '../../../../app/router/app_routes.dart';
import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/icon_square_button.dart';
import '../../../../core/widgets/prime_button.dart';
import '../../../../core/widgets/prime_chip.dart';
import '../../../cart/presentation/cubit/cart_cubit.dart';
import '../../../catalog/domain/entities/product.dart';
import '../../../catalog/presentation/widgets/product_grid.dart';
import '../cubit/favorites_cubit.dart';

class SavedPage extends StatefulWidget {
  const SavedPage({super.key});

  @override
  State<SavedPage> createState() => _SavedPageState();
}

class _SavedPageState extends State<SavedPage> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(Insets.page, 12, Insets.page, 8),
              child: Row(
                children: [
                  Expanded(
                    child: Text('Saved',
                        style:
                            AppText.displayLg.copyWith(color: p.textPrimary)),
                  ),
                  BlocBuilder<CartCubit, CartState>(
                    builder: (context, cart) => IconSquareButton(
                      icon: Icons.shopping_bag_outlined,
                      badgeCount: cart.summary.itemCount,
                      onTap: () =>
                          Navigator.of(context).pushNamed(AppRoutes.cart),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: BlocBuilder<FavoritesCubit, Set<String>>(
                builder: (context, savedIds) {
                  if (savedIds.isEmpty) {
                    return EmptyState(
                      icon: Icons.favorite_border_rounded,
                      title: 'Nothing saved yet',
                      message:
                          'Tap the heart on any product to keep it here for later.',
                      action: PrimeButton(
                        label: 'Browse products',
                        expand: false,
                        onPressed: () => Navigator.of(context).pushNamed(
                          AppRoutes.products,
                          arguments: const {'title': 'All Products'},
                        ),
                      ),
                    );
                  }
                  return FutureBuilder<List<Product>>(
                    future: Injector.catalogRepository.getProducts(),
                    builder: (context, snapshot) {
                      final products = (snapshot.data ?? const <Product>[])
                          .where((product) => savedIds.contains(product.id))
                          .toList();
                      return BlocBuilder<CartCubit, CartState>(
                        builder: (context, cart) {
                          final inBag = products
                              .where((product) => cart.contains(product.id))
                              .toList();
                          final notInBag = products
                              .where((product) => !cart.contains(product.id))
                              .toList();
                          final visible = switch (_tab) {
                            1 => inBag,
                            2 => notInBag,
                            _ => products,
                          };
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: Insets.page),
                                child: Row(
                                  children: [
                                    PrimeChip(
                                      label: 'All',
                                      count: products.length,
                                      selected: _tab == 0,
                                      onTap: () => setState(() => _tab = 0),
                                    ),
                                    const SizedBox(width: 8),
                                    PrimeChip(
                                      label: 'In Bag',
                                      count: inBag.length,
                                      selected: _tab == 1,
                                      onTap: () => setState(() => _tab = 1),
                                    ),
                                    const SizedBox(width: 8),
                                    PrimeChip(
                                      label: 'Not In Bag',
                                      count: notInBag.length,
                                      selected: _tab == 2,
                                      onTap: () => setState(() => _tab = 2),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: Insets.md),
                              Expanded(
                                child: visible.isEmpty
                                    ? Center(
                                        child: Text(
                                          'Nothing in this tab yet',
                                          style: AppText.body.copyWith(
                                              color: p.textSecondary),
                                        ),
                                      )
                                    : ProductGrid(
                                        products: visible,
                                        padding: const EdgeInsets.fromLTRB(
                                            Insets.page,
                                            0,
                                            Insets.page,
                                            Insets.section),
                                      ),
                              ),
                            ],
                          );
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
