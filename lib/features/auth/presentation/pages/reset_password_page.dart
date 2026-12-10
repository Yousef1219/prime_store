import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text.dart';
import '../../../../core/utils/feedback.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/prime_button.dart';
import '../../../../core/widgets/prime_text_field.dart';
import '../cubit/auth_cubit.dart';
import '../cubit/auth_state.dart';
import '../widgets/auth_scaffold.dart';

class ResetPasswordPage extends StatefulWidget {
  const ResetPasswordPage({super.key});

  @override
  State<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends State<ResetPasswordPage> {
  final _email = TextEditingController();
  String? _error;
  bool _sent = false;

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final error = Validators.email(_email.text);
    if (error != null) {
      setState(() => _error = error);
      return;
    }
    setState(() => _error = null);
    final ok =
        await context.read<AuthCubit>().resetPassword(_email.text.trim());
    if (!mounted) return;
    if (ok) {
      setState(() => _sent = true);
      showPrimeSnack(context, 'Reset link sent to ${_email.text.trim()}');
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        return AuthScaffold(
          title: 'Reset your password',
          subtitle:
              'Enter the email on your account and we will send a reset link.',
          tabIndex: 0,
          children: [
            PrimeTextField(
              label: 'Email address',
              controller: _email,
              hint: 'you@example.com',
              keyboardType: TextInputType.emailAddress,
              prefixIcon: Icons.mail_outline_rounded,
            ),
            if (_error != null || state.error != null) ...[
              const SizedBox(height: 10),
              Text(
                _error ?? state.error!,
                style: AppText.bodySm.copyWith(color: p.danger),
              ),
            ],
            const SizedBox(height: Insets.xl),
            PrimeButton(
              label: 'Send reset link',
              arrow: true,
              isLoading: state.isLoading,
              onPressed: _submit,
            ),
            if (_sent) ...[
              const SizedBox(height: Insets.lg),
              Text(
                'Check your inbox for the reset link. It expires in 30 minutes.',
                textAlign: TextAlign.center,
                style: AppText.bodySm.copyWith(color: p.textSecondary),
              ),
            ],
            const SizedBox(height: Insets.xl),
            Center(
              child: GestureDetector(
                onTap: () => Navigator.of(context).maybePop(),
                child: Text(
                  'Back to sign in',
                  style: AppText.bodySm.copyWith(
                    color: p.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
