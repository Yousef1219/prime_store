import 'package:flutter/material.dart';

import '../theme/app_palette.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text.dart';

/// Pill chip used for sizes, categories and filters.
class PrimeChip extends StatelessWidget {
  const PrimeChip({
    super.key,
    required this.label,
    this.selected = false,
    this.onTap,
    this.count,
    this.icon,
  });

  final String label;
  final bool selected;
  final VoidCallback? onTap;
  final int? count;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final bg = selected ? p.primary : p.surfaceContainer;
    final fg = selected ? p.onPrimary : p.textSecondary;

    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(Radii.full),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(Radii.full),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 14, color: fg),
                const SizedBox(width: 6),
              ],
              Text(label, style: AppText.bodySm.copyWith(color: fg, fontWeight: FontWeight.w600)),
              if (count != null) ...[
                const SizedBox(width: 6),
                Text(
                  '$count',
                  style: AppText.monoSm.copyWith(
                    color: selected ? p.onPrimary.withValues(alpha: 0.8) : p.textMuted,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
