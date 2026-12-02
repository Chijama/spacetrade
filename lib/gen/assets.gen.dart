// dart format width=80

/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: deprecated_member_use,directives_ordering,implicit_dynamic_list_literal,unnecessary_import

import 'package:flutter/widgets.dart';

class $AssetsPngGen {
  const $AssetsPngGen();

  /// File path: assets/png/.gitkeep
  String get aGitkeep => 'assets/png/.gitkeep';

  /// File path: assets/png/onboarding_cards.png
  AssetGenImage get onboardingCards =>
      const AssetGenImage('assets/png/onboarding_cards.png');

  /// File path: assets/png/onboarding_send.png
  AssetGenImage get onboardingSend =>
      const AssetGenImage('assets/png/onboarding_send.png');

  /// File path: assets/png/onboarding_worldwide.png
  AssetGenImage get onboardingWorldwide =>
      const AssetGenImage('assets/png/onboarding_worldwide.png');

  /// List of all assets
  List<dynamic> get values => [
    aGitkeep,
    onboardingCards,
    onboardingSend,
    onboardingWorldwide,
  ];
}

class $AssetsSvgGen {
  const $AssetsSvgGen();

  /// File path: assets/svg/.gitkeep
  String get aGitkeep => 'assets/svg/.gitkeep';

  /// Directory path: assets/svg/flags
  $AssetsSvgFlagsGen get flags => const $AssetsSvgFlagsGen();

  /// List of all assets
  List<String> get values => [aGitkeep];
}

class $AssetsSvgFlagsGen {
  const $AssetsSvgFlagsGen();

  /// File path: assets/svg/flags/eur.svg
  String get eur => 'assets/svg/flags/eur.svg';

  /// File path: assets/svg/flags/gbp.svg
  String get gbp => 'assets/svg/flags/gbp.svg';

  /// File path: assets/svg/flags/kes.svg
  String get kes => 'assets/svg/flags/kes.svg';

  /// File path: assets/svg/flags/ngn.svg
  String get ngn => 'assets/svg/flags/ngn.svg';

  /// File path: assets/svg/flags/usd.svg
  String get usd => 'assets/svg/flags/usd.svg';

  /// List of all assets
  List<String> get values => [eur, gbp, kes, ngn, usd];
}

abstract final class Assets {
  static const $AssetsPngGen png = $AssetsPngGen();
  static const $AssetsSvgGen svg = $AssetsSvgGen();
}

class AssetGenImage {
  const AssetGenImage(
    this._assetName, {
    this.size,
    this.flavors = const {},
    this.animation,
  });

  final String _assetName;

  final Size? size;
  final Set<String> flavors;
  final AssetGenImageAnimation? animation;

  Image image({
    Key? key,
    AssetBundle? bundle,
    ImageFrameBuilder? frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? scale,
    double? width,
    double? height,
    Color? color,
    Animation<double>? opacity,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = true,
    bool isAntiAlias = false,
    String? package,
    FilterQuality filterQuality = FilterQuality.medium,
    int? cacheWidth,
    int? cacheHeight,
  }) {
    return Image.asset(
      _assetName,
      key: key,
      bundle: bundle,
      frameBuilder: frameBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      scale: scale,
      width: width,
      height: height,
      color: color,
      opacity: opacity,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      package: package,
      filterQuality: filterQuality,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
    );
  }

  ImageProvider provider({AssetBundle? bundle, String? package}) {
    return AssetImage(_assetName, bundle: bundle, package: package);
  }

  String get path => _assetName;

  String get keyName => _assetName;
}

class AssetGenImageAnimation {
  const AssetGenImageAnimation({
    required this.isAnimation,
    required this.duration,
    required this.frames,
  });

  final bool isAnimation;
  final Duration duration;
  final int frames;
}
