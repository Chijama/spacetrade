import 'package:flutter/material.dart';
import 'package:spacetrade/app/theme/app_colors.dart';

/// Dots under the onboarding illustration. The active page is a wider green pill.
class PageIndicator extends StatelessWidget {
  const PageIndicator({super.key, required this.count, required this.current});

  final int count;
  final int current;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 0; i < count; i++)
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOut,
            margin: const EdgeInsets.symmetric(horizontal: 2),
            width: i == current ? 20 : 6,
            height: 6,
            decoration: BoxDecoration(
              color: i == current ? colors.bgBrand : colors.textOnBrandDeep,
              borderRadius: BorderRadius.circular(3),
            ),
          ),
      ],
    );
  }
}
