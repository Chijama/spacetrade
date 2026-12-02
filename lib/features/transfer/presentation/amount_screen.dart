import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spacetrade/core/widgets/app_page_scaffold.dart';
import 'package:spacetrade/features/transfer/presentation/transfer_flow_notifier.dart';

/// Placeholder until the amount step is built (next slice).
class AmountScreen extends ConsumerWidget {
  const AmountScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final draft = ref.watch(transferFlowProvider);
    return AppPageScaffold(
      title: 'Enter amount',
      body: Center(child: Text(draft?.recipient.fullName ?? '')),
    );
  }
}
