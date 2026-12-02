import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:spacetrade/app/router/app_routes.dart';
import 'package:spacetrade/app/theme/app_colors.dart';
import 'package:spacetrade/app/theme/app_text_styles.dart';
import 'package:spacetrade/core/widgets/app_button.dart';
import 'package:spacetrade/core/widgets/app_page_scaffold.dart';
import 'package:spacetrade/core/widgets/app_text_field.dart';
import 'package:spacetrade/core/widgets/coming_soon.dart';
import 'package:spacetrade/features/transfer/presentation/recipient_lookup_notifier.dart';
import 'package:spacetrade/features/transfer/presentation/transfer_flow_notifier.dart';

/// TapTag + description. The TapTag is looked up as the user types; the
/// button only enables once it resolves to a real user, so a transfer can't
/// start without a valid recipient.
class RecipientFormScreen extends ConsumerStatefulWidget {
  const RecipientFormScreen({super.key, this.initialTapTag});

  /// Pre-fills the field when coming from a beneficiary.
  final String? initialTapTag;

  @override
  ConsumerState<RecipientFormScreen> createState() =>
      _RecipientFormScreenState();
}

class _RecipientFormScreenState extends ConsumerState<RecipientFormScreen> {
  final _tapTag = TextEditingController();
  final _note = TextEditingController();

  @override
  void initState() {
    super.initState();
    final initial = widget.initialTapTag;
    if (initial != null && initial.isNotEmpty) {
      _tapTag.text = '@$initial';
      // Providers can't change while the tree is building, so look up
      // right after the first frame.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        ref
            .read(recipientLookupProvider.notifier)
            .onChanged(_tapTag.text, immediate: true);
      });
    }
  }

  @override
  void dispose() {
    _tapTag.dispose();
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lookup = ref.watch(recipientLookupProvider);
    final found = switch (lookup) {
      LookupFound(:final recipient) => recipient,
      _ => null,
    };

    return AppPageScaffold(
      title: 'Send Money',
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
        children: [
          AppTextField(
            label: 'TapTag',
            hint: '@johndoe',
            controller: _tapTag,
            autocorrect: false,
            enableSuggestions: false,
            textInputAction: TextInputAction.next,
            onChanged: ref.read(recipientLookupProvider.notifier).onChanged,
          ),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerRight,
            child: _AccountNameLine(lookup),
          ),
          const SizedBox(height: 16),
          AppTextField(
            label: 'Description',
            hint: 'Add a short note',
            controller: _note,
            textInputAction: TextInputAction.done,
          ),
        ],
      ),
      bottom: AppButton(
        label: 'Send money',
        onPressed: found == null
            ? null
            : () {
                ref
                    .read(transferFlowProvider.notifier)
                    .start(found, note: _note.text);
                context.push(AppRoutes.sendAmount);
              },
      ),
    );
  }
}

/// The right-aligned line under the TapTag field: Figma's "Account name".
class _AccountNameLine extends StatelessWidget {
  const _AccountNameLine(this.lookup);

  final RecipientLookupState lookup;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;

    return switch (lookup) {
      LookupIdle() => Text(
          'Account name',
          style: textStyles.captionMedium.copyWith(color: colors.textDisabled),
        ),
      LookupSearching() => Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox.square(
              dimension: 12,
              child: CircularProgressIndicator(strokeWidth: 1.5),
            ),
            const SizedBox(width: 8),
            Text('Checking TapTag…', style: textStyles.captionRegular),
          ],
        ),
      LookupFound(:final recipient) => Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.check_circle, size: 16, color: colors.textSuccess),
            const SizedBox(width: 6),
            Text(
              recipient.fullName,
              style: textStyles.body2Medium.copyWith(color: colors.textSuccess),
            ),
          ],
        ),
      LookupNotFound(:final tapTag) => Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: Text(
                "Couldn't find @$tapTag",
                style: textStyles.captionMedium.copyWith(
                  color: colors.textError,
                ),
              ),
            ),
            TextButton(
              onPressed: () => showComingSoon(
                ScaffoldMessenger.of(context),
                'Inviting friends',
              ),
              child: const Text('Invite'),
            ),
          ],
        ),
      LookupFailed() => Text(
          "Couldn't check this TapTag. Try again.",
          style: textStyles.captionMedium.copyWith(color: colors.textError),
        ),
    };
  }
}
