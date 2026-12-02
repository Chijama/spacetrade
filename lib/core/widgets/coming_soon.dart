import 'package:flutter/material.dart';

/// Placeholder feedback for actions whose feature isn't built yet.
///
/// Takes the messenger rather than a context so callers can grab it before
/// closing a sheet (the sheet's context is gone after `pop`).
void showComingSoon(ScaffoldMessengerState messenger, String feature) {
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text('$feature is coming soon')));
}
