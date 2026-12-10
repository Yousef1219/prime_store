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

class CreateAccountPage extends StatefulWidget {
  const CreateAccountPage({super.key});

  @override
  State<CreateAccountPage> createState() => _CreateAccountPageState();
}

class _CreateAccountPageState extends State<CreateAccountPage> {
  final _first = TextEditingController();
  final _last = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  String? _error;

  @override
  void initState() {
    super.initState();
    context.read<AuthCubit>().resetStatus();
  }

  @override
  void dispose() {
    _first.dispose();
    _last.dispose();
    _email.dispose();
    _phone.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final error = Validators.required(_first.text, 'first name') ??
        Validators.required(_last.text, 'last name') ??
        Validators.email(_email.text) ??
        Validators.password(_password.text) ??
        (_password.text == _confirm.text ? null : 'Passwords do not match');
    if (error != null) {
      setState(() => _error = error);
      return;
    }
    setState(() => _error = null);
    final ok = await context.read<AuthCubit>().signUp(
          firstName: _first.text.trim(),
          lastName: _last.text.trim(),
          email: _email.text.trim(),
          phone: _phone.text.trim(),
          password: _password.text,
        );
    if (!mounted) return;
    if (ok) {
      Navigator.of(context).pop();
      showPrimeSnack(context, 'Account created');
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        return AuthScaffold(
          title: 'Create your account',
          subtitle: 'Join PRIME for curated drops and 2-day delivery.',
          tabIndex: 1,
          children: [
            Row(
              children: [
                Expanded(
                  child: PrimeTextField(
                    label: 'First name',
                    controller: _first,
                    hint: 'Karim',
                  ),
                ),
                const SizedBox(width: Insets.gutter),
                Expanded(
                  child: PrimeTextField(
                    label: 'Last name',
                    controller: _last,
                    hint: 'Mansour',
                  ),
                ),
              ],
            ),
            const SizedBox(height: Insets.lg),
            PrimeTextField(
              label: 'Email address',
              controller: _email,
              hint: 'you@example.com',
              keyboardType: TextInputType.emailAddress,
              prefixIcon: Icons.mail_outline_rounded,
            ),
            const SizedBox(height: Insets.lg),
            PrimeTextField(
              label: 'Mobile number',
              controller: _phone,
              hint: '+20 100 234 5678',
              keyboardType: TextInputType.phone,
              prefixIcon: Icons.phone_outlined,
            ),
            const SizedBox(height: Insets.lg),
            PrimeTextField(
              label: 'Password',
              controller: _password,
              hint: 'Minimum 8 characters',
              obscure: true,
              prefixIcon: Icons.lock_outline_rounded,
            ),
            const SizedBox(height: Insets.lg),
            PrimeTextField(
              label: 'Confirm password',
              controller: _confirm,
              hint: 'Re-enter your password',
              obscure: true,
              prefixIcon: Icons.lock_outline_rounded,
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
              label: 'Create Account',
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
