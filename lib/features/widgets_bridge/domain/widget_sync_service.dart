import 'package:spacetrade/features/dashboard/domain/wallet.dart';

/// Pushes the selected wallet to the home screen widget.
///
/// Implementations must never throw: a widget failure must not break the app.
abstract interface class WidgetSyncService {
  Future<void> sync(Wallet wallet);
}
