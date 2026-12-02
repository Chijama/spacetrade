import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spacetrade/features/auth/domain/user.dart';

/// Who is signed in, or null. In memory only for now: restarting the app
/// signs out. A persisted token in secure storage comes with the security
/// work.
final authSessionProvider =
    NotifierProvider<AuthSession, User?>(AuthSession.new);

class AuthSession extends Notifier<User?> {
  @override
  User? build() => null;

  void signIn(User user) => state = user;

  void signOut() => state = null;
}
