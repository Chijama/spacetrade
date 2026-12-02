import 'package:spacetrade/gen/assets.gen.dart';

/// Content for one onboarding page. Static copy, so plain constants are enough.
class OnboardingSlide {
  const OnboardingSlide({required this.asset, required this.title});

  final String asset;
  final String title;

  bool get isSvg => asset.endsWith('.svg');
}

/// Line breaks match the Figma frames.
final onboardingSlides = [
  OnboardingSlide(
    asset: Assets.png.onboardingWorldwide.path,
    title: 'Not just\nlocally, it’s\nworldwide',
  ),
  OnboardingSlide(
    asset: Assets.png.onboardingCards.path,
    title: 'Custom\ncards, spend\nwith no limits',
  ),
  OnboardingSlide(
    asset: Assets.png.onboardingSend.path,
    title: 'Send,\nreceive and\nswap money',
  ),
];
