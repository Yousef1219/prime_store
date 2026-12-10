import 'package:flutter/material.dart';

import '../theme/app_palette.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text.dart';

enum PrimeButtonVariant { primary, inverse, secondary, ghost, danger }

/// The design system's button: 48px tall, 10px radius, 700 label.
class PrimeButton extends StatelessWidget {
  const PrimeButton({
    super.key,
    required this.label,
    this.onPressed,
    this.variant = PrimeButtonVariant.primary,
    this.icon,
    this.arrow = false,
    this.expand = true,
    this.height = 48,
    this.isLoading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final PrimeButtonVariant variant;
  final IconData? icon;
  final bool arrow;
  final bool expand;
  final double height;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    late final Color bg;
    late final Color fg;
    Color? border;

    switch (variant) {
      case PrimeButtonVariant.primary:
        bg = p.primary;
        fg = p.onPrimary;
      case PrimeButtonVariant.inverse:
        bg = p.inverseSurface;
        fg = p.onInverseSurface;
      case PrimeButtonVariant.secondary:
        bg = Colors.transparent;
        fg = p.textPrimary;
        border = p.outline;
      case PrimeButtonVariant.ghost:
        bg = p.surfaceContainer;
        fg = p.textPrimary;
      case PrimeButtonVariant.danger:
        bg = p.dangerContainer;
        fg = p.danger;
      }

    final enabled = onPressed != null && !isLoading;

    return Opacity(
      opacity: enabled ? 1 : 0.55,
      child: SizedBox(
        width: expand ? double.infinity : null,
        height: height,
        child: Material(
          color: bg,
          borderRadius: BorderRadius.circular(10),
          child: InkWell(
            onTap: enabled ? onPressed : null,
            borderRadius: BorderRadius.circular(10),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: border == null ? null : Border.all(color: border),
              ),
              padding: const EdgeInsets.symmetric(horizontal: Insets.lg),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
                children: [
                  if (isLoading)
                    SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2, color: fg),
                    )
                  else if (icon != null) ...[
                    Icon(icon, size: 18, color: fg),
                    const SizedBox(width: Insets.sm),
                  ],
                  Flexible(
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.titleSm.copyWith(color: fg),
                    ),
                  ),
                  if (arrow) ...[
                    const SizedBox(width: Insets.sm),
                    Icon(Icons.arrow_forward_rounded, size: 16, color: fg),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
