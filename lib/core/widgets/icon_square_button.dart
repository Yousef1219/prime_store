import 'package:flutter/material.dart';

import '../theme/app_palette.dart';
import '../theme/app_spacing.dart';

/// 40x40 rounded-square icon button used in every screen header.
class IconSquareButton extends StatelessWidget {
  const IconSquareButton({
    super.key,
    required this.icon,
    this.onTap,
    this.badgeCount,
    this.filled = true,
    this.size = 40,
  });

  final IconData icon;
  final VoidCallback? onTap;
  final int? badgeCount;
  final bool filled;
  final double size;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return SizedBox(
      width: size,
      height: size,
      child: Material(
        color: filled ? p.surfaceContainer : Colors.transparent,
        borderRadius: BorderRadius.circular(Radii.md),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(Radii.md),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Icon(icon, size: size * 0.46, color: p.textPrimary),
              if (badgeCount != null && badgeCount! > 0)
                Positioned(
                  top: size * 0.18,
                  right: size * 0.18,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                    decoration: BoxDecoration(
                      color: p.primary,
                      borderRadius: BorderRadius.circular(Radii.full),
                    ),
                    child: Text(
                      '$badgeCount',
                      style: const TextStyle(
                        fontFamily: 'JetBrainsMono',
                        fontSize: 8,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
