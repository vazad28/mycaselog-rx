import 'package:flutter/material.dart';

class FormSaveButton extends StatelessWidget {
  const FormSaveButton({required this.onPressed, super.key, this.label});

  final VoidCallback onPressed;
  final String? label;

  @override
  Widget build(BuildContext context) {
    const saveIcon = Icon(Icons.cloud_upload);
    if (label != null) {
      return TextButton.icon(
        icon: saveIcon,
        label: Text(label!),
        onPressed: onPressed,
      );
    }

    return IconButton(
      icon: saveIcon,
      onPressed: onPressed,
    );
  }
}
