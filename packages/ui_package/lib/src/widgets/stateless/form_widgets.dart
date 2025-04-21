import 'package:flutter/material.dart';

class FormSaveButton extends StatelessWidget {
  const FormSaveButton({super.key, required this.onPressed, this.label});

  final VoidCallback onPressed;
  final String? label;

  @override
  Widget build(BuildContext context) {
    if (label != null) {
      return TextButton.icon(
        icon: const Icon(Icons.save_alt_outlined),
        label: Text(label!),
        onPressed: onPressed,
      );
    }

    return IconButton(
      icon: const Icon(Icons.save_alt_outlined),
      onPressed: onPressed,
    );
  }
}
