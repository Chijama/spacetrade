import 'package:flutter/material.dart';
import 'package:spacetrade/app/theme/app_colors.dart';
import 'package:spacetrade/app/theme/app_text_styles.dart';
import 'package:spacetrade/features/transfer/domain/recipient.dart';

/// Circle with the recipient's initials (no photos in the mock data).
class RecipientAvatar extends StatelessWidget {
  const RecipientAvatar({super.key, required this.recipient, this.size = 40});

  final Recipient recipient;
  final double size;

  String get _initials => recipient.fullName
      .split(' ')
      .where((part) => part.isNotEmpty)
      .take(2)
      .map((part) => part[0].toUpperCase())
      .join();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: colors.bgSuccess, shape: BoxShape.circle),
      child: Text(
        _initials,
        style: context.textStyles.captionBold.copyWith(color: colors.textSuccess),
      ),
    );
  }
}
