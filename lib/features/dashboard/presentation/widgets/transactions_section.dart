import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:spacetrade/app/theme/app_colors.dart';
import 'package:spacetrade/app/theme/app_text_styles.dart';
import 'package:spacetrade/core/utils/money_formatter.dart';
import 'package:spacetrade/features/dashboard/domain/wallet.dart';
import 'package:spacetrade/features/transactions/domain/transaction.dart';

/// The selected wallet's history, newest first, or the empty state.
///
/// Shows every transaction: there's no separate history screen, so a cap
/// would hide older ones with nowhere to see them.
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
        if (wallet.hasTransactions)
          for (final (i, transaction) in wallet.transactions.indexed) ...[
            if (i > 0) const SizedBox(height: 8),
            _TransactionTile(transaction: transaction),
          ]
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

  static final _dateFormat = DateFormat('d MMM y, HH:mm');

  final Transaction transaction;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;
    final isCredit = transaction.amountMinor >= 0;
    final note = transaction.note;
    final subtitle = note != null && note.isNotEmpty
        ? note
        : _dateFormat.format(transaction.createdAt);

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
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textStyles.captionRegular,
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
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
