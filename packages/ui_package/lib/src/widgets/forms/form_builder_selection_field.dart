import 'package:flutter/material.dart';

import '../widgets.dart';

class SelectionField extends StatelessWidget {
  const SelectionField({
    required this.context,
    required this.label,
    required this.options,
    required this.onChanged,
    super.key,
    this.value,
    this.isMultiSelect = false,
    this.title = '',
    this.titleAction,
  }) : _rootContext = context;

  final BuildContext context;
  final String label;
  final List<String>? value;
  final List<String> options;
  final bool isMultiSelect;
  final ValueChanged<List<String>?> onChanged;
  final String title;
  final Widget? titleAction;

  final BuildContext _rootContext;

  List<RadioSelectOption>? get selectedOptionsList => value
      ?.map((e) => e.trim())
      .where((e) => e.isNotEmpty)
      .map((e) => RadioSelectOption(value: e))
      .toList();

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (isMultiSelect) {
          _rootContext
              .openMultiSelectModal(
                options:
                    options.map((e) => RadioSelectOption(value: e)).toList(),
                value: selectedOptionsList,
                title: title,
                titleAction: titleAction,
              )
              .then((result) => onChanged(result));
        } else {
          _rootContext
              .openRadioSelectModal(
                options:
                    options.map((e) => RadioSelectOption(value: e)).toList(),
                value: (selectedOptionsList?.isNotEmpty ?? false)
                    ? selectedOptionsList!.first
                    : null,
                title: title,
                titleAction: titleAction,
              )
              .then((result) => onChanged(result == null ? null : [result]));
        }
      },
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
          suffixIconConstraints: BoxConstraints.tight(const Size(36, 24)),
          suffixIcon: const Icon(Icons.unfold_more),
        ),
        child: Text(
          (value?.isEmpty ?? true) ? 'Select...' : value!.join(','),
          style: TextStyle(
            color: (value?.isEmpty ?? true)
                ? Theme.of(context).hintColor
                : Theme.of(context).textTheme.bodyMedium?.color,
          ),
        ),
      ),
    );
  }
}
