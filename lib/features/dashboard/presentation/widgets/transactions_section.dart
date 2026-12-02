import 'package:flutter/material.dart';
import 'package:spacetrade/app/theme/app_colors.dart';
import 'package:spacetrade/app/theme/app_text_styles.dart';
import 'package:spacetrade/core/utils/money_formatter.dart';
import 'package:spacetrade/features/dashboard/domain/wallet.dart';
import 'package:spacetrade/features/transactions/domain/transaction.dart';

/// The selected wallet's recent activity, or the empty state.
class TransactionsSection extends StatelessWidget {
  const TransactionsSection({super.key, required this.wallet});

  static const emptyMessage = "You haven't performed any\ntransactions yet";

  final Wallet wallet;

  @override
  Widget build(BuildContext context) {
    final textStyles = context.textStyles;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Transactions', style: textStyles.body1Medium),
        const SizedBox(height: 16),
        if (wallet.lastTransaction case final transaction?)
          _TransactionTile(transaction: transaction)
        else
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 64),
            child: Center(
              child: Text(
                emptyMessage,
                textAlign: TextAlign.center,
                style: textStyles.body2Regular.copyWith(
                  color: context.colors.textSecondary,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _TransactionTile extends StatelessWidget {
  const _TransactionTile({required this.transaction});

  final Transaction transaction;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;
    final isCredit = transaction.amountMinor >= 0;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.bgCard,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: colors.borderDefault),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(transaction.title, style: textStyles.body2Medium),
                const SizedBox(height: 4),
                Text('Last transaction', style: textStyles.captionRegular),
              ],
            ),
          ),
          Text(
            formatMinor(transaction.amountMinor, transaction.currency),
            style: textStyles.body2Medium.copyWith(
              color: isCredit ? colors.textSuccess : colors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
