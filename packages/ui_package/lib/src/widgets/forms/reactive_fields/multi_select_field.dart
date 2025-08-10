import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';

import '../../../extensions/string_extensions.dart';
import '../../widgets.dart';

class ReactiveMultiSelectField
    extends ReactiveFormField<List<String>?, List<String>?> {
  ReactiveMultiSelectField({
    required String title,
    required InputDecoration decoration,
    required List<String> items,
    super.key,
    super.formControlName,
    super.formControl,
    super.validationMessages,
    super.showErrors,
    Widget? trailing,
    double disabledOpacity = 0.5,
  }) : super(
          builder: (field) {
            final isEmptyValue = field.value?.isEmpty ?? true;

            final selectedItems = field.value
                    ?.map((e) => items.firstWhereOrNull((item) => item == e))
                    .whereType<String>()
                    .toList() ??
                [];

            return IgnorePointer(
              ignoring: !field.control.enabled,
              child: Opacity(
                opacity: field.control.enabled ? 1 : disabledOpacity,
                child: GestureDetector(
                  onTap: () async {
                    field.control
                      ..focus()
                      ..updateValueAndValidity();

                    final options = items
                        .map(
                          (item) => RadioSelectOption(
                            value: item,
                            title: item.titleCase,
                          ),
                        )
                        .toList();

                    final newSelection =
                        await field.context.openAnimationModal<List<String>?>(
                      RadioSelectModal(
                        options: options,
                        title: title,
                        trailing: trailing,
                        isMultiSelect: true,
                        selectedOption: selectedItems,
                      ),
                    );

                    if (newSelection != null) {
                      field.didChange(newSelection);
                    }
                    // else {
                    //   field.didChange(null);
                    // }

                    field.control
                      ..unfocus()
                      ..updateValueAndValidity()
                      ..markAsTouched();
                  },
                  child: InputDecorator(
                    decoration: decoration.copyWith(
                      errorText: field.errorText,
                      enabled: field.control.enabled,
                    ),
                    isEmpty: isEmptyValue,
                    child: Text(
                      selectedItems.map((e) => e.titleCase).join(', '),
                      style: Theme.of(field.context).textTheme.titleMedium,
                    ),
                  ),
                ),
              ),
            );
          },
        );
}
