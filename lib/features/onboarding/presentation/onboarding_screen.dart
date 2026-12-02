import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:spacetrade/app/router/app_routes.dart';
import 'package:spacetrade/app/theme/app_colors.dart';
import 'package:spacetrade/app/theme/app_text_styles.dart';
import 'package:spacetrade/core/widgets/app_button.dart';
import 'package:spacetrade/features/onboarding/presentation/onboarding_slide.dart';
import 'package:spacetrade/features/onboarding/presentation/widgets/page_indicator.dart';

/// Three swipeable intro pages with "Get started" (signup) and "Login".
///
/// The current page index is short-lived UI state, so it lives in this
/// widget's State, not in a Riverpod provider.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  static const _topGap = 24.0;
  static const _indicatorGap = 16.0;
  static const _indicatorHeight = 6.0;
  static const _headingGap = 24.0;
  static const _maxContentWidth = 480.0;

  final _controller = PageController();
  int _page = 0;

  /// Fractional page while swiping (1.4 = 40% of the way from page 1 to 2).
  /// Falls back to the settled page before the PageView has laid out.
  double get _scrollPage {
    if (_controller.hasClients && _controller.position.haveDimensions) {
      return _controller.page ?? _page.toDouble();
    }
    return _page.toDouble();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: colors.bgBrandDeep,
        body: SafeArea(
          child: Center(
            // Keeps the layout phone-shaped on tablets and wide windows.
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: _maxContentWidth),
              child: Column(
                children: [
                  Expanded(
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final illustrationHeight =
                            (constraints.maxHeight * 0.5).clamp(160.0, 330.0);
                        return Stack(
                          children: [
                            PageView.builder(
                              controller: _controller,
                              itemCount: onboardingSlides.length,
                              onPageChanged: (i) => setState(() => _page = i),
                              // Crossfade instead of slide: the swipe still
                              // drives the PageView, but each page is shifted
                              // back to the centre and faded by how far it is
                              // from the current scroll position.
                              itemBuilder: (_, i) => AnimatedBuilder(
                                animation: _controller,
                                builder: (_, _) {
                                  final offset = _scrollPage - i;
                                  return Transform.translate(
                                    offset: Offset(
                                      offset * constraints.maxWidth,
                                      0,
                                    ),
                                    child: _SlideView(
                                      slide: onboardingSlides[i],
                                      illustrationHeight: illustrationHeight,
                                      visibility:
                                          (1 - offset.abs()).clamp(0.0, 1.0),
                                    ),
                                  );
                                },
                              ),
                            ),
                            // Fixed between illustration and heading, so it
                            // stays put while pages swipe underneath.
                            Positioned(
                              top: _topGap + illustrationHeight + _indicatorGap,
                              left: 0,
                              right: 0,
                              child: PageIndicator(
                                count: onboardingSlides.length,
                                current: _page,
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
                    child: Column(
                      children: [
                        AppButton(
                          label: 'Get started',
                          onPressed: () => context.push(AppRoutes.signup),
                        ),
                        const SizedBox(height: 16),
                        AppButton(
                          label: 'Login',
                          variant: AppButtonVariant.light,
                          onPressed: () => context.push(AppRoutes.login),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SlideView extends StatelessWidget {
  const _SlideView({
    required this.slide,
    required this.illustrationHeight,
    required this.visibility,
  });

  final OnboardingSlide slide;
  final double illustrationHeight;

  /// 1 = this slide is fully on screen, 0 = fully swiped away.
  final double visibility;

  /// The heading only shows in the last 60% of the fade, so two headings
  /// never overlap mid-swipe and the text settles just after the image.
  static const _headingCurve = Interval(0.4, 1, curve: Curves.easeOut);

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    const gapBelowIllustration = _OnboardingScreenState._indicatorGap +
        _OnboardingScreenState._indicatorHeight +
        _OnboardingScreenState._headingGap;

    return SingleChildScrollView(
      physics: const ClampingScrollPhysics(),
      child: Column(
        children: [
          const SizedBox(height: _OnboardingScreenState._topGap),
          Opacity(
            opacity: visibility,
            child: SizedBox(
              height: illustrationHeight,
              child: slide.isSvg
                  ? SvgPicture.asset(slide.asset, fit: BoxFit.contain)
                  : Image.asset(slide.asset, fit: BoxFit.contain),
            ),
          ),
          const SizedBox(height: gapBelowIllustration),
          Opacity(
            opacity: _headingCurve.transform(visibility),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                slide.title,
                textAlign: TextAlign.center,
                style: context.textStyles.h1Bold.copyWith(
                  color: colors.textOnBrandDeep,
                  fontSize: 48,
                  height: 1.2,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
