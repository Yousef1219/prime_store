import 'package:flutter/material.dart';

import '../theme/app_palette.dart';
import '../theme/app_text.dart';

class RatingBadge extends StatelessWidget {
  const RatingBadge({super.key, required this.rating, this.reviews, this.size = 11});

  final double rating;
  final int? reviews;
  final double size;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.star_rounded, size: size + 2, color: p.gold),
        const SizedBox(width: 3),
        Text(
          rating.toStringAsFixed(1),
          style: AppText.monoSm.copyWith(color: p.textSecondary, fontSize: size),
        ),
        if (reviews != null) ...[
          const SizedBox(width: 3),
          Text(
            '($reviews)',
            style: AppText.monoSm.copyWith(color: p.textMuted, fontSize: size - 1),
          ),
        ],
      ],
    );
  }
}
