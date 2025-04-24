import 'package:flutter/material.dart';

import 'bottom_action_sheet.dart';
import 'domain/sheet_model.dart';

extension BottomSheetExtensionX<T> on BuildContext {
  Future<T?> showDraggableBottomActionSheet<T>({
    required List<BottomSheetTileModel<T>> actions,
    String? title,
    String? subTitle,
    SheetLayoutType layout = SheetLayoutType.list,
  }) {
    return showModalBottomSheet<T?>(
      context: this,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.4,
          minChildSize: 0.25,
          maxChildSize: 0.9,
          builder: (_, controller) {
            return Material(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(24)),
              child: SingleChildScrollView(
                controller: controller,
                child: BottomActionSheet<T>(
                  title: title,
                  subTitle: subTitle,
                  actions: actions,
                  layout: layout,
                  onClose: () => Navigator.of(context).pop(),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
