import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:spacetrade/app/router/app_routes.dart';
import 'package:spacetrade/app/theme/app_colors.dart';
import 'package:spacetrade/app/theme/app_text_styles.dart';
import 'package:spacetrade/core/widgets/app_button.dart';
import 'package:spacetrade/core/widgets/email_field.dart';
import 'package:spacetrade/core/widgets/password_field.dart';
import 'package:spacetrade/features/auth/presentation/login_controller.dart';
import 'package:spacetrade/features/auth/presentation/login_state.dart';

/// Email + password sign-in. On success, replaces the stack with the
/// dashboard so Back doesn't return here.
class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  static const _maxContentWidth = 480.0;

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    ref
        .read(loginControllerProvider.notifier)
        .submit(email: _email.text, password: _password.text);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;
    final state = ref.watch(loginControllerProvider);
    final isSubmitting = state is LoginSubmitting;

    ref.listen(loginControllerProvider, (_, next) {
      if (next is LoginSuccess) context.go(AppRoutes.dashboard);
    });

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints:
                const BoxConstraints(maxWidth: LoginScreen._maxContentWidth),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(20, 48, 20, 16),
                      child: AutofillGroup(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Welcome back!', style: textStyles.h2Bold),
                            const SizedBox(height: 8),
                            Text(
                              'Log into your account',
                              style: textStyles.body2Regular,
                            ),
                            const SizedBox(height: 40),
                            EmailField(
                              controller: _email,
                              enabled: !isSubmitting,
                            ),
                            const SizedBox(height: 16),
                            PasswordField(
                              controller: _password,
                              enabled: !isSubmitting,
                              onSubmitted: (_) => _submit(),
                            ),
                            if (state case LoginFailure(:final message)) ...[
                              const SizedBox(height: 12),
                              Text(
                                message,
                                style: textStyles.captionMedium.copyWith(
                                  color: colors.textError,
                                ),
                              ),
                            ],
                            const SizedBox(height: 24),
                            _SignUpPrompt(
                              onTap: isSubmitting
                                  ? null
                                  : () => context.push(AppRoutes.signup),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                    child: AppButton(
                      label: 'Next',
                      isLoading: isSubmitting,
                      onPressed: _submit,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SignUpPrompt extends StatelessWidget {
  const _SignUpPrompt({required this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final textStyles = context.textStyles;
    final colors = context.colors;

    return Row(
      children: [
        Text(
          "Don't have an account? ",
          style: textStyles.captionRegular.copyWith(color: colors.textPrimary),
        ),
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(4),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(
              'Sign Up',
              style: textStyles.captionBold.copyWith(color: colors.textPrimary),
            ),
          ),
        ),
      ],
    );
  }
}
