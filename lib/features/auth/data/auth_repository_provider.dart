import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spacetrade/features/auth/data/fake_auth_repository.dart';
import 'package:spacetrade/features/auth/domain/auth_repository.dart';

/// The single place that decides which [AuthRepository] the app uses.
final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => FakeAuthRepository(),
);
