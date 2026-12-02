import 'package:flutter/material.dart';
import 'package:spacetrade/app/theme/app_text_styles.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text('TapPay', style: context.textStyles.displayLarge),
      ),
    );
  }
}
