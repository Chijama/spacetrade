import 'package:spacetrade/features/auth/domain/auth_exception.dart';
import 'package:spacetrade/features/auth/domain/auth_repository.dart';
import 'package:spacetrade/features/auth/domain/user.dart';

/// In-memory stand-in for a real auth backend, with one demo account.
/// Every call waits [latency] to simulate the network.
class FakeAuthRepository implements AuthRepository {
  FakeAuthRepository({this.latency = const Duration(milliseconds: 2000)});

  static const demoEmail = 'jimmy@tappay.app';
  static const demoPassword = 'password123';

  static const _demoUser = User(
    id: 'user-1',
    email: demoEmail,
    firstName: 'Jimmy',
  );

  final Duration latency;

  @override
  Future<User> login({required String email, required String password}) async {
    await Future<void>.delayed(latency);
    final matches = email.trim().toLowerCase() == demoEmail &&
        password == demoPassword;
    if (!matches) throw const InvalidCredentials();
    return _demoUser;
  }
}
