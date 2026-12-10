import 'package:flutter/material.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text.dart';

/// Shared chrome for the three auth screens: wordmark, heading, segmented
/// Sign In / Create Account switch.
class AuthScaffold extends StatelessWidget {
  const AuthScaffold({
    super.key,
    required this.title,
    required this.subtitle,
    required this.tabIndex,
    required this.children,
  });

  final String title;
  final String subtitle;
  final int tabIndex;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
              Insets.page, 8, Insets.page, Insets.section),
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: IconButton(
                onPressed: () => Navigator.of(context).maybePop(),
                icon: Icon(Icons.arrow_back_rounded, color: p.textPrimary),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            ),
            const SizedBox(height: 18),
            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 26,
                    height: 26,
                    decoration: BoxDecoration(
                      color: p.primary,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      'P',
                      style: AppText.displayMd.copyWith(
                          color: p.onPrimary, fontSize: 15),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'PRIME',
                    style: AppText.displayMd.copyWith(
                      color: p.textPrimary,
                      letterSpacing: 3,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            Text(
              title,
              textAlign: TextAlign.center,
              style: AppText.displayLg.copyWith(color: p.textPrimary),
            ),
            const SizedBox(height: 6),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: AppText.body.copyWith(color: p.textSecondary),
            ),
            const SizedBox(height: 18),
            _AuthTabs(activeIndex: tabIndex),
            const SizedBox(height: 22),
            ...children,
          ],
        ),
      ),
    );
  }
}

class _AuthTabs extends StatelessWidget {
  const _AuthTabs({required this.activeIndex});

  final int activeIndex;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: p.surfaceContainer,
        borderRadius: BorderRadius.circular(Radii.md),
      ),
      child: Row(
        children: [
          _tab(context, 'Sign In', 0, AppRoutes.signIn),
          _tab(context, 'Create Account', 1, AppRoutes.createAccount),
        ],
      ),
    );
  }

  Widget _tab(BuildContext context, String label, int index, String route) {
    final p = context.palette;
    final active = index == activeIndex;
    return Expanded(
      child: GestureDetector(
        onTap: active
            ? null
            : () => Navigator.of(context).pushReplacementNamed(route),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 9),
          decoration: BoxDecoration(
            color: active ? p.surface : Colors.transparent,
            borderRadius: BorderRadius.circular(Radii.sm),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: AppText.bodySm.copyWith(
              fontWeight: FontWeight.w700,
              color: active ? p.textPrimary : p.textMuted,
            ),
          ),
        ),
      ),
    );
  }
}

class AuthDivider extends StatelessWidget {
  const AuthDivider({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Row(
      children: [
        Expanded(child: Divider(color: p.outline)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Text('or',
              style: AppText.bodySm.copyWith(color: p.textMuted)),
        ),
        Expanded(child: Divider(color: p.outline)),
      ],
    );
  }
}
