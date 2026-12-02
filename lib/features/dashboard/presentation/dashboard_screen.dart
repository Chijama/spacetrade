import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spacetrade/app/theme/app_text_styles.dart';
import 'package:spacetrade/core/widgets/coming_soon.dart';
import 'package:spacetrade/features/dashboard/domain/account_summary.dart';
import 'package:spacetrade/features/dashboard/presentation/dashboard_notifier.dart';
import 'package:spacetrade/features/dashboard/presentation/dashboard_state.dart';
import 'package:spacetrade/features/dashboard/presentation/selected_currency_notifier.dart';
import 'package:spacetrade/features/dashboard/presentation/widgets/balance_section.dart';
import 'package:spacetrade/features/dashboard/presentation/widgets/dashboard_header.dart';
import 'package:spacetrade/features/dashboard/presentation/widgets/kyc_banner.dart';
import 'package:spacetrade/features/dashboard/presentation/widgets/more_actions_sheet.dart';
import 'package:spacetrade/features/dashboard/presentation/widgets/quick_actions_row.dart';
import 'package:spacetrade/features/dashboard/presentation/widgets/transactions_section.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  /// Content stops growing past this width and centres on tablets/desktop.
  static const maxContentWidth = 560.0;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(dashboardProvider);

    return Scaffold(
      body: SafeArea(
        child: switch (state) {
          DashboardLoading() =>
            const Center(child: CircularProgressIndicator()),
          DashboardFailure(:final message) => _FailureView(message),
          DashboardSuccess(:final summary, :final isUpdating) =>
            _DashboardBody(summary: summary, isUpdating: isUpdating),
        },
      ),
    );
  }
}

class _DashboardBody extends ConsumerWidget {
  const _DashboardBody({required this.summary, required this.isUpdating});

  final AccountSummary summary;
  final bool isUpdating;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currency = ref.watch(selectedCurrencyProvider);
    final wallet = summary.walletFor(currency);
    final notifier = ref.read(dashboardProvider.notifier);

    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints:
            const BoxConstraints(maxWidth: DashboardScreen.maxContentWidth),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          children: [
            DashboardHeader(displayName: summary.displayName),
            const SizedBox(height: 24),
            BalanceSection(wallet: wallet),
            const SizedBox(height: 16),
            // Add Money is a demo top-up (no funding journey in scope).
            // TEMP: Send Money opens the transfer flow once it's built.
            QuickActionsRow(
              onAddMoney:
                  isUpdating ? null : () => notifier.simulateCredit(currency),
              onSendMoney: isUpdating || wallet.balanceMinor <= 0
                  ? null
                  : () => showComingSoon(
                        ScaffoldMessenger.of(context),
                        'Send Money',
                      ),
              onMore: () => showMoreActionsSheet(context),
            ),
            const SizedBox(height: 24),
            KycBanner(
              onTap: () =>
                  showComingSoon(ScaffoldMessenger.of(context), 'KYC'),
            ),
            const SizedBox(height: 24),
            TransactionsSection(wallet: wallet),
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
