import 'package:flutter/material.dart';
import 'package:spacetrade/app/theme/app_colors.dart';
import 'package:spacetrade/app/theme/app_text_styles.dart';

/// 3x4 number pad from the design: 1-9, then [bottomLeft] (empty by
/// default), 0 and backspace. Used by the amount and PIN screens.
class NumericKeypad extends StatelessWidget {
  const NumericKeypad({
    super.key,
    required this.onDigit,
    required this.onBackspace,
    this.bottomLeft,
    this.enabled = true,
  });

  static const backspaceTooltip = 'Delete';

  final ValueChanged<String> onDigit;
  final VoidCallback onBackspace;
  final Widget? bottomLeft;

  /// False ignores every key (e.g. while a request is in flight).
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    Widget digit(String d) => _Key(
          onTap: enabled ? () => onDigit(d) : null,
          child: Text(d, style: context.textStyles.subHeadingMedium),
        );

    const gap = SizedBox(width: 12, height: 12);
    Widget row(List<Widget> keys) => Row(
          children: [
            for (final (i, key) in keys.indexed) ...[
              if (i > 0) gap,
              Expanded(child: key),
            ],
          ],
        );

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        row([digit('1'), digit('2'), digit('3')]),
        gap,
        row([digit('4'), digit('5'), digit('6')]),
        gap,
        row([digit('7'), digit('8'), digit('9')]),
        gap,
        row([
          bottomLeft ?? const SizedBox(height: _Key.height),
          digit('0'),
          Tooltip(
            message: backspaceTooltip,
            child: _Key(
              onTap: enabled ? onBackspace : null,
              child: Icon(
                Icons.backspace_outlined,
                color: context.colors.iconPrimary,
              ),
            ),
          ),
        ]),
      ],
    );
  }
}

class _Key extends StatelessWidget {
  const _Key({required this.onTap, required this.child});

  static const height = 52.0;

  final VoidCallback? onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(8);
    // Keys sit on a card-coloured sheet, so they use the surface colour.
    return Material(
      color: context.colors.bgSurface,
      borderRadius: radius,
      child: InkWell(
        borderRadius: radius,
        onTap: onTap,
        child: SizedBox(height: height, child: Center(child: child)),
      ),
    );
  }
}
