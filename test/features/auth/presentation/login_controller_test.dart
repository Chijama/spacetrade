import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spacetrade/features/auth/data/auth_repository_provider.dart';
import 'package:spacetrade/features/auth/data/fake_auth_repository.dart';
import 'package:spacetrade/features/auth/domain/auth_exception.dart';
import 'package:spacetrade/features/auth/domain/auth_repository.dart';
import 'package:spacetrade/features/auth/domain/user.dart';
import 'package:spacetrade/features/auth/presentation/auth_session.dart';
import 'package:spacetrade/features/auth/presentation/login_controller.dart';
import 'package:spacetrade/features/auth/presentation/login_state.dart';

/// Counts calls and finishes each one only when the test says so.
class _ControlledRepository implements AuthRepository {
  int calls = 0;
  final _pending = <Completer<User>>[];

  @override
  Future<User> login({required String email, required String password}) {
    calls++;
    final completer = Completer<User>();
    _pending.add(completer);
    return completer.future;
  }

  void completeAll(User user) {
    for (final c in _pending) {
      c.complete(user);
    }
  }
}

class _ThrowingRepository implements AuthRepository {
  _ThrowingRepository(this.error);

  final Object error;

  @override
  Future<User> login({required String email, required String password}) async =>
      throw error;
}

ProviderContainer _container(AuthRepository repository) {
  final container = ProviderContainer(
    overrides: [authRepositoryProvider.overrideWithValue(repository)],
  );
  addTearDown(container.dispose);
  // Keep the auto-disposed controller alive for the whole test.
  container.listen(loginControllerProvider, (_, _) {});
  return container;
}

void main() {
  test('success signs the user in', () async {
    final container = _container(FakeAuthRepository(latency: Duration.zero));

    await container.read(loginControllerProvider.notifier).submit(
          email: FakeAuthRepository.demoEmail,
          password: FakeAuthRepository.demoPassword,
        );

    expect(container.read(loginControllerProvider), isA<LoginSuccess>());
    expect(container.read(authSessionProvider)?.firstName, 'Jimmy');
  });

  test('wrong credentials fail without signing in', () async {
    final container = _container(FakeAuthRepository(latency: Duration.zero));

    await container
        .read(loginControllerProvider.notifier)
        .submit(email: FakeAuthRepository.demoEmail, password: 'wrong');

    final state = container.read(loginControllerProvider);
    expect(state, isA<LoginFailure>());
    expect((state as LoginFailure).message, 'Incorrect email or password');
    expect(container.read(authSessionProvider), isNull);
  });

  test('an unreachable server shows a retry message', () async {
    final container = _container(_ThrowingRepository(const AuthUnavailable()));

    await container
        .read(loginControllerProvider.notifier)
        .submit(email: 'a@b.co', password: 'x');

    final state = container.read(loginControllerProvider) as LoginFailure;
    expect(state.message, "Can't reach the server. Try again.");
  });

  test('a second submit while one is in flight is ignored', () async {
    final repository = _ControlledRepository();
    final container = _container(repository);
    final notifier = container.read(loginControllerProvider.notifier);

    final first = notifier.submit(email: 'a@b.co', password: 'x');
    expect(container.read(loginControllerProvider), isA<LoginSubmitting>());
    await notifier.submit(email: 'a@b.co', password: 'x');

    repository.completeAll(
      const User(id: '1', email: 'a@b.co', firstName: 'A'),
    );
    await first;

    expect(repository.calls, 1);
    expect(container.read(loginControllerProvider), isA<LoginSuccess>());
  });
}
