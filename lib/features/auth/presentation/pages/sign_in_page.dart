import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/router/app_routes.dart';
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

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  String? _error;

  @override
  void initState() {
    super.initState();
    context.read<AuthCubit>().resetStatus();
  }

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final emailError = Validators.email(_email.text);
    final passwordError = Validators.password(_password.text);
    if (emailError != null || passwordError != null) {
      setState(() => _error = emailError ?? passwordError);
      return;
    }
    setState(() => _error = null);
    final ok =
        await context.read<AuthCubit>().signIn(_email.text, _password.text);
    if (!mounted) return;
    if (ok) {
      Navigator.of(context).pop();
      showPrimeSnack(context, 'Signed in');
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        return AuthScaffold(
          title: 'Welcome back',
          subtitle: 'Sign in to access your bag, saved items and orders.',
          tabIndex: 0,
          children: [
            PrimeTextField(
              label: 'Email address',
              controller: _email,
              hint: 'you@example.com',
              keyboardType: TextInputType.emailAddress,
              prefixIcon: Icons.mail_outline_rounded,
            ),
            const SizedBox(height: Insets.lg),
            PrimeTextField(
              label: 'Password',
              controller: _password,
              hint: '••••••••',
              obscure: true,
              prefixIcon: Icons.lock_outline_rounded,
            ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: GestureDetector(
                onTap: () =>
                    Navigator.of(context).pushNamed(AppRoutes.resetPassword),
                child: Text(
                  'Forgot password?',
                  style: AppText.bodySm.copyWith(
                    color: p.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            if (_error != null || state.error != null) ...[
              const SizedBox(height: 8),
              Text(
                _error ?? state.error!,
                style: AppText.bodySm.copyWith(color: p.danger),
              ),
            ],
            const SizedBox(height: Insets.xl),
            PrimeButton(
              label: 'Sign In',
              arrow: true,
              isLoading: state.isLoading,
              onPressed: _submit,
            ),
            const SizedBox(height: Insets.lg),
            const AuthDivider(),
            const SizedBox(height: Insets.lg),
            PrimeButton(
              label: 'Continue with Google',
              variant: PrimeButtonVariant.secondary,
              icon: Icons.g_mobiledata_rounded,
              onPressed: () => showPrimeSnack(
                context,
                'Google sign-in needs a backend project',
                success: false,
              ),
            ),
          ],
        );
      },
    );
  }
}
