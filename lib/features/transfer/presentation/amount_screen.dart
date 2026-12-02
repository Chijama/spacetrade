import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spacetrade/app/theme/app_colors.dart';
import 'package:spacetrade/app/theme/app_text_styles.dart';
import 'package:spacetrade/core/utils/money_formatter.dart';
import 'package:spacetrade/core/widgets/app_button.dart';
import 'package:spacetrade/core/widgets/app_page_scaffold.dart';
import 'package:spacetrade/core/widgets/numeric_keypad.dart';
import 'package:spacetrade/features/dashboard/presentation/dashboard_notifier.dart';
import 'package:spacetrade/features/dashboard/presentation/dashboard_state.dart';
import 'package:spacetrade/features/dashboard/presentation/selected_currency_notifier.dart';
import 'package:spacetrade/features/transfer/domain/amount_input.dart';
import 'package:spacetrade/features/transfer/domain/fee_policy.dart';
import 'package:spacetrade/features/transfer/presentation/confirm_transfer_sheet.dart';
import 'package:spacetrade/features/transfer/presentation/transfer_flow_notifier.dart';
import 'package:spacetrade/features/transfer/presentation/widgets/transfer_header.dart';

/// Amount entry on a keypad, in the wallet currency picked on the dashboard.
/// Confirm stays disabled until the amount is valid (non-zero, and amount
/// plus fee within the balance).
class AmountScreen extends ConsumerStatefulWidget {
  const AmountScreen({super.key});

  @override
  ConsumerState<AmountScreen> createState() => _AmountScreenState();
}

class _AmountScreenState extends ConsumerState<AmountScreen> {
  /// Whole-unit digits as typed, e.g. "5000". Short-lived UI state.
  String _input = '';

  @override
  Widget build(BuildContext context) {
    final draft = ref.watch(transferFlowProvider);
    if (draft == null) return const SizedBox.shrink();

    final colors = context.colors;
    final textStyles = context.textStyles;
    final currency = ref.watch(selectedCurrencyProvider);
    final balanceMinor = switch (ref.watch(dashboardProvider)) {
      DashboardSuccess(:final summary) =>
        summary.walletFor(currency).balanceMinor,
      _ => 0,
    };

    final amountMinor = amountInputToMinor(_input);
    final feeMinor = transferFeeFor(amountMinor);
    final error = validateAmount(
      amountMinor: amountMinor,
      feeMinor: feeMinor,
      balanceMinor: balanceMinor,
    );

    final caption = switch (error) {
      AmountError.insufficientBalance => Text(
          'Amount plus ${formatMinor(feeMinor, currency)} fee is more than '
          'your ${formatMinor(balanceMinor, currency)} balance',
          textAlign: TextAlign.center,
          style: textStyles.captionMedium.copyWith(color: colors.textError),
        ),
      _ => Text(
          [
            'Balance: ${formatMinor(balanceMinor, currency)}',
            if (amountMinor > 0) 'Fee: ${formatMinor(feeMinor, currency)}',
          ].join('  ·  '),
          textAlign: TextAlign.center,
          style: textStyles.captionRegular,
        ),
    };

    return AppPageScaffold(
      // Shown as a sheet (see SheetPage), so it uses the card surface.
      backgroundColor: colors.bgCard,
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  TransferHeader(
                    badge: AccentBadge(child: Text(currency.symbol)),
                    title: 'Enter amount',
                    subtitle: Column(
                      children: [
                        Text(
                          draft.recipient.fullName,
                          style: textStyles.body1Bold.copyWith(
                            color: colors.textSecondary,
                          ),
                        ),
                        Text(
                          'TapTag - ${draft.recipient.handle}',
                          style: textStyles.body2Medium.copyWith(
                            color: colors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      formatMinor(amountMinor, currency),
                      style: textStyles.h3Bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  caption,
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: NumericKeypad(
              onDigit: (d) =>
                  setState(() => _input = appendAmountDigit(_input, d)),
              onBackspace: () =>
                  setState(() => _input = removeAmountDigit(_input)),
            ),
          ),
        ],
      ),
      bottom: AppButton(
        label: 'Confirm',
        onPressed: error != null
            ? null
            : () {
                final flow = ref.read(transferFlowProvider.notifier);
                flow.setAmount(amountMinor, currency);
                final request = ref.read(transferFlowProvider)?.request;
                if (request != null) showConfirmTransferSheet(context, request);
              },
      ),
    );
  }
}
