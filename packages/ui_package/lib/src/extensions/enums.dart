import 'package:flutter/material.dart';
import 'package:recase/recase.dart';

extension EnumIterableX<T extends Enum> on Iterable<T> {
  T? byName(String name) {
    for (final e in this) {
      if (e.name == name) return e;
    }
    return null;
  }

  T? byIndex(int index) {
    if (index >= 0 && index < length) {
      return elementAt(index);
    }
    return null;
  }
}

extension EnumX<T extends Enum> on T {
  InputDecoration inputDecoration({bool showSuffix = false}) {
    return InputDecoration(
        labelText: this.name.titleCase,
        hintText: this.name.sentenceCase,
        suffixIcon: showSuffix ? Icon(Icons.unfold_more) : null);
  }
}
