import 'package:spacetrade/features/auth/domain/user.dart';

/// Everything the login form can be showing.
sealed class LoginState {
  const LoginState();
}

final class LoginIdle extends LoginState {
  const LoginIdle();
}

final class LoginSubmitting extends LoginState {
  const LoginSubmitting();
}

final class LoginFailure extends LoginState {
  const LoginFailure(this.message);

  final String message;
}

final class LoginSuccess extends LoginState {
  const LoginSuccess(this.user);

  final User user;
}
