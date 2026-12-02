import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:spacetrade/app/router/app_routes.dart';
import 'package:spacetrade/app/theme/app_colors.dart';
import 'package:spacetrade/app/theme/app_text_styles.dart';
import 'package:spacetrade/features/onboarding/presentation/onboarding_slide.dart';

/// Brand splash. Shows for [minDuration] while the onboarding illustrations
/// load into cache, so the first swipe doesn't stutter.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  static const minDuration = Duration(milliseconds: 3000);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _start();
  }

  Future<void> _start() async {
    await Future.wait([
      Future<void>.delayed(SplashScreen.minDuration),
      // Capped so a stalled load can never hold the user on the splash;
      // anything not cached by then loads on demand.
      _precacheIllustrations().timeout(
        SplashScreen.minDuration,
        onTimeout: () {},
      ),
    ]);
    if (!mounted) return;
    context.go(AppRoutes.onboarding);
  }

  Future<void> _precacheIllustrations() async {
    try {
      await Future.wait([
        for (final slide in onboardingSlides)
          if (slide.isSvg)
            _precacheSvg(slide.asset)
          else
            precacheImage(AssetImage(slide.asset), context),
      ]);
    } catch (_) {
      // Precache is only an optimisation; images still load on demand.
    }
  }

  Future<void> _precacheSvg(String asset) {
    final loader = SvgAssetLoader(asset);
    return svg.cache.putIfAbsent(
      loader.cacheKey(null),
      () => loader.loadBytes(null),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: colors.bgBrand,
        body: Center(
          child: Text(
            'tappay.',
            style: context.textStyles.h2Bold.copyWith(
              color: colors.textOnBrand,
            ),
          ),
        ),
      ),
    );
  }
}
