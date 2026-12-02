import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:spacetrade/app/theme/app_colors.dart';
import 'package:spacetrade/app/theme/app_text_styles.dart';
import 'package:spacetrade/core/utils/currency.dart';

/// Flag artwork per currency. Lives in presentation so the [Currency] domain
/// type stays free of Flutter and asset paths.
///
/// Empty until the flag SVGs are exported from Figma into assets/svg/flags/.
/// Then add entries such as `Currency.ngn: Assets.svg.flags.ngn`.
const Map<Currency, String> _flagAssets = {};

/// A currency's flag, or a neutral box with its code while the artwork is
/// missing.
class CurrencyFlag extends StatelessWidget {
  const CurrencyFlag(
    this.currency, {
    super.key,
    this.width = 32,
    this.height = 22,
  });

  final Currency currency;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    final asset = _flagAssets[currency];
    return ClipRRect(
      borderRadius: BorderRadius.circular(3),
      child: SizedBox(
        width: width,
        height: height,
        child: asset != null
            ? SvgPicture.asset(asset, fit: BoxFit.cover)
            : ColoredBox(
                color: context.colors.bgDisabled,
                child: Center(
                  child: FittedBox(
                    child: Padding(
                      padding: const EdgeInsets.all(2),
                      child: Text(
                        currency.code,
                        style: context.textStyles.captionBold,
                      ),
                    ),
                  ),
                ),
              ),
      ),
    );
  }
}
