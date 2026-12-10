import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text.dart';
import '../../../../core/theme/theme_cubit.dart';
import '../../../../core/utils/feedback.dart';
import '../../../../core/widgets/icon_square_button.dart';
import '../../../../core/widgets/prime_button.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../auth/presentation/cubit/auth_state.dart';
import '../../../favorites/presentation/cubit/favorites_cubit.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.only(bottom: Insets.section),
          children: [
            Padding(
              padding:
                  const EdgeInsets.fromLTRB(Insets.page, 12, Insets.page, 8),
              child: Row(
                children: [
                  Expanded(
                    child: Text('Account',
                        style: AppText.displayLg.copyWith(color: p.textPrimary)),
                  ),
                  IconSquareButton(
                    icon: Icons.menu_rounded,
                    onTap: () => Navigator.of(context).pushNamed(AppRoutes.menu),
                  ),
                ],
              ),
            ),
            const _ProfileCard(),
            const SizedBox(height: Insets.md),
            const _StatsRow(),
            const SizedBox(height: Insets.md),
            const _AccountTiles(),
            const SizedBox(height: Insets.lg),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: Insets.page),
              child: Text('PREFERENCES',
                  style: AppText.monoLabel.copyWith(color: p.textMuted)),
            ),
            const SizedBox(height: Insets.sm),
            const _Preferences(),
            const SizedBox(height: Insets.lg),
            const _SessionButton(),
          ],
        ),
      ),
    );
  }
}

class _ProfileCard extends StatelessWidget {
  const _ProfileCard();

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        final user = state.user;
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: Insets.page),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: p.surface,
            borderRadius: BorderRadius.circular(Radii.xl),
          ),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: p.primaryContainer,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Text(
                  user?.initials ?? 'G',
                  style: AppText.displayMd.copyWith(
                    color: p.onPrimaryContainer,
                    fontSize: 17,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            user?.fullName ?? 'Guest',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppText.title.copyWith(color: p.textPrimary),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: p.primary,
                            borderRadius: BorderRadius.circular(Radii.full),
                          ),
                          child: Text(
                            'PRIME',
                            style: AppText.monoLabel.copyWith(
                              color: p.onPrimary,
                              fontSize: 7.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      user?.email ?? 'Sign in to sync your bag and orders',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.bodySm.copyWith(color: p.textMuted),
                    ),
                  ],
                ),
              ),
              if (user == null)
                PrimeButton(
                  label: 'Sign in',
                  expand: false,
                  height: 36,
                  onPressed: () =>
                      Navigator.of(context).pushNamed(AppRoutes.signIn),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _StatsRow extends StatelessWidget {
  const _StatsRow();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoritesCubit, Set<String>>(
      builder: (context, saved) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: Insets.page),
          child: Row(
            children: [
              const Expanded(child: _StatTile(label: 'Orders', value: '12')),
              const SizedBox(width: 10),
              Expanded(
                child: _StatTile(label: 'Saved', value: '${saved.length}'),
              ),
              const SizedBox(width: 10),
              const Expanded(child: _StatTile(label: 'Addresses', value: '2')),
            ],
          ),
        );
      },
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: p.surface,
        borderRadius: BorderRadius.circular(Radii.lg),
      ),
      child: Column(
        children: [
          Text(value, style: AppText.displayMd.copyWith(color: p.textPrimary)),
          const SizedBox(height: 2),
          Text(label,
              style: AppText.bodySm.copyWith(color: p.textMuted, fontSize: 11)),
        ],
      ),
    );
  }
}

class _AccountTiles extends StatelessWidget {
  const _AccountTiles();

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        _InfoTile(
          icon: Icons.receipt_long_outlined,
          title: 'My Orders',
          subtitle: 'Track, return or buy again',
        ),
        _InfoTile(
          icon: Icons.location_on_outlined,
          title: 'Saved Addresses',
          subtitle: 'New Cairo, Fifth Settlement',
        ),
        _InfoTile(
          icon: Icons.credit_card_outlined,
          title: 'Payment Methods',
          subtitle: 'Visa •••• 4821',
        ),
      ],
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Container(
      margin: const EdgeInsets.only(
          left: Insets.page, right: Insets.page, bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      decoration: BoxDecoration(
        color: p.surface,
        borderRadius: BorderRadius.circular(Radii.lg),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: p.textSecondary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: AppText.titleSm.copyWith(color: p.textPrimary)),
                const SizedBox(height: 2),
                Text(subtitle,
                    style: AppText.bodySm.copyWith(color: p.textMuted)),
              ],
            ),
          ),
          Icon(Icons.chevron_right_rounded, size: 18, color: p.textMuted),
        ],
      ),
    );
  }
}

class _Preferences extends StatefulWidget {
  const _Preferences();

  @override
  State<_Preferences> createState() => _PreferencesState();
}

class _PreferencesState extends State<_Preferences> {
  bool _dropAlerts = true;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return BlocBuilder<ThemeCubit, ThemeMode>(
      builder: (context, mode) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: Insets.page),
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: p.surface,
            borderRadius: BorderRadius.circular(Radii.lg),
          ),
          child: Column(
            children: [
              _PrefRow(
                icon: Icons.notifications_none_rounded,
                title: 'Drop Alerts',
                trailing: Switch(
                  value: _dropAlerts,
                  onChanged: (value) => setState(() => _dropAlerts = value),
                ),
              ),
              Divider(color: p.outline, height: 1),
              _PrefRow(
                icon: Icons.dark_mode_outlined,
                title: 'Dark Mode',
                trailing: Switch(
                  value: mode == ThemeMode.dark,
                  onChanged: (value) =>
                      context.read<ThemeCubit>().setDark(value),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _PrefRow extends StatelessWidget {
  const _PrefRow({
    required this.icon,
    required this.title,
    required this.trailing,
  });

  final IconData icon;
  final String title;
  final Widget trailing;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return SizedBox(
      height: 54,
      child: Row(
        children: [
          Icon(icon, size: 18, color: p.textSecondary),
          const SizedBox(width: 12),
          Expanded(
            child: Text(title,
                style: AppText.titleSm.copyWith(color: p.textPrimary)),
          ),
          trailing,
        ],
      ),
    );
  }
}

class _SessionButton extends StatelessWidget {
  const _SessionButton();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: Insets.page),
          child: state.isSignedIn
              ? PrimeButton(
                  label: 'Sign Out',
                  variant: PrimeButtonVariant.danger,
                  icon: Icons.logout_rounded,
                  onPressed: () async {
                    await context.read<AuthCubit>().signOut();
                    if (context.mounted) {
                      showPrimeSnack(context, 'Signed out');
                    }
                  },
                )
              : const SizedBox.shrink(),
        );
      },
    );
  }
}
