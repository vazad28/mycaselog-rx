import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:ui_package/ui_package.dart';

import '../add_case.dart';

class SurgeryDateTimeField extends ConsumerWidget {
  const SurgeryDateTimeField({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final form = ref.watch(basicDataFormGroupProvider);
    final control =
        form.control(BasicDataModelProps.surgeryDate.name) as FormControl<int?>;
    final milliseconds = control.value;
    final selectedDateTime = milliseconds != null
        ? DateTime.fromMillisecondsSinceEpoch(milliseconds)
        : null;

    Future<void> pickDate() async {
      final pickedDate = await showDatePicker(
        context: context,
        initialDate: selectedDateTime ?? DateTime.now(),
        firstDate: DateTime(1900),
        lastDate: DateTime(2100),
      );

      if (pickedDate != null) {
        final time = selectedDateTime ?? DateTime.now();
        final newDateTime = DateTime(
          pickedDate.year,
          pickedDate.month,
          pickedDate.day,
          time.hour,
          time.minute,
        );
        control.value = newDateTime.millisecondsSinceEpoch;
      }
    }

    Future<void> pickTime() async {
      final pickedTime = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.fromDateTime(selectedDateTime ?? DateTime.now()),
      );

      if (pickedTime != null) {
        final date = selectedDateTime ?? DateTime.now();
        final newDateTime = DateTime(
          date.year,
          date.month,
          date.day,
          pickedTime.hour,
          pickedTime.minute,
        );
        control.value = newDateTime.millisecondsSinceEpoch;
      }
    }

    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: pickDate,
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: 'Surgery Date',
          suffix: GestureDetector(
            onTap: pickTime,
            child: RoundedRect(
              color: colorScheme.surfaceContainer,
              child: Text(
                selectedDateTime != null
                    ? TimeOfDay.fromDateTime(selectedDateTime).format(context)
                    : 'Pick time',
                style: textTheme.labelMedium,
              ),
            ),
          ),
        ),
        child: Text(
          selectedDateTime != null
              ? '${selectedDateTime.year}-${selectedDateTime.month.toString().padLeft(2, '0')}-${selectedDateTime.day.toString().padLeft(2, '0')}'
              : 'Pick date',
          style: textTheme.bodyLarge,
        ),
      ),
    );
  }
}
