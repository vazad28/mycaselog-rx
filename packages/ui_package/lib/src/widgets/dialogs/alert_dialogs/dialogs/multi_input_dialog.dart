import 'package:flutter/material.dart';
import 'package:l10n_package/l10n_package.dart';

import '../../../widgets.dart';
import '../domain/dialog_model.dart';
import '../widgets/multi_input_fields.dart';

class MultiInputDialog extends StatelessWidget {
  MultiInputDialog({
    required this.dialogModels,
    super.key,
    this.title,
    this.cancelActionText,
    this.defaultActionText,
    this.useRootNavigator = false,
  }) : assert(
          dialogModels.length <= 3,
          'More than 3 field break UI. use full screen',
        );

  final List<InputDialogModel> dialogModels;
  final String? title;
  final String? cancelActionText;
  final String? defaultActionText;
  final bool useRootNavigator;

  final _formKey = GlobalKey<FormState>();

  void _handleSubmit(BuildContext context) {
    if (_formKey.currentState?.validate() ?? false) {
      _formKey.currentState?.save();
      final valuesMap = dialogModels.fold<Map<String, dynamic>>(
        {},
        (previousValue, element) =>
            previousValue..[element.label] = element.value,
      );

      Navigator.of(context).pop(valuesMap);
    }
  }

  @override
  Widget build(BuildContext context) {
    final form = Form(
        key: _formKey, child: MultiInputFields(dialogModels: dialogModels),);

    return AlertDialog.adaptive(
      title: title != null ? Text(title!) : null,
      content: Material(color: Colors.transparent, child: form),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(cancelActionText ?? S.current.cancel),
        ),
        TextButton(
          onPressed: () => _handleSubmit(context),
          child: Text(defaultActionText ?? S.current.ok),
        ),
      ],
    );
  }

  // static Future<List<String>?> show(
  //   BuildContext context, {
  //   required List<InputDialogModel> dialogModels,
  //   String? title,
  //   String? cancelActionText,
  //   String? defaultActionText,
  //   bool useRootNavigator = false,
  // }) {
  //   return showDialog<List<String>?>(
  //     context: context,
  //     useRootNavigator: useRootNavigator,
  //     builder: (_) => MultiInputDialog(
  //       dialogModels: dialogModels,
  //       title: title,
  //       cancelActionText: cancelActionText,
  //       defaultActionText: defaultActionText,
  //       useRootNavigator: useRootNavigator,
  //     ),
  //   );
  // }
}
