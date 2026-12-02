import 'package:flutter/material.dart';
import 'package:spacetrade/core/widgets/app_page_scaffold.dart';

/// Placeholder until the PIN step is built (next slice).
class PinScreen extends StatelessWidget {
  const PinScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppPageScaffold(
      title: 'Confirm PIN',
      body: SizedBox.shrink(),
    );
  }
}
