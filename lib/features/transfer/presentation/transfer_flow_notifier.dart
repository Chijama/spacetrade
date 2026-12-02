import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spacetrade/features/transfer/domain/recipient.dart';

/// Everything collected across the transfer screens so far.
final class TransferDraft {
  const TransferDraft({required this.recipient, this.note});

  /// Always a looked-up recipient: a draft can't exist without one.
  final Recipient recipient;
  final String? note;
}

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

  void clear() => state = null;
}
