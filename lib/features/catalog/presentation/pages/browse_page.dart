import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/di/injector.dart';
import '../../../../app/router/app_routes.dart';
import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text.dart';
import '../../../../core/widgets/icon_square_button.dart';
import '../../../../core/widgets/prime_button.dart';
import '../../../../core/widgets/prime_chip.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../cart/presentation/cubit/cart_cubit.dart';
import '../../domain/entities/product_category.dart';
import '../cubit/browse_cubit.dart';
import '../cubit/browse_state.dart';
import '../widgets/brand_tile.dart';

class BrowsePage extends StatelessWidget {
  const BrowsePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => BrowseCubit(Injector.catalogRepository)..load(),
      child: const _BrowseView(),
    );
  }
}

class _BrowseView extends StatelessWidget {
  const _BrowseView();

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: BlocBuilder<BrowseCubit, BrowseState>(
          builder: (context, state) {
            if (state.status == BrowseStatus.loading ||
                state.status == BrowseStatus.initial) {
              return const Center(child: CircularProgressIndicator());
            }
            final selected = state.selectedCategory;
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(Insets.page, 12, Insets.page, 8),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Browse',
                          style: AppText.displayLg.copyWith(color: p.textPrimary),
                        ),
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
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _CategoryRail(
                        categories: state.rootCategories,
                        selectedId: state.selectedCategoryId,
                        onSelect: (id) =>
                            context.read<BrowseCubit>().selectCategory(id),
                      ),
                      Expanded(
                        child: ListView(
                          padding: const EdgeInsets.only(bottom: Insets.section),
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: Insets.page),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    selected?.name ?? 'Everything',
                                    style: AppText.displayMd
                                        .copyWith(color: p.textPrimary),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    '${selected?.count ?? 0} items',
                                    style: AppText.monoSm
                                        .copyWith(color: p.textMuted),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: Insets.md),
                            if (state.subCategories.isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: Insets.page),
                                child: Wrap(
                                  spacing: 8,
                                  runSpacing: 8,
                                  children: [
                                    for (final sub in state.subCategories)
                                      PrimeChip(
                                        label: sub.name,
                                        count: sub.count,
                                        onTap: () =>
                                            Navigator.of(context).pushNamed(
                                          AppRoutes.products,
                                          arguments: {
                                            'categoryId': sub.id,
                                            'title': sub.name,
                                          },
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            const SizedBox(height: Insets.lg),
                            if (state.subCategories.isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: Insets.page),
                                child: GridView.builder(
                                padding: EdgeInsets.zero,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: state.subCategories.length,
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  mainAxisSpacing: 10,
                                  crossAxisSpacing: 10,
                                  childAspectRatio: 1.45,
                                ),
                                  itemBuilder: (context, index) => _CategoryTile(
                                    category: state.subCategories[index],
                                    onTap: () =>
                                        Navigator.of(context).pushNamed(
                                      AppRoutes.products,
                                      arguments: {
                                        'categoryId':
                                            state.subCategories[index].id,
                                        'title': state.subCategories[index].name,
                                      },
                                    ),
                                  ),
                                ),
                              ),
                            const SizedBox(height: Insets.section),
                            SectionHeader(
                              title: 'Featured Brands',
                              padding: const EdgeInsets.symmetric(
                                  horizontal: Insets.page),
                            ),
                            const SizedBox(height: Insets.md),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: Insets.page),
                              child: GridView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: state.brands.length,
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  mainAxisSpacing: 10,
                                  crossAxisSpacing: 10,
                                  mainAxisExtent: 54,
                                ),
                                itemBuilder: (context, index) => BrandTile(
                                  brand: state.brands[index],
                                  onTap: () => Navigator.of(context).pushNamed(
                                    AppRoutes.products,
                                    arguments: {
                                      'title': state.brands[index].name,
                                    },
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: Insets.section),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: Insets.page),
                              child: PrimeButton(
                                label: 'Shop ${selected?.name ?? 'all'}',
                                arrow: true,
                                onPressed: () =>
                                    Navigator.of(context).pushNamed(
                                  AppRoutes.products,
                                  arguments: {
                                    'categoryId': selected?.id,
                                    'title': selected?.name ?? 'All Products',
                                  },
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _CategoryRail extends StatelessWidget {
  const _CategoryRail({
    required this.categories,
    required this.selectedId,
    required this.onSelect,
  });

  final List<ProductCategory> categories;
  final String? selectedId;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Container(
      width: 84,
      color: p.surface,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: Insets.sm),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          final selected = category.id == selectedId;
          return InkWell(
            onTap: () => onSelect(category.id),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Column(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: p.surfaceContainer,
                      shape: BoxShape.circle,
                      border: selected
                          ? Border.all(color: p.primary, width: 2)
                          : null,
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Image.asset(category.imagePath, fit: BoxFit.cover),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    category.name,
                    textAlign: TextAlign.center,
                    style: AppText.bodySm.copyWith(
                      fontSize: 10.5,
                      fontWeight:
                          selected ? FontWeight.w700 : FontWeight.w500,
                      color: selected ? p.primary : p.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({required this.category, this.onTap});

  final ProductCategory category;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Material(
      color: p.surface,
      borderRadius: BorderRadius.circular(Radii.lg),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(category.imagePath, fit: BoxFit.cover),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.05),
                    Colors.black.withValues(alpha: 0.55),
                  ],
                ),
              ),
            ),
            Positioned(
              left: 10,
              right: 10,
              bottom: 9,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    category.name,
                    style: AppText.titleSm.copyWith(color: Colors.white),
                  ),
                  Text(
                    '${category.count} items',
                    style: AppText.monoSm.copyWith(
                      color: Colors.white.withValues(alpha: 0.85),
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
