import 'package:flutter/material.dart';
import 'package:spacetrade/app/theme/app_text_styles.dart';

/// Page layout used by the flow screens in the design: back arrow, large
/// title, scrolling content, and an optional action pinned to the bottom.
/// Content is capped at [maxContentWidth] and centred on wide screens.
class AppPageScaffold extends StatelessWidget {
  const AppPageScaffold({
    super.key,
    required this.body,
    this.title,
    this.bottom,
  });

  static const maxContentWidth = 480.0;

  final String? title;
  final Widget body;

  /// Pinned below the content, e.g. the primary button.
  final Widget? bottom;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
      ),
      body: SafeArea(
        top: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: maxContentWidth),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (title case final title?)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                    child: Text(title, style: context.textStyles.h3Bold),
                  ),
                Expanded(child: body),
                if (bottom case final bottom?)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                    child: bottom,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
