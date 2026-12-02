import 'package:flutter/material.dart';
import 'package:spacetrade/app/theme/app_colors.dart';
import 'package:spacetrade/app/theme/app_text_styles.dart';

/// Four PIN boxes. Entered digits show as dots, the next box is
/// highlighted, empty ones show a dash as in the design.
class PinBoxes extends StatelessWidget {
  const PinBoxes({
    super.key,
    required this.filled,
    this.length = 4,
    this.hasError = false,
  });

  final int filled;
  final int length;
  final bool hasError;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 0; i < length; i++) ...[
          if (i > 0) const SizedBox(width: 12),
          Container(
            width: 56,
            height: 56,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: colors.bgSurface,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: hasError
                    ? colors.borderError
                    : i == filled
                        ? colors.borderFocus
                        : colors.borderDefault,
                width: i == filled || hasError ? 1.5 : 1,
              ),
            ),
            child: Text(
              i < filled ? '•' : '–',
              style: (i < filled ? textStyles.h3Bold : textStyles.body1Regular)
                  .copyWith(
                color: i < filled ? colors.textPrimary : colors.textDisabled,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
