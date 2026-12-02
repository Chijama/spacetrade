import 'package:flutter/material.dart';
import 'package:spacetrade/app/theme/app_colors.dart';
import 'package:spacetrade/app/theme/app_text_styles.dart';
import 'package:spacetrade/core/widgets/app_button.dart';

enum ResultKind { success, failure }

/// Reusable success / failure screen body: icon, title, message, optional
/// details, and one or two actions at the bottom.
class ResultView extends StatelessWidget {
  const ResultView({
    super.key,
    required this.kind,
    required this.title,
    required this.message,
    required this.primaryLabel,
    required this.onPrimary,
    this.details,
    this.secondaryLabel,
    this.onSecondary,
  });

  static const maxContentWidth = 480.0;

  final ResultKind kind;
  final String title;
  final String message;
  final Widget? details;
  final String primaryLabel;
  final VoidCallback onPrimary;
  final String? secondaryLabel;
  final VoidCallback? onSecondary;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;
    final (iconBg, iconFg, icon) = switch (kind) {
      ResultKind.success => (colors.bgSuccess, colors.textSuccess, Icons.check),
      ResultKind.failure => (colors.bgError, colors.textError, Icons.close),
    };

    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: maxContentWidth),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 48, 20, 24),
                  child: Column(
                    children: [
                      Container(
                        width: 72,
                        height: 72,
                        decoration: BoxDecoration(
                          color: iconBg,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(icon, size: 36, color: iconFg),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        title,
                        textAlign: TextAlign.center,
                        style: textStyles.h3Bold,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        message,
                        textAlign: TextAlign.center,
                        style: textStyles.body2Regular.copyWith(
                          color: colors.textSecondary,
                        ),
                      ),
                      if (details case final details?) ...[
                        const SizedBox(height: 24),
                        details,
                      ],
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                child: Column(
                  children: [
                    AppButton(label: primaryLabel, onPressed: onPrimary),
                    if (secondaryLabel case final label?) ...[
                      const SizedBox(height: 12),
                      TextButton(onPressed: onSecondary, child: Text(label)),
                    ],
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
