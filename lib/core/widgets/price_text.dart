import 'package:flutter/material.dart';

import '../theme/app_palette.dart';
import '../theme/app_text.dart';
import '../utils/formatters.dart';

class PriceText extends StatelessWidget {
  const PriceText({
    super.key,
    required this.price,
    this.oldPrice,
    this.size = 14,
    this.color,
  });

  final double price;
  final double? oldPrice;
  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (oldPrice != null && oldPrice! > price)
          Text(
            Money.amount(oldPrice!),
            style: AppText.monoSm.copyWith(
              fontSize: size - 2.5,
              color: p.textMuted,
              decoration: TextDecoration.lineThrough,
              decorationColor: p.textMuted,
            ),
          ),
        Text(
          Money.egp(price),
          style: AppText.mono.copyWith(fontSize: size, color: color ?? p.textPrimary),
        ),
      ],
    );
  }
}
