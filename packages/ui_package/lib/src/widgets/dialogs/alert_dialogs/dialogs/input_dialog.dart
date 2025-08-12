import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:l10n_package/l10n_package.dart';

import '../domain/dialog_model.dart';
import '../widgets/adaptive_action.dart';

/// Input Dialog
class InputDialogWidget extends StatefulWidget {
  const InputDialogWidget({
    required this.dialogModel,
    super.key,
    this.title,
    this.cancelActionText,
    this.defaultActionText,
  });

  final String? title;
  final String? cancelActionText;
  final String? defaultActionText;
  final InputDialogModel dialogModel;

  @override
  // ignore: library_private_types_in_public_api
  _InputDialogWidgetState createState() => _InputDialogWidgetState();
}

class _InputDialogWidgetState extends State<InputDialogWidget> {
  late TextEditingController _controller;
  late InputDialogModel dialogModel;

  @override
  void initState() {
    dialogModel = widget.dialogModel;

    if (widget.dialogModel.value != null) {
      _controller = TextEditingController(text: widget.dialogModel.value);
    } else {
      _controller = TextEditingController();
    }

    super.initState();
  }

  /// Material input
  Widget get _materialInput => Material(
        child: TextField(
          maxLines: dialogModel.multiline ? null : 1,
          textCapitalization:
              dialogModel.textCapitalization ?? TextCapitalization.sentences,
          keyboardType: dialogModel.multiline
              ? TextInputType.multiline
              : TextInputType.text,
          controller: _controller,
          autofocus: true,
          inputFormatters: dialogModel.inputFormatters,
          decoration: InputDecoration(
            isDense: true,
            filled: true,
            fillColor: Theme.of(context).colorScheme.surface,
            labelText: '',
            hintText: dialogModel.placeholderText,
          ),
        ),
      );

  /// Cupertino input
  Widget get _cupertinoInput => Material(
        child: CupertinoTextField(
          maxLines: dialogModel.multiline ? null : 1,
          keyboardType: dialogModel.value.runtimeType == int
              ? TextInputType.number
              : dialogModel.multiline
                  ? TextInputType.multiline
                  : TextInputType.text,
          textCapitalization:
              dialogModel.textCapitalization ?? TextCapitalization.words,
          controller: _controller,
          autofocus: true,
          enabled: dialogModel.enabled,
          inputFormatters: dialogModel.inputFormatters,
          obscureText: dialogModel.obscureText,
          placeholder: dialogModel.placeholderText,
          decoration: const BoxDecoration(),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return AlertDialog.adaptive(
      title: widget.title != null ? Text(widget.title!) : null,
      content: (kIsWeb || !Platform.isIOS) ? _materialInput : _cupertinoInput,
      actions: <Widget>[
        adaptiveAction(
          context: context,
          onPressed: () => Navigator.pop(context),
          child: Text(widget.cancelActionText ?? S.current.cancel),
        ),
        adaptiveAction(
          context: context,
          onPressed: () => Navigator.of(context).pop(_controller.text),
          child: Text(widget.defaultActionText ?? S.current.ok),
        ),
      ],
    );
  }
}
