import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:spacetrade/app/router/app_routes.dart';
import 'package:spacetrade/app/theme/app_colors.dart';
import 'package:spacetrade/app/theme/app_text_styles.dart';
import 'package:spacetrade/core/utils/money_formatter.dart';
import 'package:spacetrade/core/widgets/result_view.dart';
import 'package:spacetrade/features/transfer/domain/transfer.dart';
import 'package:spacetrade/features/transfer/presentation/transfer_submit_notifier.dart';

/// Outcome of the transfer. Back is disabled: the only ways out are the
/// buttons, so a finished transfer can't be resubmitted by going back.
class TransferResultScreen extends ConsumerWidget {
  const TransferResultScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(transferSubmitProvider);

    // The draft isn't cleared here: that would reset this screen while it
    // animates out. Starting the next transfer resets the flow anyway.
    void backToHome() => context.go(AppRoutes.dashboard);

    return PopScope(
      canPop: false,
      child: Scaffold(
        body: switch (state) {
          SubmitSucceeded(:final receipt) => ResultView(
              kind: ResultKind.success,
              title: 'Transfer successful',
              message: 'You sent '
                  '${formatMinor(receipt.request.amountMinor, receipt.request.currency)}'
                  ' to ${receipt.request.recipient.fullName}',
              details: _ReceiptDetails(receipt),
              primaryLabel: 'Back to home',
              onPrimary: backToHome,
            ),
          SubmitFailed(:final message) => ResultView(
              kind: ResultKind.failure,
              title: 'Transfer failed',
              message: '$message\nNo money was moved.',
              primaryLabel: 'Try again',
              onPrimary: () {
                // Same request and idempotency key, back to the PIN.
                ref.read(transferSubmitProvider.notifier).reset();
                context.pushReplacement(AppRoutes.sendPin);
              },
              secondaryLabel: 'Back to home',
              onSecondary: backToHome,
            ),
          // Not reachable through the flow (the route redirects); kept so
          // the switch is exhaustive.
          _ => const SizedBox.shrink(),
        },
      ),
    );
  }
}

class _ReceiptDetails extends StatelessWidget {
  const _ReceiptDetails(this.receipt);

  static final _dateFormat = DateFormat('d MMM y, HH:mm');

  final TransferReceipt receipt;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final request = receipt.request;
    String money(int minor) => formatMinor(minor, request.currency);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.bgCard,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: colors.borderDefault),
      ),
      child: Column(
        children: [
          _Row('Reference', receipt.reference),
          _Row('Recipient', request.recipient.handle),
          _Row('Amount', money(request.amountMinor)),
          _Row('Fee', money(receipt.feeMinor)),
          _Row('Total debit', money(receipt.totalMinor)),
          _Row('Date', _dateFormat.format(receipt.createdAt)),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final textStyles = context.textStyles;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Text(
            label,
            style: textStyles.captionRegular,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: SelectableText(
              value,
              textAlign: TextAlign.end,
              style: textStyles.body2Medium,
            ),
          ),
        ],
      ),
    );
  }
}
