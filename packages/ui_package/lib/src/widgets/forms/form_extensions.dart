// ignore_for_file: unnecessary_this

import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:recase/recase.dart';

import '../../extensions/input_decorations.dart';
import '../stateless/app_spacing.dart';

extension ListFormControlExtension<T> on FormControl<List<T>> {
  void addSafe(T item) {
    value = <T>[...(value ?? []), item];
    this.markAsDirty();
  }

  void removeSafe(T item) {
    value = <T>[...(value ?? [])]..remove(item);
    this.markAsDirty();
  }

  void replaceSafe(T oldItem, T newItem) {
    final list = <T>[...(value ?? [])];
    final index = list.indexOf(oldItem);
    if (index != -1) list[index] = newItem;
    value = list;
    this.markAsDirty();
  }
}

extension FormPropsEnumX<T extends Enum> on T {
  InputDecoration inputDecor(BuildContext context, {bool showSuffix = false}) {
    return context.inputDecorOutline(
      labelText: this.name.titleCase,
      hintText: this.name.sentenceCase,
      suffixIcon: showSuffix ? const Icon(Icons.unfold_more) : null,
    );
  }

  InputDecoration inputDecorDropdown(BuildContext context) {
    return context.inputDecorOutline(
      labelText: this.name.titleCase,
      hintText: this.name.sentenceCase,
      contentPadding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.lg,
        4,
        AppSpacing.lg,
      ),
    );
  }
}
