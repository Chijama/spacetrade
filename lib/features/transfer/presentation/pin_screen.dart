import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:spacetrade/app/router/app_routes.dart';
import 'package:spacetrade/app/theme/app_colors.dart';
import 'package:spacetrade/app/theme/app_text_styles.dart';
import 'package:spacetrade/core/widgets/app_page_scaffold.dart';
import 'package:spacetrade/core/widgets/numeric_keypad.dart';
import 'package:spacetrade/features/transfer/presentation/transfer_submit_notifier.dart';
import 'package:spacetrade/features/transfer/presentation/widgets/pin_boxes.dart';
import 'package:spacetrade/features/transfer/presentation/widgets/transfer_header.dart';

/// Four-digit PIN that authorises the transfer. Submits on the 4th digit.
/// While the request is in flight the keypad and back button are disabled.
class PinScreen extends ConsumerStatefulWidget {
  const PinScreen({super.key});

  static const pinLength = 4;
  static const incorrectPinMessage = 'Incorrect PIN. Please try again.';

  @override
  ConsumerState<PinScreen> createState() => _PinScreenState();
}

class _PinScreenState extends ConsumerState<PinScreen>
    with SingleTickerProviderStateMixin {
  String _pin = '';
  bool _showError = false;

  late final AnimationController _shake = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 400),
  );

  @override
  void dispose() {
    _shake.dispose();
    super.dispose();
  }

  void _onDigit(String digit) {
    if (_pin.length >= PinScreen.pinLength) return;
    setState(() {
      _pin += digit;
      _showError = false;
    });
    if (_pin.length == PinScreen.pinLength) {
      ref.read(transferSubmitProvider.notifier).submit(_pin);
    }
  }

  void _onBackspace() {
    if (_pin.isEmpty) return;
    setState(() => _pin = _pin.substring(0, _pin.length - 1));
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;
    final state = ref.watch(transferSubmitProvider);
    final submitting = state is Submitting;

    ref.listen(transferSubmitProvider, (_, next) {
      switch (next) {
        case SubmitIncorrectPin():
          setState(() {
            _pin = '';
            _showError = true;
          });
          _shake.forward(from: 0);
        case SubmitSucceeded() || SubmitFailed():
          // Replace the PIN screen so Back can't return to it.
          context.pushReplacement(AppRoutes.sendResult);
        case SubmitIdle() || Submitting():
          break;
      }
    });

    return PopScope(
      canPop: !submitting,
      child: AppPageScaffold(
        // Shown as a sheet (see SheetPage), so it uses the card surface.
        backgroundColor: colors.bgCard,
        // Keypad pinned to the bottom (like the amount step); the header,
        // boxes and status fill the space above and scroll on short screens.
        body: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    TransferHeader(
                      badge: const AccentBadge(child: Icon(Icons.lock_outline)),
                      title: 'Confirm PIN',
                      subtitle: Text(
                        'Enter your PIN to authorize this\ntransaction',
                        textAlign: TextAlign.center,
                        style: textStyles.body2Regular.copyWith(
                          color: colors.textSecondary,
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),
                    AnimatedBuilder(
                      animation: _shake,
                      builder: (_, child) {
                        final t = _shake.value;
                        // Damped side-to-side wobble.
                        final dx = math.sin(t * math.pi * 6) * 10 * (1 - t);
                        return Transform.translate(
                          offset: Offset(dx, 0),
                          child: child,
                        );
                      },
                      child: PinBoxes(
                        filled: _pin.length,
                        hasError: _showError,
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 24,
                      child: submitting
                          ? Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const SizedBox.square(
                                  dimension: 14,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'Authorizing…',
                                  style: textStyles.captionRegular,
                                ),
                              ],
                            )
                          : _showError
                          ? Text(
                              PinScreen.incorrectPinMessage,
                              style: textStyles.captionMedium.copyWith(
                                color: colors.textError,
                              ),
                            )
                          : null,
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
              child: NumericKeypad(
                enabled: !submitting,
                onDigit: _onDigit,
                onBackspace: _onBackspace,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
