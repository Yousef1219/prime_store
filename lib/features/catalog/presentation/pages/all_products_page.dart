import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text.dart';
import '../../../../core/widgets/prime_app_bar.dart';
import '../../../../core/widgets/prime_chip.dart';
import '../../domain/repositories/catalog_repository.dart';
import '../cubit/products_cubit.dart';
import '../cubit/products_state.dart';
import '../widgets/product_grid.dart';

class AllProductsPage extends StatefulWidget {
  const AllProductsPage({super.key, required this.title, this.categoryId});

  final String title;
  final String? categoryId;

  @override
  State<AllProductsPage> createState() => _AllProductsPageState();
}

class _AllProductsPageState extends State<AllProductsPage> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            PrimeAppBar(title: widget.title),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: Insets.page),
              child: TextField(
                controller: _searchController,
                onSubmitted: (value) =>
                    context.read<ProductsCubit>().search(value),
                style: AppText.body.copyWith(color: p.textPrimary),
                decoration: InputDecoration(
                  isDense: true,
                  filled: true,
                  fillColor: p.surfaceContainer,
                  hintText: 'Search ${widget.title.toLowerCase()}',
                  hintStyle: AppText.body.copyWith(color: p.textMuted),
                  prefixIcon:
                      Icon(Icons.search_rounded, size: 18, color: p.textMuted),
                  contentPadding: const EdgeInsets.symmetric(vertical: 14),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(Radii.md),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(Radii.md),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(Radii.md),
                    borderSide: BorderSide(color: p.primary),
                  ),
                ),
              ),
            ),
            const SizedBox(height: Insets.md),
            BlocBuilder<ProductsCubit, ProductsState>(
              builder: (context, state) {
                return SizedBox(
                  height: 38,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding:
                        const EdgeInsets.symmetric(horizontal: Insets.page),
                    children: [
                      PrimeChip(
                        label: 'Featured',
                        selected: state.sort == ProductSort.featured,
                        onTap: () => context
                            .read<ProductsCubit>()
                            .sortBy(ProductSort.featured),
                      ),
                      const SizedBox(width: 8),
                      PrimeChip(
                        label: 'Price: low',
                        selected: state.sort == ProductSort.priceLowHigh,
                        onTap: () => context
                            .read<ProductsCubit>()
                            .sortBy(ProductSort.priceLowHigh),
                      ),
                      const SizedBox(width: 8),
                      PrimeChip(
                        label: 'Price: high',
                        selected: state.sort == ProductSort.priceHighLow,
                        onTap: () => context
                            .read<ProductsCubit>()
                            .sortBy(ProductSort.priceHighLow),
                      ),
                      const SizedBox(width: 8),
                      PrimeChip(
                        label: 'Top rated',
                        selected: state.sort == ProductSort.rating,
                        onTap: () => context
                            .read<ProductsCubit>()
                            .sortBy(ProductSort.rating),
                      ),
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: Insets.md),
            Expanded(
              child: BlocBuilder<ProductsCubit, ProductsState>(
                builder: (context, state) {
                  if (state.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (state.products.isEmpty) {
                    return Center(
                      child: Text(
                        'Nothing here yet',
                        style: AppText.body.copyWith(color: p.textSecondary),
                      ),
                    );
                  }
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding:
                            const EdgeInsets.symmetric(horizontal: Insets.page),
                        child: Text(
                          '${state.products.length} RESULTS',
                          style: AppText.monoLabel
                              .copyWith(color: p.textMuted, fontSize: 10),
                        ),
                      ),
                      const SizedBox(height: Insets.sm),
                      Expanded(
                        child: ProductGrid(
                          products: state.products,
                          padding: const EdgeInsets.fromLTRB(
                              Insets.page, 4, Insets.page, Insets.page),
                        ),
                      ),
                    ],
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
