import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';

import '../../widgets.dart';

class ReactiveMultiSelectField<T>
    extends ReactiveFormField<List<String>?, List<String>?> {
  ReactiveMultiSelectField({
    required String title,
    required InputDecoration decoration,
    required List<T> items,
    required String Function(T value) itemTitleBuilder,
    required String Function(T value) valueToString,
    super.key,
    super.formControlName,
    super.formControl,
    super.validationMessages,
    super.showErrors,
    Widget? footerTrailing,
    double disabledOpacity = 0.5,
  }) : super(
          builder: (field) {
            final isEmptyValue = field.value?.isEmpty ?? true;

            final selectedItems = field.value
                    ?.map((e) => items
                        .firstWhereOrNull((item) => valueToString(item) == e))
                    .whereType<T>()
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
                          (item) => RadioSelectOption<T>(
                            value: item,
                            title: itemTitleBuilder(item),
                          ),
                        )
                        .toList();

                    final selectedOptions = selectedItems
                        .map(
                          (item) => RadioSelectOption<T>(
                            value: item,
                            title: itemTitleBuilder(item),
                          ),
                        )
                        .toList();

                    final newSelection =
                        await field.context.openMultiSelectModal<T>(
                      options: options,
                      title: title,
                      footerTrailing: footerTrailing,
                      value: selectedOptions,
                    );

                    if (newSelection != null) {
                      field.didChange(
                        newSelection.map((e) => valueToString(e)).toList(),
                      );
                    } else {
                      field.didChange(null);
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
                    ),
                    isEmpty: isEmptyValue,
                    child: Text(
                      selectedItems
                              .map((e) => itemTitleBuilder(e))
                              .join(', ') ??
                          '',
                      style: Theme.of(field.context).textTheme.titleMedium,
                    ),
                  ),
                ),
              ),
            );
          },
        );
}
