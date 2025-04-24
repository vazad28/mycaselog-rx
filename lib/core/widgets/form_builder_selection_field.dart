import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:ui_package/ui_package.dart';

import '../app_vars.dart';

class FormBuilderSelectionField extends FormBuilderField<List<String>> {
  FormBuilderSelectionField({
    required super.name,
    required List<String> options,
    super.key,
    super.validator,
    String label = '',
    bool isMultiSelect = false,
    List<String>? value,
    String footerTitle = '',
    Widget? footerAction,
    ValueChanged<List<String>>? onChanged,
    AutovalidateMode super.autovalidateMode = AutovalidateMode.disabled,
  }) : super(
          initialValue: value,
          builder: (FormFieldState<List<String>> field) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SelectionField(
                  context: AppVars.rootContext,
                  label: label,
                  options: options,
                  value: field.value,
                  isMultiSelect: isMultiSelect,
                  footerTitle: footerTitle,
                  footerAction: footerAction,
                  onChanged: (value) {
                    field.didChange(value);
                    if (onChanged != null) onChanged(value);
                  },
                ),
                if (field.hasError)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      field.errorText ?? '',
                      style: TextStyle(
                        color: Theme.of(field.context).colorScheme.error,
                        fontSize: 12,
                      ),
                    ),
                  ),
              ],
            );
          },
        );
}

class SelectionField extends StatelessWidget {
  const SelectionField({
    required this.context,
    required this.label,
    required this.options,
    required this.onChanged,
    super.key,
    this.value,
    this.isMultiSelect = false,
    this.footerTitle = '',
    this.footerAction,
  }) : _rootContext = context;

  final BuildContext context;
  final String label;
  final List<String>? value;
  final List<String> options;
  final bool isMultiSelect;
  final ValueChanged<List<String>> onChanged;
  final String footerTitle;
  final Widget? footerAction;

  final BuildContext _rootContext;

  List<String> get selected =>
      value?.map((e) => e.trim()).where((e) => e.isNotEmpty).toList() ?? [];

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {},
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
