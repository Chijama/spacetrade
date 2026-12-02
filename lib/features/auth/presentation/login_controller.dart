import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spacetrade/features/auth/data/auth_repository_provider.dart';
import 'package:spacetrade/features/auth/domain/auth_exception.dart';
import 'package:spacetrade/features/auth/presentation/auth_session.dart';
import 'package:spacetrade/features/auth/presentation/login_state.dart';

/// Auto-disposed: leaving the login screen resets the form state.
final loginControllerProvider =
    NotifierProvider.autoDispose<LoginController, LoginState>(
  LoginController.new,
);

class LoginController extends Notifier<LoginState> {
  @override
  LoginState build() => const LoginIdle();

  Future<void> submit({required String email, required String password}) async {
    // A second tap while a request is in flight is ignored.
    if (state is LoginSubmitting) return;

    state = const LoginSubmitting();
    try {
      final user = await ref
          .read(authRepositoryProvider)
          .login(email: email, password: password);
      if (!ref.mounted) return;
      ref.read(authSessionProvider.notifier).signIn(user);
      state = LoginSuccess(user);
    } on AuthException catch (error) {
      if (!ref.mounted) return;
      state = LoginFailure(switch (error) {
        InvalidCredentials() => 'Incorrect email or password',
        AuthUnavailable() => "Can't reach the server. Try again.",
      });
    } catch (_) {
      if (!ref.mounted) return;
      state = const LoginFailure('Something went wrong. Try again.');
    }
  }
}
