import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:ui_package/ui_package.dart';

class UnsavedFormPopScope extends StatelessWidget {
  const UnsavedFormPopScope({
    required this.form,
    required this.child,
    super.key,
  });

  final FormGroup form;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;

        if (!form.dirty) {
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
