import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spacetrade/app/theme/app_colors.dart';
import 'package:spacetrade/app/theme/app_text_styles.dart';
import 'package:spacetrade/app/theme/theme_mode_selector.dart';
import 'package:spacetrade/core/utils/money_formatter.dart';
import 'package:spacetrade/features/dashboard/presentation/dashboard_notifier.dart';
import 'package:spacetrade/features/dashboard/presentation/dashboard_state.dart';
import 'package:spacetrade/features/transactions/domain/transaction.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(dashboardProvider);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: switch (state) {
                DashboardLoading() =>
                  const Center(child: CircularProgressIndicator()),
                DashboardEmpty() => Center(
                    child: Text(
                      'No transactions yet',
                      style: context.textStyles.body1Regular,
                    ),
                  ),
                DashboardFailure(:final message) => _FailureView(message),
                DashboardSuccess(:final summary, :final isUpdating) => Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Balance', style: context.textStyles.captionMedium),
                        const SizedBox(height: 8),
                        Text(
                          formatMinor(summary.balanceMinor),
                          style: context.textStyles.h1Bold,
                        ),
                        const SizedBox(height: 24),
                        if (summary.lastTransaction case final transaction?)
                          _TransactionTile(transaction: transaction),
                        const Spacer(),
                        // TEMP: demo only, until the transfer feature exists.
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton(
                            onPressed: isUpdating
                                ? null
                                : () => ref
                                    .read(dashboardProvider.notifier)
                                    .simulateBalanceChange(),
                            child: Text(
                              isUpdating
                                  ? 'Updating...'
                                  : 'Simulate balance change (demo)',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
              },
            ),
            const Padding(
              padding: EdgeInsets.all(16),
              child: ThemeModeSelector(),
            ),
          ],
        ),
      ),
    );
  }
}

class _FailureView extends ConsumerWidget {
  const _FailureView(this.message);

  final String message;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(message, style: context.textStyles.body1Regular),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () => ref.read(dashboardProvider.notifier).refresh(),
            child: const Text('Retry'),
          ),
        ],
      ),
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
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.borderDefault),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(transaction.title, style: textStyles.body1Regular),
                const SizedBox(height: 4),
                Text('Last transaction', style: textStyles.captionMedium),
              ],
            ),
          ),
          Text(
            formatMinor(transaction.amountMinor),
            style: textStyles.body1Regular.copyWith(
              color: isCredit ? colors.textSuccess : colors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
