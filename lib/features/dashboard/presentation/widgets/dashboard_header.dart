import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spacetrade/app/theme/app_colors.dart';
import 'package:spacetrade/app/theme/app_text_styles.dart';
import 'package:spacetrade/features/dashboard/presentation/selected_currency_notifier.dart';
import 'package:spacetrade/features/dashboard/presentation/widgets/currency_flag.dart';
import 'package:spacetrade/features/dashboard/presentation/widgets/currency_picker_sheet.dart';

/// Avatar, greeting and the currency chip that opens the currency picker.
class DashboardHeader extends ConsumerWidget {
  const DashboardHeader({super.key, required this.displayName});

  final String displayName;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final textStyles = context.textStyles;
    final currency = ref.watch(selectedCurrencyProvider);

    return Row(
      children: [
        // TODO: swap for the avatar image once it is exported from Figma.
        CircleAvatar(
          radius: 18,
          backgroundColor: colors.bgSuccess,
          child: Text(
            displayName.isEmpty ? '?' : displayName[0].toUpperCase(),
            style: textStyles.body2Bold.copyWith(color: colors.textSuccess),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            'Hi, $displayName',
            style: textStyles.body2Medium,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        Tooltip(
          message: 'Change currency',
          child: Material(
            color: colors.bgCard,
            shape: const StadiumBorder(),
            child: InkWell(
              customBorder: const StadiumBorder(),
              onTap: () => showCurrencyPickerSheet(context),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 6, 8, 6),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CurrencyFlag(currency, width: 20, height: 14),
                    const SizedBox(width: 6),
                    Text(
                      currency.code,
                      style: textStyles.captionMedium.copyWith(
                        color: colors.textPrimary,
                      ),
                    ),
                    const SizedBox(width: 2),
                    Icon(
                      Icons.keyboard_arrow_down_rounded,
                      size: 20,
                      color: colors.iconSecondary,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
