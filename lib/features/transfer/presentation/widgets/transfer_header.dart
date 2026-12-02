import 'package:flutter/material.dart';
import 'package:spacetrade/app/theme/app_colors.dart';
import 'package:spacetrade/app/theme/app_text_styles.dart';

/// Centred badge + title + subtitle at the top of the amount and PIN
/// screens.
class TransferHeader extends StatelessWidget {
  const TransferHeader({
    super.key,
    required this.badge,
    required this.title,
    this.subtitle,
  });

  final Widget badge;
  final String title;
  final Widget? subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        badge,
        const SizedBox(height: 16),
        Text(title, style: context.textStyles.h3Bold),
        if (subtitle case final subtitle?) ...[
          const SizedBox(height: 8),
          subtitle,
        ],
      ],
    );
  }
}

/// Round accent badge with a symbol or icon in the middle.
class AccentBadge extends StatelessWidget {
  const AccentBadge({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      width: 48,
      height: 48,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: colors.bgAccent, shape: BoxShape.circle),
      child: DefaultTextStyle.merge(
        style: context.textStyles.body1Bold.copyWith(
          color: colors.textOnAccent,
        ),
        child: IconTheme.merge(
          data: IconThemeData(color: colors.textOnAccent),
          child: child,
        ),
      ),
    );
  }
}
