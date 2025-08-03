import 'package:flutter/material.dart';

import 'extensions.dart';

extension InputDecorationsExt on BuildContext {
  InputDecoration inputDecorOutline({
    String? labelText,
    Icon? suffixIcon,
    String? suffixText,
    Widget? suffix,
    EdgeInsets? contentPadding,
    String? hintText,
    String? errorText,
    bool? enabled,
    FloatingLabelBehavior? labelBehavior = FloatingLabelBehavior.always,
  }) =>
      InputDecoration(
        isDense: true,
        labelText: labelText?.titleCase,
        hintText: (hintText ?? labelText) ?? '',
        suffixIcon: suffixIcon,
        suffixText: suffixText,
        suffix: suffix,
        errorText: errorText,
        enabled: enabled ?? true,
        contentPadding: contentPadding,
        floatingLabelBehavior: labelBehavior,
        suffixIconConstraints: const BoxConstraints.tightFor(width: 36),
      );

  InputDecoration inputDecorOutlineNoBorder({
    String? labelText,
    String? hintText,
  }) =>
      InputDecoration(
        isDense: true,
        labelText: labelText,
        hintText: hintText?.sentenceCase,
        border: const OutlineInputBorder(borderSide: BorderSide.none),
        enabledBorder: const OutlineInputBorder(borderSide: BorderSide.none),
      );
}
