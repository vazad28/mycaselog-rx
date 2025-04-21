import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

Future<bool> onPopInvokedWithResult(
  BuildContext context,
  GlobalKey<FormBuilderState> formKey,
) async {
  final isDirty = formKey.currentState?.isDirty ?? false;
  if (!isDirty) return true;

  final shouldLeave = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('Discard changes?'),
      content: const Text(
          'You have unsaved changes. Are you sure you want to leave?'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () => Navigator.pop(context, true),
          child: const Text('Discard'),
        ),
      ],
    ),
  );
  return shouldLeave ?? false;
}
