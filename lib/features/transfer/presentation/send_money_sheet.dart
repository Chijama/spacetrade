import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:spacetrade/app/router/app_routes.dart';
import 'package:spacetrade/app/theme/app_text_styles.dart';
import 'package:spacetrade/core/widgets/action_tile.dart';
import 'package:spacetrade/core/widgets/coming_soon.dart';

/// "Send Money" options from the dashboard: to a TapPay user, or to a bank
/// (out of scope, so it says coming soon).
/// Tiles navigate with the caller's [context] (still mounted under the
/// sheet), not the sheet's own context, which is gone after pop.
Future<void> showSendMoneySheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    useSafeArea: true,
    builder: (sheetContext) {
      void close() => Navigator.of(sheetContext).pop();

      return SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Send Money', style: context.textStyles.body1Bold),
            const SizedBox(height: 16),
            ActionTile(
              icon: Icons.send_outlined,
              title: 'TapPay',
              subtitle: 'Send money to a TapPay user',
              onTap: () {
                close();
                context.push(AppRoutes.send);
              },
            ),
            const SizedBox(height: 12),
            ActionTile(
              icon: Icons.account_balance_outlined,
              title: 'Send to bank',
              subtitle: 'Send money to external account',
              onTap: () {
                close();
                showComingSoon(ScaffoldMessenger.of(context), 'Send to bank');
              },
            ),
          ],
        ),
      );
    },
  );
}
