import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spacetrade/features/dashboard/presentation/dashboard_notifier.dart';
import 'package:spacetrade/features/transfer/data/transfer_providers.dart';
import 'package:spacetrade/features/transfer/domain/transfer.dart';
import 'package:spacetrade/features/transfer/domain/transfer_exception.dart';
import 'package:spacetrade/features/transfer/presentation/transfer_flow_notifier.dart';

/// Where the PIN submission is. Sealed so the screens handle every case.
sealed class TransferSubmitState {
  const TransferSubmitState();
}

final class SubmitIdle extends TransferSubmitState {
  const SubmitIdle();
}

/// A request is in flight. Further submits are ignored.
final class Submitting extends TransferSubmitState {
  const Submitting();
}

/// Wrong PIN: stay on the PIN screen and let the user try again.
final class SubmitIncorrectPin extends TransferSubmitState {
  const SubmitIncorrectPin();
}

final class SubmitSucceeded extends TransferSubmitState {
  const SubmitSucceeded(this.receipt);
  final TransferReceipt receipt;
}

/// Refused for a reason a new PIN won't fix. No money moved.
final class SubmitFailed extends TransferSubmitState {
  const SubmitFailed(this.message);
  final String message;
}

/// Shared by the PIN and result screens, so it isn't auto-disposed between
/// them. Resets itself when the transfer request changes.
final transferSubmitProvider =
    NotifierProvider<TransferSubmitNotifier, TransferSubmitState>(
  TransferSubmitNotifier.new,
);

class TransferSubmitNotifier extends Notifier<TransferSubmitState> {
  @override
  TransferSubmitState build() {
    // A new request (new transfer or new amount) starts from idle.
    ref.watch(
      transferFlowProvider.select((draft) => draft?.request?.idempotencyKey),
    );
    return const SubmitIdle();
  }

  Future<void> submit(String pin) async {
    // First guard against duplicates: taps while in flight do nothing.
    // (The service's idempotency key is the second.)
    if (state is Submitting) return;
    final request = ref.read(transferFlowProvider)?.request;
    if (request == null) return;

    state = const Submitting();
    try {
      final result =
          await ref.read(transferRepositoryProvider).send(request, pin: pin);
      if (!ref.mounted) return;
      // Balance, history and the home widget update together.
      ref.read(dashboardProvider.notifier).applySummary(result.summary);
      state = SubmitSucceeded(result.receipt);
    } on IncorrectPin {
      if (!ref.mounted) return;
      state = const SubmitIncorrectPin();
    } on TransferException catch (error) {
      if (!ref.mounted) return;
      state = SubmitFailed(switch (error) {
        InsufficientFunds() =>
          'Your balance is too low for this amount plus the fee.',
        RecipientUnavailable() =>
          "${request.recipient.handle} can't receive money right now.",
        InvalidTransfer() =>
          "This transfer isn't valid. Check the amount and try again.",
        IncorrectPin() => 'Incorrect PIN.',
      });
    } catch (_) {
      if (!ref.mounted) return;
      state = const SubmitFailed('Something went wrong. Please try again.');
    }
  }

  /// Back to idle, e.g. before retrying from the result screen.
  void reset() => state = const SubmitIdle();
}
