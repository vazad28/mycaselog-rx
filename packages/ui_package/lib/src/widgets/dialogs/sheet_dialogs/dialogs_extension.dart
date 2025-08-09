import 'package:flutter/material.dart';

import 'dialogs/bottom_action_sheet.dart';

extension BottomSheetExtensionX on BuildContext {
  Future<T?> openDraggableBottomActionSheet<T>({
    required BottomActionSheet<T> actionSheet,
    Widget? trailingButton,
    double? initialChildSize,
  }) {
    return showModalBottomSheet<T?>(
      context: this,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: initialChildSize ?? 0.4,
          maxChildSize: 0.9,
          builder: (_, controller) {
            return Material(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(24)),
              child: SingleChildScrollView(
                controller: controller,
                child: actionSheet,
              ),
            );
          },
        );
      },
    );
  }

  Future<T?> openBottomActionSheet<T>({
    required BottomActionSheet<T> actionSheet,
  }) {
    final ctx = this;
    return showModalBottomSheet<T?>(
      context: ctx,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(kRadialReactionRadius),
          topRight: Radius.circular(kRadialReactionRadius),
        ),
      ),
      useRootNavigator: true,
      builder: (_) => Material(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        child: actionSheet,
      ),
    );
  }
}
