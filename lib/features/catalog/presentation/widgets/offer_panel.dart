import 'package:flutter/material.dart';

import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text.dart';
import '../../../../core/widgets/price_text.dart';
import '../../domain/entities/product.dart';

/// The dark "Special Offers" panel holding white product cards.
class OfferPanel extends StatelessWidget {
  const OfferPanel({
    super.key,
    required this.products,
    this.onTapProduct,
    this.onViewAll,
  });

  final List<Product> products;
  final ValueChanged<Product>? onTapProduct;
  final VoidCallback? onViewAll;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: Insets.page),
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 16),
      decoration: BoxDecoration(
        color: p.inverseSurface,
        borderRadius: BorderRadius.circular(Radii.xl),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.bolt_rounded, size: 16, color: p.primary),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  'Special Offers',
                  style: AppText.displayMd.copyWith(
                    fontSize: 16,
                    color: p.onInverseSurface,
                  ),
                ),
              ),
              GestureDetector(
                onTap: onViewAll,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: p.primary,
                    borderRadius: BorderRadius.circular(Radii.full),
                  ),
                  child: Text(
                    'View All',
                    style: AppText.monoLabel.copyWith(
                      color: p.onPrimary,
                      fontSize: 9,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 196,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: products.length,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (context, index) {
                final product = products[index];
                return GestureDetector(
                  onTap: () => onTapProduct?.call(product),
                  child: Container(
                    width: 152,
                    padding: const EdgeInsets.all(9),
                    decoration: BoxDecoration(
                      color: p.surface,
                      borderRadius: BorderRadius.circular(Radii.lg),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(Radii.md),
                            child: Container(
                              width: double.infinity,
                              color: p.surfaceContainer,
                              child: Image.asset(
                                product.imagePath,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          product.brand.toUpperCase(),
                          style: AppText.monoLabel.copyWith(
                            color: p.textMuted,
                            fontSize: 9,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          product.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppText.titleSm.copyWith(
                            fontSize: 13,
                            color: p.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        PriceText(
                          price: product.price,
                          oldPrice: product.oldPrice,
                          size: 12,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
