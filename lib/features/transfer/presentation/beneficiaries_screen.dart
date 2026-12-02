import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:spacetrade/app/router/app_routes.dart';
import 'package:spacetrade/app/theme/app_colors.dart';
import 'package:spacetrade/app/theme/app_text_styles.dart';
import 'package:spacetrade/core/widgets/app_page_scaffold.dart';
import 'package:spacetrade/features/transfer/domain/recipient.dart';
import 'package:spacetrade/features/transfer/presentation/beneficiaries_provider.dart';
import 'package:spacetrade/features/transfer/presentation/widgets/recipient_avatar.dart';

/// First transfer step: pick a saved beneficiary or start a new TapTag.
class BeneficiariesScreen extends ConsumerStatefulWidget {
  const BeneficiariesScreen({super.key});

  @override
  ConsumerState<BeneficiariesScreen> createState() =>
      _BeneficiariesScreenState();
}

class _BeneficiariesScreenState extends ConsumerState<BeneficiariesScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;
    final beneficiaries = ref.watch(beneficiariesProvider);

    return AppPageScaffold(
      title: 'Send Money',
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
        children: [
          TextField(
            onChanged: (value) => setState(() => _query = value),
            style: textStyles.body2Regular,
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: 'Search beneficiaries',
              prefixIcon: Icon(Icons.search, color: colors.iconSecondary),
            ),
          ),
          const SizedBox(height: 16),
          _NewAccountRow(onTap: () => context.push(AppRoutes.sendRecipient)),
          const SizedBox(height: 16),
          switch (beneficiaries) {
            AsyncData(:final value) => _BeneficiaryList(
                recipients: [
                  for (final r in value)
                    if (matchesQuery(r, _query)) r,
                ],
                query: _query,
              ),
            AsyncError() => _Message(
                "Couldn't load beneficiaries.",
                action: TextButton(
                  onPressed: () => ref.invalidate(beneficiariesProvider),
                  child: const Text('Retry'),
                ),
              ),
            _ => const Padding(
                padding: EdgeInsets.symmetric(vertical: 32),
                child: Center(child: CircularProgressIndicator()),
              ),
          },
        ],
      ),
    );
  }
}

class _NewAccountRow extends StatelessWidget {
  const _NewAccountRow({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: colors.bgCard,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.add, color: colors.iconPrimary),
            ),
            const SizedBox(width: 16),
            Text('New account', style: context.textStyles.body2Medium),
          ],
        ),
      ),
    );
  }
}

class _BeneficiaryList extends StatelessWidget {
  const _BeneficiaryList({required this.recipients, required this.query});

  final List<Recipient> recipients;
  final String query;

  @override
  Widget build(BuildContext context) {
    if (recipients.isEmpty) {
      return _Message('No beneficiaries match "${query.trim()}"');
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Beneficiaries', style: context.textStyles.captionMedium),
        const SizedBox(height: 8),
        for (final recipient in recipients)
          InkWell(
            borderRadius: BorderRadius.circular(8),
            onTap: () => context.push(
              Uri(
                path: AppRoutes.sendRecipient,
                queryParameters: {'tag': recipient.tapTag},
              ).toString(),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Row(
                children: [
                  RecipientAvatar(recipient: recipient),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          recipient.fullName,
                          style: context.textStyles.body2Medium,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          recipient.handle,
                          style: context.textStyles.captionRegular,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _Message extends StatelessWidget {
  const _Message(this.text, {this.action});

  final String text;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 32),
      child: Column(
        children: [
          Text(
            text,
            textAlign: TextAlign.center,
            style: context.textStyles.body2Regular.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
          ?action,
        ],
      ),
    );
  }
}
