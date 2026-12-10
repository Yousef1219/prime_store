import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/di/injector.dart';
import '../../../../app/router/app_routes.dart';
import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text.dart';
import '../../../../core/utils/feedback.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/icon_square_button.dart';
import '../../../../core/widgets/prime_app_bar.dart';
import '../../../../core/widgets/prime_button.dart';
import '../../../../core/widgets/prime_chip.dart';
import '../../../../core/widgets/quantity_stepper.dart';
import '../../../../core/widgets/rating_badge.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../cart/presentation/cubit/cart_cubit.dart';
import '../../../catalog/presentation/widgets/product_grid.dart';
import '../../../favorites/presentation/cubit/favorites_cubit.dart';
import '../cubit/product_details_cubit.dart';
import '../cubit/product_details_state.dart';

class ProductDetailsPage extends StatelessWidget {
  const ProductDetailsPage({super.key, required this.productId});

  final String productId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          ProductDetailsCubit(Injector.getProductDetails)..load(productId),
      child: const _ProductDetailsView(),
    );
  }
}

class _ProductDetailsView extends StatelessWidget {
  const _ProductDetailsView();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductDetailsCubit, ProductDetailsState>(
      builder: (context, state) {
        if (state.status == ProductDetailsStatus.loading ||
            state.status == ProductDetailsStatus.initial) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        final product = state.product;
        if (product == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('Product')),
            body: const Center(child: Text('Product not found')),
          );
        }
        final p = context.palette;
        return Scaffold(
          body: SafeArea(
            bottom: false,
            child: Column(
              children: [
                PrimeAppBar(
                  title: 'Product Details',
                  actions: [
                    BlocBuilder<FavoritesCubit, Set<String>>(
                      builder: (context, saved) {
                        final isSaved = saved.contains(product.id);
                        return IconSquareButton(
                          icon: isSaved
                              ? Icons.favorite_rounded
                              : Icons.favorite_border_rounded,
                          onTap: () =>
                              context.read<FavoritesCubit>().toggle(product.id),
                        );
                      },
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
                Expanded(
                  child: ListView(
                    padding: EdgeInsets.zero,
                    children: [
                      AspectRatio(
                        aspectRatio: 1.05,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: Insets.page),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(Radii.lg),
                            child: Image.asset(
                              product.gallery[state.imageIndex],
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: Insets.md),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: Insets.page),
                        child: Row(
                          children: [
                            for (var i = 0; i < product.gallery.length; i++)
                              GestureDetector(
                                onTap: () => context
                                    .read<ProductDetailsCubit>()
                                    .selectImage(i),
                                child: Container(
                                  margin: const EdgeInsets.only(right: 8),
                                  width: 54,
                                  height: 54,
                                  decoration: BoxDecoration(
                                    borderRadius:
                                        BorderRadius.circular(Radii.sm),
                                    border: Border.all(
                                      color: state.imageIndex == i
                                          ? p.primary
                                          : p.outline,
                                      width: state.imageIndex == i ? 1.6 : 1,
                                    ),
                                  ),
                                  clipBehavior: Clip.antiAlias,
                                  child: Image.asset(
                                    product.gallery[i],
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(height: Insets.md),
                      Padding(
                        padding:
                            const EdgeInsets.symmetric(horizontal: Insets.page),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    product.brand.toUpperCase(),
                                    style: AppText.monoLabel.copyWith(
                                      color: p.textMuted,
                                    ),
                                  ),
                                ),
                                RatingBadge(
                                  rating: product.rating,
                                  reviews: product.reviews,
                                  size: 12,
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              product.name,
                              style:
                                  AppText.displayLg.copyWith(color: p.textPrimary),
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                Text(
                                  Money.egp(product.price),
                                  style: AppText.mono.copyWith(
                                    fontSize: 20,
                                    color: p.textPrimary,
                                  ),
                                ),
                                if (product.oldPrice != null) ...[
                                  const SizedBox(width: 10),
                                  Text(
                                    Money.egp(product.oldPrice!),
                                    style: AppText.monoSm.copyWith(
                                      color: p.textMuted,
                                      decoration: TextDecoration.lineThrough,
                                      decorationColor: p.textMuted,
                                    ),
                                  ),
                                ],
                                const Spacer(),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: p.primaryContainer,
                                    borderRadius:
                                        BorderRadius.circular(Radii.full),
                                  ),
                                  child: Text(
                                    'IN STOCK',
                                    style: AppText.monoLabel.copyWith(
                                      color: p.onPrimaryContainer,
                                      fontSize: 9,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: Insets.lg),
                            Divider(color: p.outline, height: 1),
                            const SizedBox(height: Insets.lg),
                            Row(
                              children: [
                                Text(
                                  'COLOUR',
                                  style: AppText.monoLabel
                                      .copyWith(color: p.textMuted),
                                ),
                                const Spacer(),
                                Text(
                                  product.colour,
                                  style: AppText.bodySm
                                      .copyWith(color: p.textSecondary),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                _Swatch(color: p.primary, selected: true),
                                const SizedBox(width: 8),
                                _Swatch(color: p.inverseSurface),
                                const SizedBox(width: 8),
                                _Swatch(color: p.surfaceContainer, outlined: true),
                              ],
                            ),
                            const SizedBox(height: Insets.lg),
                            Row(
                              children: [
                                Text(
                                  'SELECT SIZE',
                                  style: AppText.monoLabel
                                      .copyWith(color: p.textMuted),
                                ),
                                const Spacer(),
                                Text(
                                  'Size Guide',
                                  style: AppText.bodySm.copyWith(
                                    color: p.primary,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                for (final size in product.sizes)
                                  SizedBox(
                                    width: 46,
                                    child: PrimeChip(
                                      label: size,
                                      selected: state.selectedSize == size,
                                      onTap: () => context
                                          .read<ProductDetailsCubit>()
                                          .selectSize(size),
                                    ),
                                  ),
                              ],
                            ),
                            const SizedBox(height: Insets.lg),
                            _ExpandableSection(
                              title: 'Description & Craft',
                              child: Text(
                                product.description,
                                style: AppText.body
                                    .copyWith(color: p.textSecondary),
                              ),
                            ),
                            _ExpandableSection(
                              title: 'Shipping & Returns',
                              child: Text(
                                'Free delivery on orders over EGP 1,500, usually within 2 to 4 working days. '
                                'Returns accepted within 14 days in original condition.',
                                style: AppText.body
                                    .copyWith(color: p.textSecondary),
                              ),
                            ),
                            if (state.related.isNotEmpty) ...[
                              const SizedBox(height: Insets.section),
                              SectionHeader(title: 'You may also like'),
                              const SizedBox(height: Insets.md),
                              ProductGrid(
                                products: state.related,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                padding: EdgeInsets.zero,
                              ),
                            ],
                            const SizedBox(height: Insets.section),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.fromLTRB(
                      Insets.page, 12, Insets.page, 12),
                  decoration: BoxDecoration(
                    color: p.surface,
                    border: Border(top: BorderSide(color: p.outline)),
                  ),
                  child: SafeArea(
                    top: false,
                    child: Row(
                      children: [
                        QuantityStepper(
                          value: state.quantity,
                          onIncrement: () =>
                              context.read<ProductDetailsCubit>().increment(),
                          onDecrement: () =>
                              context.read<ProductDetailsCubit>().decrement(),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: PrimeButton(
                            label:
                                'Add to bag · ${Money.egp(state.total)}',
                            icon: Icons.shopping_bag_outlined,
                            onPressed: () async {
                              if (state.selectedSize == null &&
                                  product.sizes.length > 1) {
                                showPrimeSnack(
                                  context,
                                  'Select a size first',
                                  success: false,
                                );
                                return;
                              }
                              await context
                                  .read<CartCubit>()
                                  .add(product, quantity: state.quantity);
                              if (context.mounted) {
                                showPrimeSnack(
                                    context, '${product.name} added to bag');
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _Swatch extends StatelessWidget {
  const _Swatch({
    required this.color,
    this.selected = false,
    this.outlined = false,
  });

  final Color color;
  final bool selected;
  final bool outlined;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Container(
      width: 26,
      height: 26,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(
          color: selected
              ? p.textPrimary
              : (outlined ? p.outline : Colors.transparent),
          width: selected ? 1.6 : 1,
        ),
      ),
    );
  }
}

class _ExpandableSection extends StatefulWidget {
  const _ExpandableSection({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  State<_ExpandableSection> createState() => _ExpandableSectionState();
}

class _ExpandableSectionState extends State<_ExpandableSection> {
  bool _open = true;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Divider(color: p.outline, height: 1),
        InkWell(
          onTap: () => setState(() => _open = !_open),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 14),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    widget.title,
                    style: AppText.titleSm.copyWith(color: p.textPrimary),
                  ),
                ),
                Icon(
                  _open
                      ? Icons.keyboard_arrow_up_rounded
                      : Icons.keyboard_arrow_down_rounded,
                  size: 18,
                  color: p.textMuted,
                ),
              ],
            ),
          ),
        ),
        if (_open)
          Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: widget.child,
          ),
      ],
    );
  }
}
