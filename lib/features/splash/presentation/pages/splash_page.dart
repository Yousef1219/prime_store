import 'package:flutter/material.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/app_text.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    Future<void>.delayed(const Duration(milliseconds: 1700), _goHome);
  }

  void _goHome() {
    if (!mounted) return;
    Navigator.of(context).pushReplacementNamed(AppRoutes.home);
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Scaffold(
      backgroundColor: p.background,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: p.primary,
                borderRadius: BorderRadius.circular(18),
              ),
              alignment: Alignment.center,
              child: Text(
                'P',
                style: AppText.displayXl.copyWith(
                  color: p.onPrimary,
                  fontSize: 34,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'PRIME',
              style: AppText.displayXl.copyWith(
                color: p.textPrimary,
                letterSpacing: 8,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'ALL THINGS. ONE PLACE.',
              style: AppText.monoLabel.copyWith(
                color: p.textMuted,
                letterSpacing: 2.4,
                fontSize: 10,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
