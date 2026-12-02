import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spacetrade/core/utils/currency.dart';
import 'package:spacetrade/features/transfer/domain/recipient.dart';
import 'package:spacetrade/features/transfer/domain/transfer.dart';
import 'package:uuid/uuid.dart';

/// Everything collected across the transfer screens so far.
final class TransferDraft {
  const TransferDraft({required this.recipient, this.note, this.request});

  /// Always a looked-up recipient: a draft can't exist without one.
  final Recipient recipient;
  final String? note;

  /// Set once the amount is confirmed; what the PIN step will send.
  final TransferRequest? request;
}

/// Makes idempotency keys. A provider so tests can make them predictable.
final idempotencyKeyFactoryProvider = Provider<String Function()>(
  (ref) => const Uuid().v4,
);

/// The transfer in progress, shared by the flow's screens. Null when no
/// transfer has been started. Kept alive between screens; [start] resets it.
final transferFlowProvider =
    NotifierProvider<TransferFlowNotifier, TransferDraft?>(
  TransferFlowNotifier.new,
);

class TransferFlowNotifier extends Notifier<TransferDraft?> {
  @override
  TransferDraft? build() => null;

  /// Begins a new transfer to a recipient the directory confirmed.
  void start(Recipient recipient, {String? note}) {
    final trimmed = note?.trim();
    state = TransferDraft(
      recipient: recipient,
      note: trimmed == null || trimmed.isEmpty ? null : trimmed,
    );
  }

  /// Fixes the amount and builds the request the PIN step will send.
  ///
  /// The idempotency key is made here and kept while the amount stays the
  /// same, so reopening the confirm sheet or retrying after a failure reuses
  /// it. A different amount is a different transfer, so it gets a new key.
  void setAmount(int amountMinor, Currency currency) {
    final draft = state;
    if (draft == null) return;

    final previous = draft.request;
    if (previous != null &&
        previous.amountMinor == amountMinor &&
        previous.currency == currency) {
      return;
    }

    state = TransferDraft(
      recipient: draft.recipient,
      note: draft.note,
      request: TransferRequest(
        idempotencyKey: ref.read(idempotencyKeyFactoryProvider)(),
        recipient: draft.recipient,
        amountMinor: amountMinor,
        currency: currency,
        note: draft.note,
      ),
    );
  }

  void clear() => state = null;
}
