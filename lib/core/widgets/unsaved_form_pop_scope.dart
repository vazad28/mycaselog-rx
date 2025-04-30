import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:ui_package/ui_package.dart';

class UnsavedFormPopScope extends StatelessWidget {
  const UnsavedFormPopScope({
    required this.forms,
    required this.child,
    super.key,
  });

  final List<FormGroup> forms;
  final Widget child;

  bool get isAnyFormDirty => forms.any((form) => form.dirty);

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;

        if (!isAnyFormDirty) {
          if (context.mounted) Navigator.of(context).pop(result);
          return;
        }

        final shouldPop = await context.showUnsavedChangesDialog();
        if (shouldPop && context.mounted) Navigator.of(context).pop(result);
      },
      child: child,
    );
  }
}
