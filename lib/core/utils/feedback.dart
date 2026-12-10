import 'package:flutter/material.dart';

import '../theme/app_palette.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text.dart';

void showPrimeSnack(BuildContext context, String message, {bool success = true}) {
  final p = context.palette;
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        duration: const Duration(milliseconds: 1800),
        backgroundColor: p.inverseSurface,
        content: Row(
          children: [
            Icon(
              success ? Icons.check_circle_rounded : Icons.error_outline_rounded,
              size: 16,
              color: success ? p.success : p.danger,
            ),
            const SizedBox(width: Insets.sm),
            Expanded(
              child: Text(
                message,
                style: AppText.bodySm.copyWith(color: p.onInverseSurface),
              ),
            ),
          ],
        ),
      ),
    );
}
