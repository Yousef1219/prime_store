import 'package:flutter/material.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text.dart';
import '../../../../core/widgets/icon_square_button.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    const shop = [
      ('New Arrivals', Icons.auto_awesome_outlined),
      ('Collections', Icons.collections_bookmark_outlined),
      ('Offers', Icons.local_offer_outlined),
      ('Best Sellers', Icons.trending_up_rounded),
    ];
    const account = [
      ('My Orders', Icons.receipt_long_outlined),
      ('Saved Addresses', Icons.location_on_outlined),
      ('Payment Methods', Icons.credit_card_outlined),
    ];
    const support = [
      ('Help & Support', Icons.help_outline_rounded),
      ('About PRIME', Icons.info_outline_rounded),
    ];

    Widget section(String title, List<(String, IconData)> items) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
                Insets.page, Insets.lg, Insets.page, Insets.sm),
            child: Text(title.toUpperCase(),
                style: AppText.monoLabel.copyWith(color: p.textMuted)),
          ),
          for (final (label, icon) in items)
            InkWell(
              onTap: () => Navigator.of(context).pushNamed(
                AppRoutes.products,
                arguments: {'title': label},
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: Insets.page, vertical: 14),
                child: Row(
                  children: [
                    Icon(icon, size: 18, color: p.textSecondary),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(label,
                          style:
                              AppText.titleSm.copyWith(color: p.textPrimary)),
                    ),
                    Icon(Icons.chevron_right_rounded,
                        size: 18, color: p.textMuted),
                  ],
                ),
              ),
            ),
        ],
      );
    }

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.only(bottom: Insets.section),
          children: [
            Padding(
              padding:
                  const EdgeInsets.fromLTRB(Insets.page, 12, Insets.page, 4),
              child: Row(
                children: [
                  Expanded(
                    child: Text('Menu',
                        style: AppText.displayLg.copyWith(color: p.textPrimary)),
                  ),
                  IconSquareButton(
                    icon: Icons.close_rounded,
                    onTap: () => Navigator.of(context).maybePop(),
                  ),
                ],
              ),
            ),
            section('Shop', shop),
            section('Account', account),
            section('Support', support),
            const SizedBox(height: Insets.lg),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: Insets.page),
              child: Text(
                'PRIME · All Things. One Place.',
                style: AppText.monoLabel.copyWith(color: p.textMuted),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
