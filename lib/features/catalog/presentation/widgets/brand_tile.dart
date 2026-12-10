import 'package:flutter/material.dart';

import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text.dart';
import '../../domain/entities/brand.dart';

class BrandTile extends StatelessWidget {
  const BrandTile({super.key, required this.brand, this.onTap});

  final Brand brand;
  final VoidCallback? onTap;

  static const Map<String, IconData> _icons = {
    'apple': Icons.apple,
  };

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final icon = _icons[brand.id];
    return Material(
      color: p.surface,
      borderRadius: BorderRadius.circular(Radii.md),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(Radii.md),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
          child: Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: p.surfaceContainer,
                  borderRadius: BorderRadius.circular(Radii.sm),
                ),
                alignment: Alignment.center,
                child: icon != null
                    ? Icon(icon, size: 17, color: p.textPrimary)
                    : Text(
                        brand.name.substring(0, 1).toUpperCase(),
                        style: AppText.displayMd.copyWith(
                          fontSize: 15,
                          color: p.textPrimary,
                        ),
                      ),
              ),
              const SizedBox(width: 9),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      brand.name.toUpperCase(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.monoLabel.copyWith(
                        color: p.textPrimary,
                        fontSize: 10,
                      ),
                    ),
                    Text(
                      brand.tagline,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.bodySm.copyWith(
                        color: p.textMuted,
                        fontSize: 10.5,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right_rounded, size: 16, color: p.textMuted),
            ],
          ),
        ),
      ),
    );
  }
}
