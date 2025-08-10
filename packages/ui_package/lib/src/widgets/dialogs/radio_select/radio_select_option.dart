import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

/// A model class used to represent a selectable item.
@immutable
class RadioSelectOption extends Equatable {
  // Make the class generic
  const RadioSelectOption({
    required this.value,
    this.title,
    this.subTitle,
    this.trailing,
    this.selectedOption = false,
    this.editable = false,
  });

  final String value; // Change the value type to T
  final String? title;
  final Widget? subTitle;
  final Widget? trailing;
  final bool selectedOption;
  final bool editable;

  RadioSelectOption copyWith({
    // Update copyWith to use the generic type
    String? value,
    String? title,
    Widget? subTitle,
    Widget? trailing,
    bool? selectedOption,
    bool? editable,
  }) {
    return RadioSelectOption(
      value: value ?? this.value,
      title: title ?? this.title,
      subTitle: subTitle ?? this.subTitle,
      trailing: trailing ?? this.trailing,
      selectedOption: selectedOption ?? this.selectedOption,
      editable: editable ?? this.editable,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is RadioSelectOption &&
      runtimeType == other.runtimeType &&
      other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  List<Object?> get props => [value];
}
