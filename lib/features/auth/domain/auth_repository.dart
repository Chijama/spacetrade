import 'package:spacetrade/features/auth/domain/user.dart';

abstract interface class AuthRepository {
  /// Signs in with email and password.
  ///
  /// Throws an [AuthException] (see auth_exception.dart) on failure.
  Future<User> login({required String email, required String password});
}
