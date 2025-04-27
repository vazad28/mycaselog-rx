import 'package:flutter/material.dart';
import 'package:recase/recase.dart';

import '../../dialogs.dart';

class MultiInputFields extends StatelessWidget {
  const MultiInputFields({
    super.key,
    required this.dialogModels,
  });

  final List<InputDialogModel> dialogModels;

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          spacing: 16,
          mainAxisSize: MainAxisSize.min,
          children: dialogModels.map((model) {
            return TextFormField(
              initialValue: model.value ?? '',
              maxLines: model.multiline ? null : 1,
              obscureText: model.obscureText,
              decoration: InputDecoration(
                isDense: true,
                //filled: true,
                labelText: model.label.titleCase,
                hintText: model.placeholderText,
              ),
              textCapitalization:
                  model.textCapitalization ?? TextCapitalization.sentences,
              inputFormatters: model.inputFormatters,
              keyboardType: model.multiline
                  ? TextInputType.multiline
                  : TextInputType.text,
              validator: model.validator,
              onSaved: (value) {
                model.value = value?.trim();
              },
            );
          }).toList(),
        ));
  }
}
