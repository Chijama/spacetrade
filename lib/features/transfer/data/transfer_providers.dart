import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spacetrade/features/dashboard/data/account_repository_provider.dart';
import 'package:spacetrade/features/transfer/data/fake_recipient_directory.dart';
import 'package:spacetrade/features/transfer/data/fake_transfer_repository.dart';
import 'package:spacetrade/features/transfer/domain/recipient_directory.dart';
import 'package:spacetrade/features/transfer/domain/transfer_repository.dart';

/// The single place that decides which [RecipientDirectory] the app uses.
final recipientDirectoryProvider = Provider<RecipientDirectory>(
  (ref) => FakeRecipientDirectory(),
);

/// The single place that decides which [TransferRepository] the app uses.
/// Shares the account ledger, so transfers show up on the dashboard.
final transferRepositoryProvider = Provider<TransferRepository>(
  (ref) => FakeTransferRepository(accounts: ref.watch(accountRepositoryProvider)),
);
