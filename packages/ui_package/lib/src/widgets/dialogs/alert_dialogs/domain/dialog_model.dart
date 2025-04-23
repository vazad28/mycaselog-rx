import 'package:l10n_package/l10n_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

enum DialogType { alert, snackbar, banner }

class DialogModel {
  final Widget content;
  final String? title;
  final String? cancelActionText;
  final String? defaultActionText;

  const DialogModel({
    required this.content,
    this.title,
    this.cancelActionText,
    this.defaultActionText,
  });

  /// info dialog model
  factory DialogModel.info(Widget content, [String? title]) => DialogModel(
        title: title,
        content: content,
        defaultActionText: S.current.ok,
      );

  /// confirm dialog model
  factory DialogModel.confirm(Widget content, [String? title]) => DialogModel(
        title: title,
        content: content,
        defaultActionText: S.current.yes,
        cancelActionText: S.current.cancel,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DialogModel &&
          runtimeType == other.runtimeType &&
          content == other.content &&
          title == other.title &&
          cancelActionText == other.cancelActionText &&
          defaultActionText == other.defaultActionText;

  @override
  int get hashCode =>
      content.hashCode ^
      title.hashCode ^
      cancelActionText.hashCode ^
      defaultActionText.hashCode;
}

class InputDialogModel {
  final String? title;
  final String? cancelActionText;
  final String? defaultActionText;
  final bool obscureText;
  final String? value;
  final String? placeholderText;
  final TextCapitalization? textCapitalization;
  final List<TextInputFormatter>? inputFormatters;
  final bool multiline;

  const InputDialogModel({
    this.title,
    this.cancelActionText,
    this.defaultActionText,
    this.obscureText = false,
    this.value,
    this.placeholderText,
    this.textCapitalization,
    this.inputFormatters,
    this.multiline = false,
  });
}
