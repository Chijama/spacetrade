import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spacetrade/features/transfer/data/fake_recipient_directory.dart';
import 'package:spacetrade/features/transfer/data/transfer_providers.dart';
import 'package:spacetrade/features/transfer/domain/recipient.dart';
import 'package:spacetrade/features/transfer/domain/recipient_directory.dart';
import 'package:spacetrade/features/transfer/presentation/recipient_lookup_notifier.dart';

/// Answers each lookup only when the test completes it, so ordering can be
/// controlled.
class _ManualDirectory implements RecipientDirectory {
  final Map<String, Completer<Recipient?>> pending = {};

  @override
  Future<Recipient?> lookup(String tapTag) =>
      (pending[tapTag] = Completer<Recipient?>()).future;

  @override
  Future<List<Recipient>> beneficiaries() async => const [];
}

ProviderContainer _container(RecipientDirectory directory) {
  final container = ProviderContainer(
    overrides: [
      recipientDirectoryProvider.overrideWithValue(directory),
      lookupDebounceProvider.overrideWithValue(Duration.zero),
    ],
  );
  addTearDown(container.dispose);
  // Keep the auto-dispose provider alive for the whole test.
  container.listen(recipientLookupProvider, (_, _) {});
  return container;
}

void main() {
  test('a known TapTag resolves to the user', () async {
    final container = _container(
      FakeRecipientDirectory(lookupLatency: Duration.zero),
    );

    container.read(recipientLookupProvider.notifier).onChanged('@Eunice');
    expect(container.read(recipientLookupProvider), isA<LookupSearching>());
    await pumpEventQueue();

    final state = container.read(recipientLookupProvider);
    expect((state as LookupFound).recipient.fullName, 'Eunice Okafor');
  });

  test('an unknown TapTag is reported as not found', () async {
    final container = _container(
      FakeRecipientDirectory(lookupLatency: Duration.zero),
    );

    container.read(recipientLookupProvider.notifier).onChanged('nobody');
    await pumpEventQueue();

    final state = container.read(recipientLookupProvider);
    expect((state as LookupNotFound).tapTag, 'nobody');
  });

  test('clearing the field goes back to idle', () async {
    final container = _container(
      FakeRecipientDirectory(lookupLatency: Duration.zero),
    );
    final notifier = container.read(recipientLookupProvider.notifier);

    notifier.onChanged('eunice');
    notifier.onChanged('  ');

    expect(container.read(recipientLookupProvider), isA<LookupIdle>());
  });

  test('a slow older lookup never overwrites a newer one', () async {
    final directory = _ManualDirectory();
    final container = _container(directory);
    final notifier = container.read(recipientLookupProvider.notifier);

    notifier.onChanged('eunice');
    await pumpEventQueue();
    notifier.onChanged('rafiu');
    await pumpEventQueue();

    const rafiu = Recipient(tapTag: 'rafiu', fullName: 'Rafiu Bello');
    directory.pending['rafiu']!.complete(rafiu);
    await pumpEventQueue();
    // The older lookup finishes last.
    directory.pending['eunice']!.complete(
      const Recipient(tapTag: 'eunice', fullName: 'Eunice Okafor'),
    );
    await pumpEventQueue();

    final state = container.read(recipientLookupProvider);
    expect((state as LookupFound).recipient, rafiu);
  });

  test('a directory error is reported as failed', () async {
    final directory = _ManualDirectory();
    final container = _container(directory);

    container.read(recipientLookupProvider.notifier).onChanged('eunice');
    await pumpEventQueue();
    directory.pending['eunice']!.completeError(Exception('offline'));
    await pumpEventQueue();

    expect(container.read(recipientLookupProvider), isA<LookupFailed>());
  });
}
