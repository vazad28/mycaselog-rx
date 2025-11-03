import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:recase/recase.dart';

import '../../dialogs.dart';

class MultiInputFields extends StatelessWidget {
  const MultiInputFields({
    required this.dialogModels,
    super.key,
  });

  final List<InputDialogModel> dialogModels;

  // /// Material input
  // Widget _materialInput(BuildContext context, InputDialogModel dialogModel) =>
  //     Material(
  //       child: TextField(
  //         maxLines: dialogModel.multiline ? null : 1,
  //         textCapitalization:
  //             dialogModel.textCapitalization ?? TextCapitalization.sentences,
  //         keyboardType: dialogModel.multiline
  //             ? TextInputType.multiline
  //             : TextInputType.text,
  //         autofocus: true,
  //         inputFormatters: dialogModel.inputFormatters,
  //         decoration: InputDecoration(
  //           isDense: true,
  //           filled: true,
  //           fillColor: Theme.of(context).colorScheme.surface,
  //           labelText: '',
  //           hintText: dialogModel.placeholderText,
  //         ),
  //       ),
  //     );

  // /// Cupertino input
  // Widget _cupertinoInput(BuildContext context, InputDialogModel dialogModel) =>
  //     Material(
  //       child: CupertinoTextField(
  //         maxLines: dialogModel.multiline ? null : 1,
  //         keyboardType: dialogModel.value.runtimeType == int
  //             ? TextInputType.number
  //             : dialogModel.multiline
  //                 ? TextInputType.multiline
  //                 : TextInputType.text,
  //         textCapitalization:
  //             dialogModel.textCapitalization ?? TextCapitalization.words,
  //         autofocus: true,
  //         enabled: dialogModel.enabled,
  //         inputFormatters: dialogModel.inputFormatters,
  //         obscureText: dialogModel.obscureText,
  //         placeholder: dialogModel.placeholderText,
  //         decoration: const BoxDecoration(),
  //       ),
  //     );

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 16,
      mainAxisSize: MainAxisSize.min,
      children: dialogModels.map((model) {
        return TextFormField(
          initialValue: model.value ?? '',
          maxLines: model.multiline ? null : 1,
          obscureText: model.obscureText,
          enabled: model.enabled,
          decoration: InputDecoration(
              isDense: true,
              labelText: model.label.titleCase,
              hintText: model.placeholderText,
              filled: true,
              floatingLabelBehavior: FloatingLabelBehavior.never,
              fillColor: Theme.of(context).colorScheme.surface,),
          textCapitalization:
              model.textCapitalization ?? TextCapitalization.sentences,
          inputFormatters: model.inputFormatters,
          keyboardType:
              model.multiline ? TextInputType.multiline : TextInputType.text,
          validator: model.validator,
          onSaved: (value) {
            model.value = value?.trim();
          },
        );
      }).toList(),
    );
  }
}
