import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:spacetrade/app/router/app_routes.dart';
import 'package:spacetrade/app/theme/app_colors.dart';
import 'package:spacetrade/app/theme/app_text_styles.dart';
import 'package:spacetrade/core/utils/money_formatter.dart';
import 'package:spacetrade/core/widgets/app_button.dart';
import 'package:spacetrade/features/transfer/domain/fee_policy.dart';
import 'package:spacetrade/features/transfer/domain/transfer.dart';

/// Summary before the PIN: recipient, TapTag, amount, fee and total debit.
/// The fee comes from the same policy the service charges with.
Future<void> showConfirmTransferSheet(
  BuildContext context,
  TransferRequest request,
) {
  final currency = request.currency;
  final fee = transferFeeFor(request.amountMinor);
  String money(int minor) => formatMinor(minor, currency);

  return showModalBottomSheet<void>(
    context: context,
    useSafeArea: true,
    isScrollControlled: true,
    builder: (sheetContext) {
      final textStyles = sheetContext.textStyles;
      return SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Confirm transfer', style: textStyles.body1Bold),
            const SizedBox(height: 16),
            _Row('Recipient', request.recipient.fullName),
            _Row('TapTag', request.recipient.handle),
            _Row('Amount', money(request.amountMinor)),
            _Row('Fee', money(fee)),
            if (request.note case final note?) _Row('Description', note),
            const Divider(height: 24),
            _Row(
              'Total debit',
              money(request.amountMinor + fee),
              emphasise: true,
            ),
            const SizedBox(height: 24),
            AppButton(
              label: 'Confirm & enter PIN',
              onPressed: () {
                Navigator.of(sheetContext).pop();
                // The screen under the sheet is still mounted.
                context.push(AppRoutes.sendPin);
              },
            ),
          ],
        ),
      );
    },
  );
}

class _Row extends StatelessWidget {
  const _Row(this.label, this.value, {this.emphasise = false});

  final String label;
  final String value;
  final bool emphasise;

  @override
  Widget build(BuildContext context) {
    final textStyles = context.textStyles;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: textStyles.body2Regular.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: emphasise ? textStyles.body1Bold : textStyles.body2Medium,
            ),
          ),
        ],
      ),
    );
  }
}
