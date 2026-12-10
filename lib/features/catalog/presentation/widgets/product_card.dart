import 'package:flutter/material.dart';

import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text.dart';
import '../../../../core/widgets/price_text.dart';
import '../../../../core/widgets/rating_badge.dart';
import '../../domain/entities/product.dart';

/// The grid card from the design: image, brand + rating, name, price and a
/// round add-to-bag button.
class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.product,
    this.onTap,
    this.onAdd,
    this.onSave,
    this.saved = false,
    this.inBag = false,
  });

  final Product product;
  final VoidCallback? onTap;
  final VoidCallback? onAdd;
  final VoidCallback? onSave;
  final bool saved;
  final bool inBag;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Material(
      color: p.surface,
      borderRadius: BorderRadius.circular(Radii.lg),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(Radii.lg),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AspectRatio(
                aspectRatio: 1,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(Radii.md),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Container(
                        color: p.surfaceContainer,
                        child: Image.asset(product.imagePath, fit: BoxFit.cover),
                      ),
                      if (product.discountPercent != null)
                        Positioned(
                          left: 8,
                          top: 8,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 7, vertical: 3),
                            decoration: BoxDecoration(
                              color: p.primary,
                              borderRadius: BorderRadius.circular(Radii.full),
                            ),
                            child: Text(
                              '${product.discountPercent}% OFF',
                              style: AppText.monoLabel.copyWith(
                                color: p.onPrimary,
                                fontSize: 8.5,
                              ),
                            ),
                          ),
                        ),
                      Positioned(
                        right: 6,
                        top: 6,
                        child: _HeartButton(saved: saved, onTap: onSave),
                      ),
                      if (inBag)
                        Positioned(
                          left: 8,
                          bottom: 8,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: p.primary,
                              borderRadius: BorderRadius.circular(Radii.full),
                            ),
                            child: Text(
                              'IN BAG',
                              style: AppText.monoLabel.copyWith(
                                color: p.onPrimary,
                                fontSize: 8,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      product.brand.toUpperCase(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.monoLabel.copyWith(
                        color: p.textMuted,
                        fontSize: 9.5,
                      ),
                    ),
                  ),
                  RatingBadge(rating: product.rating),
                ],
              ),
              const SizedBox(height: 3),
              Text(
                product.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppText.titleSm.copyWith(color: p.textPrimary),
              ),
              const SizedBox(height: 8),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: PriceText(
                      price: product.price,
                      oldPrice: product.oldPrice,
                      size: 13,
                    ),
                  ),
                  _AddButton(onTap: onAdd),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeartButton extends StatelessWidget {
  const _HeartButton({required this.saved, this.onTap});

  final bool saved;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 26,
        height: 26,
        decoration: BoxDecoration(
          color: p.isDark ? p.surface.withValues(alpha: 0.85) : Colors.white,
          shape: BoxShape.circle,
          boxShadow: p.isDark
              ? null
              : const [
                  BoxShadow(
                    color: Color(0x14000000),
                    blurRadius: 6,
                    offset: Offset(0, 2),
                  ),
                ],
        ),
        child: Icon(
          saved ? Icons.favorite_rounded : Icons.favorite_border_rounded,
          size: 14,
          color: saved ? p.danger : p.textSecondary,
        ),
      ),
    );
  }
}

class _AddButton extends StatelessWidget {
  const _AddButton({this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          color: p.inverseSurface,
          borderRadius: BorderRadius.circular(Radii.full),
        ),
        child: Icon(Icons.add_rounded, size: 16, color: p.onInverseSurface),
      ),
    );
  }
}
