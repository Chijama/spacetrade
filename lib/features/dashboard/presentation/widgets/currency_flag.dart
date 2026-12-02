import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:spacetrade/core/utils/currency.dart';
import 'package:spacetrade/gen/assets.gen.dart';

/// Flag artwork for [currency]. Lives in presentation so the [Currency]
/// domain type stays free of Flutter and asset paths.
///
/// Exhaustive: adding a currency without a flag is a compile error.
String flagAsset(Currency currency) => switch (currency) {
      Currency.ngn => Assets.svg.flags.ngn,
      Currency.usd => Assets.svg.flags.usd,
      Currency.gbp => Assets.svg.flags.gbp,
      Currency.eur => Assets.svg.flags.eur,
      Currency.kes => Assets.svg.flags.kes,
    };

/// A currency's flag at the given size. The artwork is 44x30 with rounded
/// corners; the clip keeps corners round when scaled.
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
    return ClipRRect(
      borderRadius: BorderRadius.circular(3),
      child: SvgPicture.asset(
        flagAsset(currency),
        width: width,
        height: height,
        fit: BoxFit.cover,
        semanticsLabel: '${currency.displayName} flag',
      ),
    );
  }
}
