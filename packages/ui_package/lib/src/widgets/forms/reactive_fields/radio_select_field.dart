import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:recase/recase.dart';

import '../../../extensions/list_extensions.dart';
import '../../widgets.dart';

class ReactiveSingleSelectField extends ReactiveFormField<String, String> {
  ReactiveSingleSelectField({
    required String title,
    required InputDecoration decoration,
    required List<RadioSelectOption> items,
    Widget? footerTrailing,
    super.key,
    super.formControlName,
    super.formControl,
    super.validationMessages,
    super.showErrors,
    double disabledOpacity = 0.5,
  }) : super(
          builder: (field) {
            final isEmptyValue = field.value?.isEmpty ?? true;

            return IgnorePointer(
              ignoring: !field.control.enabled,
              child: Opacity(
                opacity: field.control.enabled ? 1 : disabledOpacity,
                child: GestureDetector(
                  onTap: () async {
                    field.control
                      ..focus()
                      ..updateValueAndValidity();

                    final value = field.control.value;
                    final selectedValue = value == null
                        ? null
                        : RadioSelectOption(value: value, title: value);

                    final newValue = await field.context.openRadioSelectModal(
                      options: items,
                      title: title,
                      value: selectedValue,
                      footerTrailing: footerTrailing,
                    );

                    if (newValue == null) return; //back button

                    /// does selected item exist in list
                    final exist = items
                        .map((e) => e.value)
                        .toList()
                        .containsStringIgnoreCase(newValue.trim());

                    /// we are allowing deselecting so we need to take that
                    /// into account
                    if (exist && newValue == value) {
                      if (exist) field.didChange(null);
                    } else {
                      field.didChange(newValue.trim());
                    }

                    field.control
                      ..unfocus()
                      ..updateValueAndValidity()
                      ..markAsTouched();
                  },
                  child: InputDecorator(
                    decoration: decoration.copyWith(
                      errorText: field.errorText,
                      enabled: field.control.enabled,
                      suffixIcon: const Icon(Icons.unfold_more),
                    ),
                    isEmpty: isEmptyValue,
                    child: Text(
                      field.value?.titleCase ?? '',
                      style: Theme.of(field.context).textTheme.titleMedium,
                    ),
                  ),
                ),
              ),
            );
          },
        );
}
