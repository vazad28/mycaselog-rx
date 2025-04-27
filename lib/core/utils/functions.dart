import 'package:flutter/material.dart';

Future<bool> onUnsavedFormPagePop(
  BuildContext context,
) async {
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
