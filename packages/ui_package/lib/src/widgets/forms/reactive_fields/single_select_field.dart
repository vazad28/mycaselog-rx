import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';

import '../../../extensions/extensions.dart';
import '../../widgets.dart';

class ReactiveSingleSelectField extends ReactiveFormField<String?, String?> {
  ReactiveSingleSelectField({
    required String title,
    required InputDecoration decoration,
    required List<String> items,
    Widget? trailing,
    super.key,
    super.formControlName,
    super.formControl,
    super.validationMessages,
    super.showErrors,
    double disabledOpacity = 0.5,
  }) : super(
          builder: (field) {
            final currentItem = items.firstWhereOrNull((e) => e == field.value);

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
                        await field.context.openAnimationModal<String?>(
                      RadioSelectModal(
                        options: options,
                        title: title,
                        selectedOption:
                            currentItem == null ? [] : [currentItem],
                        trailing: trailing,
                      ),
                    );

                    if (newSelection != null) {
                      field.didChange(newSelection);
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
                      currentItem ?? '',
                      style: Theme.of(field.context).textTheme.titleMedium,
                    ),
                  ),
                ),
              ),
            );
          },
        );
}
