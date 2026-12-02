import 'package:flutter/material.dart';
import 'package:spacetrade/app/theme/app_colors.dart';
import 'package:spacetrade/app/theme/app_text_styles.dart';

/// Prompt to finish KYC. Deep brand surface in both themes, as in Figma.
class KycBanner extends StatelessWidget {
  const KycBanner({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;
    final foreground = colors.textOnBrandDeep;
    final radius = BorderRadius.circular(8);

    return Material(
      color: colors.bgBrandDeep,
      borderRadius: radius,
      child: InkWell(
        borderRadius: radius,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Complete your account setup',
                      style: textStyles.body2Bold.copyWith(color: foreground),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Make all transactions by completing your KYC',
                      style: textStyles.captionRegular.copyWith(
                        color: foreground.withValues(alpha: 0.75),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Icon(Icons.arrow_forward, color: foreground, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}
