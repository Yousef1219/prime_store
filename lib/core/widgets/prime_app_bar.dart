import 'package:flutter/material.dart';

import '../theme/app_palette.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text.dart';
import 'icon_square_button.dart';

/// Screen header used across the app: optional back button, title, actions.
class PrimeAppBar extends StatelessWidget {
  const PrimeAppBar({
    super.key,
    required this.title,
    this.showBack = true,
    this.actions = const [],
    this.centerTitle = false,
  });

  final String title;
  final bool showBack;
  final List<Widget> actions;
  final bool centerTitle;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Padding(
      padding: const EdgeInsets.fromLTRB(Insets.page, 8, Insets.page, 12),
      child: Row(
        children: [
          if (showBack)
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: IconSquareButton(
                icon: Icons.arrow_back_rounded,
                onTap: () => Navigator.of(context).maybePop(),
              ),
            ),
          Expanded(
            child: Text(
              title,
              textAlign: centerTitle ? TextAlign.center : TextAlign.start,
              style: AppText.title.copyWith(color: p.textPrimary),
            ),
          ),
          for (final action in actions) ...[
            const SizedBox(width: Insets.sm),
            action,
          ],
        ],
      ),
    );
  }
}
