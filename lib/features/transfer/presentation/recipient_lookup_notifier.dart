import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spacetrade/features/transfer/data/transfer_providers.dart';
import 'package:spacetrade/features/transfer/domain/recipient.dart';

/// What the TapTag field currently resolves to.
sealed class RecipientLookupState {
  const RecipientLookupState();
}

/// Nothing typed yet.
final class LookupIdle extends RecipientLookupState {
  const LookupIdle();
}

final class LookupSearching extends RecipientLookupState {
  const LookupSearching(this.tapTag);
  final String tapTag;
}

final class LookupFound extends RecipientLookupState {
  const LookupFound(this.recipient);
  final Recipient recipient;
}

final class LookupNotFound extends RecipientLookupState {
  const LookupNotFound(this.tapTag);
  final String tapTag;
}

/// The directory couldn't be reached.
final class LookupFailed extends RecipientLookupState {
  const LookupFailed(this.tapTag);
  final String tapTag;
}

/// Pause after the last keystroke before looking up. A provider so tests
/// can set it to zero.
final lookupDebounceProvider = Provider<Duration>(
  (ref) => const Duration(milliseconds: 500),
);

/// Auto-disposed: leaving the form resets the lookup.
final recipientLookupProvider =
    NotifierProvider.autoDispose<RecipientLookupNotifier, RecipientLookupState>(
  RecipientLookupNotifier.new,
);

class RecipientLookupNotifier extends Notifier<RecipientLookupState> {
  Timer? _debounce;

  /// Bumped on every change, so an older lookup that finishes late is
  /// ignored instead of overwriting the newer one.
  int _generation = 0;

  @override
  RecipientLookupState build() {
    ref.onDispose(() => _debounce?.cancel());
    return const LookupIdle();
  }

  /// Call on every edit of the TapTag field. [immediate] skips the debounce
  /// (used when the field is pre-filled).
  void onChanged(String input, {bool immediate = false}) {
    _debounce?.cancel();
    final generation = ++_generation;
    final tag = normalizeTapTag(input);
    if (tag.isEmpty) {
      state = const LookupIdle();
      return;
    }

    state = LookupSearching(tag);
    final delay = immediate ? Duration.zero : ref.read(lookupDebounceProvider);
    _debounce = Timer(delay, () => _lookup(tag, generation));
  }

  Future<void> _lookup(String tag, int generation) async {
    try {
      final recipient =
          await ref.read(recipientDirectoryProvider).lookup(tag);
      if (!ref.mounted || generation != _generation) return;
      state = recipient == null ? LookupNotFound(tag) : LookupFound(recipient);
    } catch (_) {
      if (!ref.mounted || generation != _generation) return;
      state = LookupFailed(tag);
    }
  }
}
