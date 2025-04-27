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
  factory DialogModel.info(Widget content,
          [String? title,
          String? defaultActionText,
          String? cancelActionText]) =>
      DialogModel(
          title: title,
          content: content,
          defaultActionText: defaultActionText ?? S.current.ok,
          cancelActionText: cancelActionText ?? S.current.cancel);

  /// confirm dialog model
  factory DialogModel.confirm(Widget content,
          [String? title,
          String? defaultActionText,
          String? cancelActionText]) =>
      DialogModel(
          title: title,
          content: content,
          defaultActionText: defaultActionText ?? S.current.ok,
          cancelActionText: cancelActionText ?? S.current.cancel);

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
  InputDialogModel({
    required this.label,
    this.obscureText = false,
    this.value,
    this.placeholderText,
    this.textCapitalization,
    this.inputFormatters,
    this.multiline = false,
    this.validator,
  });

  final String label;
  final bool obscureText;
  String? value; // Mutable to support onSaved
  final String? placeholderText;
  final TextCapitalization? textCapitalization;
  final List<TextInputFormatter>? inputFormatters;
  final bool multiline;
  final String? Function(String?)? validator;
}

// class InputDialogModel {
//   final String label;
//   final bool obscureText;
//   final String? value;
//   final String? placeholderText;
//   final TextCapitalization? textCapitalization;
//   final List<TextInputFormatter>? inputFormatters;
//   final bool multiline;
//   final String? Function(String?)? validator;

//   const InputDialogModel({
//     required this.label,
//     this.obscureText = false,
//     this.value,
//     this.placeholderText,
//     this.textCapitalization,
//     this.inputFormatters,
//     this.multiline = false,
//     this.validator,
//   });
// }

// class MultiInputDialogModel {
//   const MultiInputDialogModel({
//     required this.title,
//     required this.fields, // List of initial values
//     this.textCapitalization,
//     this.cancelActionText,
//     this.defaultActionText,
//   });

//   final String? title;
//   final Map<String, String?> fields;
//   final TextCapitalization? textCapitalization;
//   final String? cancelActionText;
//   final String? defaultActionText;
// }
