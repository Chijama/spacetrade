import 'package:flutter/material.dart';
import 'package:spacetrade/app/theme/app_colors.dart';
import 'package:spacetrade/app/theme/app_text_styles.dart';
import 'package:spacetrade/core/widgets/coming_soon.dart';

/// Opens the "more quick actions" sheet. None of the actions exist yet, so
/// each closes the sheet and says so.
Future<void> showMoreActionsSheet(BuildContext context) {
  // Grab the messenger now: the sheet's own context is gone after pop.
  final messenger = ScaffoldMessenger.of(context);

  return showModalBottomSheet<void>(
    context: context,
    useSafeArea: true,
    builder: (sheetContext) {
      void comingSoon(String feature) {
        Navigator.of(sheetContext).pop();
        showComingSoon(messenger, feature);
      }

      return SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        child: Column(
          children: [
            _ActionTile(
              icon: Icons.account_balance_wallet_outlined,
              title: 'Account details',
              subtitle: 'View your account informations',
              onTap: () => comingSoon('Account details'),
            ),
            const SizedBox(height: 12),
            _ActionTile(
              icon: Icons.swap_vert,
              title: 'Swap Currencies',
              subtitle: 'Convert to another currency',
              onTap: () => comingSoon('Swap Currencies'),
            ),
            const SizedBox(height: 12),
            _ActionTile(
              icon: Icons.receipt_long_outlined,
              title: 'Account Statement',
              subtitle: 'Generate a statement of your transactions',
              onTap: () => comingSoon('Account Statement'),
            ),
          ],
        ),
      );
    },
  );
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;
    final radius = BorderRadius.circular(8);

    return Material(
      color: colors.bgSurface,
      borderRadius: radius,
      child: InkWell(
        borderRadius: radius,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Icon(icon, color: colors.iconPrimary),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: textStyles.body2Medium),
                    const SizedBox(height: 2),
                    Text(subtitle, style: textStyles.captionRegular),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
