import 'package:flutter/material.dart';
import 'package:spacetrade/app/theme/app_colors.dart';
import 'package:spacetrade/app/theme/app_text_styles.dart';

enum AppButtonVariant {
  /// Brand green with dark text. The main call to action.
  primary,

  /// White with dark text. Used on deep brand surfaces.
  light,
}

/// Full-width pill button used across the app.
///
/// [isLoading] shows a spinner and blocks taps, so a submit can't fire twice.
/// A null [onPressed] renders the disabled style.
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.isLoading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final bool isLoading;

  static const double height = 48;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final (background, foreground) = switch (variant) {
      AppButtonVariant.primary => (colors.bgBrand, colors.textOnBrand),
      AppButtonVariant.light => (colors.bgLight, colors.textOnLight),
    };

    return SizedBox(
      width: double.infinity,
      height: height,
      child: FilledButton(
        onPressed: isLoading ? null : onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: background,
          foregroundColor: foreground,
          // While loading, keep the normal look; only a null onPressed greys out.
          disabledBackgroundColor: isLoading ? background : colors.bgDisabled,
          disabledForegroundColor: isLoading ? foreground : colors.textDisabled,
          shape: const StadiumBorder(),
          textStyle: context.textStyles.body2Medium,
          elevation: 0,
        ),
        child: isLoading
            ? SizedBox.square(
                dimension: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: foreground,
                ),
              )
            : Text(label),
      ),
    );
  }
}
