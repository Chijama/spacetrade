import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spacetrade/features/dashboard/data/fake_account_repository.dart';
import 'package:spacetrade/features/dashboard/domain/account_repository.dart';

/// The single place that decides which [AccountRepository] the app uses.
final accountRepositoryProvider = Provider<AccountRepository>(
  (ref) => FakeAccountRepository(),
);
