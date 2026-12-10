import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/di/injector.dart';
import '../../../../app/router/app_routes.dart';
import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text.dart';
import '../../../../core/widgets/icon_square_button.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../cart/presentation/cubit/cart_cubit.dart';
import '../cubit/home_cubit.dart';
import '../cubit/home_state.dart';
import '../widgets/brand_tile.dart';
import '../widgets/category_strip.dart';
import '../widgets/offer_panel.dart';
import '../widgets/product_grid.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeCubit(Injector.getHomeFeed)..load(),
      child: const _HomeView(),
    );
  }
}

class _HomeView extends StatelessWidget {
  const _HomeView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            if (state.status == HomeStatus.loading ||
                state.status == HomeStatus.initial) {
              return const Center(child: CircularProgressIndicator());
            }
            final feed = state.feed;
            if (feed == null) {
              return Center(
                child: Text(
                  'Could not load the store',
                  style: AppText.body,
                ),
              );
            }
            return ListView(
              padding: const EdgeInsets.only(bottom: Insets.section),
              children: [
                const _HomeHeader(),
                const SizedBox(height: Insets.lg),
                SectionHeader(
                  title: 'Shop by Category',
                  actionLabel: 'View All',
                  padding: const EdgeInsets.symmetric(horizontal: Insets.page),
                  onAction: () => Navigator.of(context).pushNamed(
                    AppRoutes.products,
                    arguments: const {'title': 'All Products'},
                  ),
                ),
                const SizedBox(height: Insets.md),
                CategoryStrip(
                  categories: feed.categories,
                  onTap: (category) => Navigator.of(context).pushNamed(
                    AppRoutes.products,
                    arguments: {
                      'categoryId': category.id,
                      'title': category.name,
                    },
                  ),
                ),
                const SizedBox(height: Insets.section),
                OfferPanel(
                  products: feed.offers,
                  onViewAll: () => Navigator.of(context).pushNamed(
                    AppRoutes.products,
                    arguments: const {'title': 'Special Offers'},
                  ),
                  onTapProduct: (product) => Navigator.of(context).pushNamed(
                    AppRoutes.product,
                    arguments: product.id,
                  ),
                ),
                const SizedBox(height: Insets.section),
                SectionHeader(
                  title: 'Featured Products',
                  actionLabel: 'View All',
                  padding: const EdgeInsets.symmetric(horizontal: Insets.page),
                  onAction: () => Navigator.of(context).pushNamed(
                    AppRoutes.products,
                    arguments: const {'title': 'Featured Products'},
                  ),
                ),
                const SizedBox(height: Insets.md),
                ProductGrid(
                  products: feed.featured.take(4).toList(),
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                ),
                const SizedBox(height: Insets.section),
                SectionHeader(
                  title: 'Featured Brands',
                  actionLabel: 'View All',
                  padding: const EdgeInsets.symmetric(horizontal: Insets.page),
                ),
                const SizedBox(height: Insets.md),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: Insets.page),
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: feed.brands.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      mainAxisExtent: 54,
                    ),
                    itemBuilder: (context, index) {
                      final brand = feed.brands[index];
                      return BrandTile(
                        brand: brand,
                        onTap: () => Navigator.of(context).pushNamed(
                          AppRoutes.products,
                          arguments: {'title': brand.name},
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: Insets.section),
                SectionHeader(
                  title: 'Best Sellers',
                  actionLabel: 'View All',
                  padding: const EdgeInsets.symmetric(horizontal: Insets.page),
                  onAction: () => Navigator.of(context).pushNamed(
                    AppRoutes.products,
                    arguments: const {'title': 'Best Sellers'},
                  ),
                ),
                const SizedBox(height: Insets.md),
                ProductGrid(
                  products: feed.bestSellers.take(4).toList(),
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                ),
                const SizedBox(height: Insets.section),
                SectionHeader(
                  title: 'Top Rated',
                  actionLabel: 'View All',
                  padding: const EdgeInsets.symmetric(horizontal: Insets.page),
                  onAction: () => Navigator.of(context).pushNamed(
                    AppRoutes.products,
                    arguments: const {'title': 'Top Rated'},
                  ),
                ),
                const SizedBox(height: Insets.md),
                ProductGrid(
                  products: feed.topRated.take(4).toList(),
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _HomeHeader extends StatelessWidget {
  const _HomeHeader();

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Padding(
      padding: const EdgeInsets.fromLTRB(Insets.page, 12, Insets.page, 0),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: p.primary,
                  borderRadius: BorderRadius.circular(9),
                ),
                alignment: Alignment.center,
                child: Text(
                  'P',
                  style: AppText.displayMd.copyWith(
                    color: p.onPrimary,
                    fontSize: 17,
                  ),
                ),
              ),
              const SizedBox(width: 9),
              Expanded(
                child: Text(
                  'PRIME',
                  style: AppText.displayMd.copyWith(
                    color: p.textPrimary,
                    letterSpacing: 4,
                  ),
                ),
              ),
              IconSquareButton(
                icon: Icons.menu_rounded,
                onTap: () => Navigator.of(context).pushNamed(AppRoutes.menu),
              ),
              const SizedBox(width: 8),
              BlocBuilder<CartCubit, CartState>(
                builder: (context, cart) => IconSquareButton(
                  icon: Icons.shopping_bag_outlined,
                  badgeCount: cart.summary.itemCount,
                  onTap: () => Navigator.of(context).pushNamed(AppRoutes.cart),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          GestureDetector(
            onTap: () => Navigator.of(context).pushNamed(
              AppRoutes.products,
              arguments: const {'title': 'All Products'},
            ),
            child: Container(
              height: 46,
              padding: const EdgeInsets.symmetric(horizontal: Insets.md),
              decoration: BoxDecoration(
                color: p.surface,
                borderRadius: BorderRadius.circular(Radii.md),
                border: Border.all(color: p.outline),
              ),
              child: Row(
                children: [
                  Icon(Icons.search_rounded, size: 18, color: p.textMuted),
                  const SizedBox(width: 8),
                  Text(
                    'Search products, brands and more',
                    style: AppText.body.copyWith(color: p.textMuted),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
