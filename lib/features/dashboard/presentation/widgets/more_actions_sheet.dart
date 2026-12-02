import 'package:flutter/material.dart';
import 'package:spacetrade/core/widgets/action_tile.dart';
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
            ActionTile(
              icon: Icons.account_balance_wallet_outlined,
              title: 'Account details',
              subtitle: 'View your account informations',
              onTap: () => comingSoon('Account details'),
            ),
            const SizedBox(height: 12),
            ActionTile(
              icon: Icons.swap_vert,
              title: 'Swap Currencies',
              subtitle: 'Convert to another currency',
              onTap: () => comingSoon('Swap Currencies'),
            ),
            const SizedBox(height: 12),
            ActionTile(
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
