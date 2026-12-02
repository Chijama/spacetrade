/// Everything that can go wrong when signing in. Sealed so callers handle
/// every case.
sealed class AuthException implements Exception {
  const AuthException();
}

/// Email and password don't match an account.
final class InvalidCredentials extends AuthException {
  const InvalidCredentials();
}

/// The auth service couldn't be reached or failed.
final class AuthUnavailable extends AuthException {
  const AuthUnavailable();
}
