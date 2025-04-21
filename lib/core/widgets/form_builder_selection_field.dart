import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:ui_package/ui_package.dart';

class FormBuilderSelectionField extends FormBuilderField<List<String>> {
  FormBuilderSelectionField({
    super.key,
    required BuildContext rootContext,
    required String name,
    required List<SelectionOption> options,
    String label = '',
    bool isMultiSelect = false,
    List<String> initialValue = const [],
    String footerTitle = '',
    Widget? footerAction,
    FormFieldValidator<List<String>>? validator,
    ValueChanged<List<String>?>? onChanged,
    AutovalidateMode autovalidateMode = AutovalidateMode.disabled,
  }) : super(
          name: name,
          initialValue: initialValue,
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
                  selectedIds: field.value ?? [],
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
                    padding: const EdgeInsets.only(top: 8.0),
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
