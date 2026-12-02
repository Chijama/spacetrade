import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spacetrade/app/theme/app_colors.dart';
import 'package:spacetrade/app/theme/app_text_styles.dart';
import 'package:spacetrade/core/utils/money_formatter.dart';
import 'package:spacetrade/features/dashboard/domain/wallet.dart';
import 'package:spacetrade/features/dashboard/presentation/selected_currency_notifier.dart';

/// "Account Balance" label, the amount (or a mask) and the hide/show toggle.
class BalanceSection extends ConsumerWidget {
  const BalanceSection({super.key, required this.wallet});

  final Wallet wallet;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textStyles = context.textStyles;
    final isVisible = ref.watch(balanceVisibleProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Account Balance', style: textStyles.captionRegular),
        const SizedBox(height: 4),
        Row(
          children: [
            Flexible(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(
                  isVisible
                      ? formatMinor(wallet.balanceMinor, wallet.currency)
                      : '${wallet.currency.symbol} ••••••',
                  style: textStyles.h3Bold,
                ),
              ),
            ),
            IconButton(
              tooltip: isVisible ? 'Hide balance' : 'Show balance',
              onPressed: () => ref.read(balanceVisibleProvider.notifier).toggle(),
              icon: Icon(
                isVisible
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                size: 20,
                color: context.colors.iconPrimary,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
