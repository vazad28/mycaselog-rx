import 'package:flutter/material.dart';
import 'package:l10n_package/l10n_package.dart';

import '../alert_dialogs.dart';
import '../domain/dialog_model.dart';

class ConfirmDialogWidget extends StatelessWidget {
  const ConfirmDialogWidget({required this.dialogModel, super.key});

  final DialogModel dialogModel;

  @override
  Widget build(BuildContext context) {
    return AlertDialog.adaptive(
      title: dialogModel.title != null ? Text(dialogModel.title!) : null,
      content: dialogModel.content,
      actions: <Widget>[
        adaptiveAction(
          context: context,
          onPressed: () => Navigator.pop(context, false),
          child: Text(dialogModel.cancelActionText ?? S.current.cancel),
        ),
        adaptiveAction(
          context: context,
          onPressed: () => Navigator.pop(context, true),
          child: Text(dialogModel.defaultActionText ?? S.current.ok),
        ),
      ],
    );
  }
}
