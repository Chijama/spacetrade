import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spacetrade/app/theme/app_colors.dart';
import 'package:spacetrade/app/theme/app_text_styles.dart';
import 'package:spacetrade/core/utils/currency.dart';
import 'package:spacetrade/features/dashboard/presentation/selected_currency_notifier.dart';
import 'package:spacetrade/features/dashboard/presentation/widgets/currency_flag.dart';

/// Opens the "Select Currency" sheet. Picking a row switches the wallet the
/// dashboard (and home widget) shows.
Future<void> showCurrencyPickerSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => const _CurrencyPickerSheet(),
  );
}

class _CurrencyPickerSheet extends ConsumerWidget {
  const _CurrencyPickerSheet();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(selectedCurrencyProvider);

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Select Currency', style: context.textStyles.body1Bold),
          const SizedBox(height: 24),
          for (final currency in Currency.values)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _CurrencyOption(
                currency: currency,
                isSelected: currency == selected,
                onTap: () {
                  ref.read(selectedCurrencyProvider.notifier).select(currency);
                  Navigator.of(context).pop();
                },
              ),
            ),
        ],
      ),
    );
  }
}

class _CurrencyOption extends StatelessWidget {
  const _CurrencyOption({
    required this.currency,
    required this.isSelected,
    required this.onTap,
  });

  final Currency currency;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8),
      side: BorderSide(
        color: isSelected ? colors.borderSelected : colors.borderDefault,
      ),
    );

    return Semantics(
      selected: isSelected,
      button: true,
      child: Material(
        color: isSelected ? colors.bgSelected : colors.bgCard,
        shape: shape,
        child: InkWell(
          customBorder: shape,
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
            child: Row(
              children: [
                CurrencyFlag(currency),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    '${currency.displayName} (${currency.code})',
                    style: context.textStyles.body2Medium,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
