import 'package:flutter/material.dart';

import '../../../annotations/app_action.dart';
import '../../../extensions/extensions.dart';
import 'bottom_action_sheet.dart';
import 'domain/sheet_model.dart';

extension BottomSheetExtensionX on BuildContext {
  Future<T?> showDraggableBottomActionSheet<T>({
    required List<BottomSheetTileModel<T>> actions,
    String? title,
    String? subTitle,
    Widget? trailingButton,
    double? initialChildSize,
    SheetLayoutType layout = SheetLayoutType.list,
    EdgeInsetsGeometry? contentPadding,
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
                child: BottomActionSheet<T>(
                  title: title,
                  subTitle: subTitle,
                  actions: actions,
                  layout: layout,
                  trailingButton: trailingButton,
                  contentPadding: contentPadding,
                ),
              ),
            );
          },
        );
      },
    );
  }

  /// show bottom sheet
  Future<T?> openModalBottomSheet<T>({
    required Widget Function(BuildContext) builder,
    bool isDismissible = true,
    bool isScrollcontrolled = false,
    VoidCallback? onDone,
  }) async {
    final ctx = this;
    final theme = Theme.of(ctx);
    return showModalBottomSheet<T>(
      isDismissible: isDismissible,
      isScrollControlled: isScrollcontrolled,
      context: ctx,
      backgroundColor: theme.colorScheme.surface,
      useRootNavigator: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(kRadialReactionRadius),
          topRight: Radius.circular(kRadialReactionRadius),
        ),
      ),
      builder: (ctx) {
        return builder(ctx);
      },
    );
  }

  Future<AppAction?> openActionsBottomSheet(
    Iterable<AppAction> actions, {
    String? title,
    bool showIndicator = false,
    EdgeInsetsGeometry? contentPadding,
  }) {
    final ctx = this;

    return showModalBottomSheet<AppAction?>(
      context: ctx,
      //backgroundColor: ctx.colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(kRadialReactionRadius),
          topRight: Radius.circular(kRadialReactionRadius),
        ),
      ),
      useRootNavigator: true,
      builder: (_) => SafeArea(
        child: ListView.separated(
          shrinkWrap: true,
          padding: const EdgeInsets.only(top: 16),
          itemCount: actions.length,
          separatorBuilder: (context, index) => Divider(
            height: 1,
            indent: actions.first.leading == null ? 64 : 16,
          ),
          itemBuilder: (context, index) {
            final action = actions.elementAt(index);
            return ListTile(
              contentPadding: contentPadding,
              leading: action.leading,
              title: Text(action.title?.camelToTitleCase ?? 'No title'),
              subtitle: action.subTitle != null ? Text(action.subTitle!) : null,
              trailing: action.trailing,
              onTap: () => Navigator.of(context).pop(action),
            );
          },
        ),
      ),
    );
  }
}
