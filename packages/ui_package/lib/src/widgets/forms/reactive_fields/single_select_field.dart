import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';

import '../../widgets.dart';

class ReactiveSingleSelectField<T> extends ReactiveFormField<String?, String?> {
  ReactiveSingleSelectField({
    required String title,
    required InputDecoration decoration,
    required List<T> items,
    required String Function(T value) itemTitleBuilder,
    required String Function(T value) valueToString,
    Widget? footerTrailing,
    super.key,
    super.formControlName,
    super.formControl,
    super.validationMessages,
    super.showErrors,
    double disabledOpacity = 0.5,
  }) : super(
          builder: (field) {
            final currentItem =
                items.firstWhereOrNull((e) => valueToString(e) == field.value);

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

                    final selectedOption = currentItem == null
                        ? null
                        : RadioSelectOption<T>(
                            value: currentItem,
                            title: itemTitleBuilder(currentItem),
                          );

                    final newSelection =
                        await field.context.openRadioSelectModal<T>(
                      options: options,
                      title: title,
                      value: selectedOption,
                      footerTrailing: footerTrailing,
                    );

                    if (newSelection != null) {
                      field.didChange(valueToString(newSelection));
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
                      suffixIcon: const Icon(Icons.unfold_more),
                    ),
                    isEmpty: field.value == null,
                    child: Text(
                      currentItem == null ? '' : itemTitleBuilder(currentItem),
                      style: Theme.of(field.context).textTheme.titleMedium,
                    ),
                  ),
                ),
              ),
            );
          },
        );
}
