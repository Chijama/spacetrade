import 'package:flutter/material.dart';
import 'package:spacetrade/app/theme/app_colors.dart';
import 'package:spacetrade/app/theme/app_text_styles.dart';

/// Add Money, Send Money and the "more" button. A null callback disables
/// that action.
class QuickActionsRow extends StatelessWidget {
  const QuickActionsRow({
    super.key,
    required this.onAddMoney,
    required this.onSendMoney,
    required this.onMore,
  });

  final VoidCallback? onAddMoney;
  final VoidCallback? onSendMoney;
  final VoidCallback onMore;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        _QuickAction(label: 'Add Money', icon: Icons.add, onTap: onAddMoney),
        _QuickAction(
          label: 'Send Money',
          icon: Icons.send_outlined,
          onTap: onSendMoney,
        ),
        _QuickAction(
          icon: Icons.more_horiz,
          tooltip: 'More actions',
          onTap: onMore,
        ),
      ],
    );
  }
}

class _QuickAction extends StatelessWidget {
  const _QuickAction({
    required this.icon,
    required this.onTap,
    this.label,
    this.tooltip,
  });

  final IconData icon;
  final VoidCallback? onTap;
  final String? label;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final enabled = onTap != null;
    final foreground = enabled ? colors.textPrimary : colors.textDisabled;
    final radius = BorderRadius.circular(8);

    final button = Material(
      color: colors.bgCard,
      borderRadius: radius,
      child: InkWell(
        borderRadius: radius,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (label case final label?) ...[
                Text(
                  label,
                  style: context.textStyles.captionMedium.copyWith(
                    color: foreground,
                  ),
                ),
                const SizedBox(width: 6),
              ],
              Icon(icon, size: 18, color: foreground),
            ],
          ),
        ),
      ),
    );

    return tooltip == null ? button : Tooltip(message: tooltip, child: button);
  }
}
