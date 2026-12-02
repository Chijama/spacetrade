import 'package:flutter/material.dart';

/// A go_router page shown as a full-height modal bottom sheet, as the
/// design does for the amount and PIN steps. Being a route (not an
/// imperative `showModalBottomSheet`) keeps redirects, push/replace and
/// the back button working the same as for normal pages.
class SheetPage<T> extends Page<T> {
  const SheetPage({required this.child, super.key});

  final Widget child;

  @override
  Route<T> createRoute(BuildContext context) => ModalBottomSheetRoute<T>(
        settings: this,
        builder: (_) => child,
        isScrollControlled: true,
        useSafeArea: true,
        showDragHandle: false,
        // Steps are left with the back arrow, not a drag, so an in-flight
        // PIN submission can't be swiped away.
        enableDrag: false,
        clipBehavior: Clip.antiAlias,
      );
}
