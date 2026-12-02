import 'package:flutter_test/flutter_test.dart';
import 'package:spacetrade/features/auth/data/fake_auth_repository.dart';
import 'package:spacetrade/features/auth/domain/auth_exception.dart';

void main() {
  final repository = FakeAuthRepository(latency: Duration.zero);

  test('returns the demo user for the demo credentials', () async {
    final user = await repository.login(
      email: FakeAuthRepository.demoEmail,
      password: FakeAuthRepository.demoPassword,
    );

    expect(user.firstName, 'Jimmy');
    expect(user.email, FakeAuthRepository.demoEmail);
  });

  test('ignores email case and surrounding spaces', () async {
    final user = await repository.login(
      email: '  JIMMY@TapPay.app ',
      password: FakeAuthRepository.demoPassword,
    );

    expect(user.firstName, 'Jimmy');
  });

  test('throws InvalidCredentials for a wrong password', () {
    expect(
      repository.login(email: FakeAuthRepository.demoEmail, password: 'nope'),
      throwsA(isA<InvalidCredentials>()),
    );
  });

  test('throws InvalidCredentials for an unknown email', () {
    expect(
      repository.login(
        email: 'someone@example.com',
        password: FakeAuthRepository.demoPassword,
      ),
      throwsA(isA<InvalidCredentials>()),
    );
  });
}
