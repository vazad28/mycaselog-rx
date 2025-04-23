import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:ui_package/ui_package.dart';

class FormBuilderSelectionField extends FormBuilderField<List<String>> {
  FormBuilderSelectionField({
    super.key,
    required BuildContext rootContext,
    required String name,
    required List<String> options,
    String label = '',
    bool isMultiSelect = false,
    List<String>? value,
    String footerTitle = '',
    Widget? footerAction,
    FormFieldValidator<List<String>>? validator,
    ValueChanged<List<String>>? onChanged,
    AutovalidateMode autovalidateMode = AutovalidateMode.disabled,
  }) : super(
          name: name,
          initialValue: value,
          validator: validator,
          autovalidateMode: autovalidateMode,
          builder: (FormFieldState<List<String>> field) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SelectionField(
                  rootContext,
                  label: label,
                  options: options,
                  value: field.value ?? [],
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
