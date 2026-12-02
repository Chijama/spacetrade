import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spacetrade/features/transfer/data/transfer_providers.dart';
import 'package:spacetrade/features/transfer/domain/recipient.dart';

/// Saved beneficiaries, fetched once per visit to the screen. Filtering
/// happens on the device (see `matchesQuery`).
final beneficiariesProvider = FutureProvider.autoDispose<List<Recipient>>(
  (ref) => ref.watch(recipientDirectoryProvider).beneficiaries(),
);
