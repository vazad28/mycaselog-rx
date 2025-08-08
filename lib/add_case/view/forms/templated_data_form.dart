import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:ui_package/ui_package.dart';

import '../../../core/app_vars.dart';
import '../../add_case.dart';

class TemplatedDataForm extends ConsumerStatefulWidget {
  const TemplatedDataForm({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _TemplatedDataFormState();
}

class _TemplatedDataFormState extends ConsumerState<TemplatedDataForm> {
  @override
  Widget build(BuildContext context) {
    final form = ref.watch(templatedDataFormGroupProvider);

    final templateModel = ref.read(currentCaseTemplateProvider);

    if (templateModel == null) {
      return Center(
        child: Text(S.of(context).noData),
      );
    }

    final child = Column(
      mainAxisSize: MainAxisSize.min,
      spacing: AppSpacing.md,
      children: [
        for (final field in templateModel.fields) ...[
          () {
            final formControl = form.control(field.slug) as FormControl;

            // Set default value only if control has no value yet
            if (formControl.value == null && field.defaultValue != null) {
              formControl.value = field.defaultValue;
            }

            return switch (field.fieldType) {
              FieldType.text || FieldType.number => _DynamicTextField(
                  templateFieldModel: field,
                  formControl: formControl,
                  fieldType: field.fieldType,
                ),
              FieldType.radio || FieldType.select => _DynamicRadioSelectField(
                  templateFieldModel: field,
                  formControl: formControl as FormControl<String>,
                  isMultiSelect: field.fieldType == FieldType.select,
                ),
              FieldType.toggle => _DynamicSwitchField(
                  templateFieldModel: field,
                  formControl: formControl as FormControl<bool>,
                ),
              FieldType.dropdown => _DynamicDropdownField(
                  templateFieldModel: field,
                  formControl: formControl as FormControl<String>,
                ),
              FieldType.date => _DynamicDateField(
                  templateFieldModel: field,
                  formControl: formControl as FormControl<String>,
                ),
            };
          }(),
        ],
      ],
    );

    return ReactiveForm(
      formGroup: form,
      child: child.paddingAll(AppSpacing.md),
    );
  }
}

/// ////////////////////////////////////////////////////////////////////
/// Template Fields generator
/// ////////////////////////////////////////////////////////////////////

class _DynamicTextField extends StatelessWidget {
  const _DynamicTextField({
    required this.templateFieldModel,
    required this.formControl,
    required this.fieldType,
  });

  final TemplateFieldModel templateFieldModel;
  final FormControl formControl;
  final FieldType fieldType;

  @override
  Widget build(BuildContext context) {
    final inputDecor = context.inputDecorOutline(
      labelText: templateFieldModel.title?.titleCase,
      hintText: templateFieldModel.title?.sentenceCase,
    );

    //return Text(formControl.runtimeType.toString());

    return switch (fieldType) {
      FieldType.number => _buildNumberField(inputDecor: inputDecor),
      FieldType.text => _buildTextField(inputDecor: inputDecor),
      FieldType.date => _buildDateField(inputDecor: inputDecor),
      _ => _buildTextField(inputDecor: inputDecor),
    };
  }

  Widget _buildNumberField({required InputDecoration inputDecor}) {
    return ReactiveTextField<String>(
      formControl: formControl as FormControl<String>?,
      keyboardType: TextInputType.number,
      decoration: inputDecor,
    );
  }

  Widget _buildDateField({required InputDecoration inputDecor}) {
    return ReactiveTextField<DateTime>(
      formControl: formControl as FormControl<DateTime>?,
      keyboardType: TextInputType.datetime,
      decoration: inputDecor,
      onTap: (control) async {
        final selectedDate = await AppVars.rootContext.openDatePicker(
          initialDate: control.value ?? DateTime.now(),
        );

        if (selectedDate != null) control.value = selectedDate;
      },
    );
  }

  Widget _buildTextField({required InputDecoration inputDecor}) {
    return ReactiveTextField<String>(
      formControl: formControl as FormControl<String>?,
      keyboardType: TextInputType.text,
      decoration: inputDecor,
    );
  }
}

class _DynamicRadioSelectField extends StatelessWidget {
  const _DynamicRadioSelectField({
    required this.templateFieldModel,
    required this.formControl,
    required this.isMultiSelect,
  });

  final TemplateFieldModel templateFieldModel;
  final FormControl<String> formControl;
  final bool isMultiSelect;

  @override
  Widget build(BuildContext context) {
    // The options are strings, so we can use a direct mapping for T=String.
    final items = templateFieldModel.options;

    // Use a unified decoration for both fields.
    final decoration = InputDecoration(
      labelText: templateFieldModel.title,
      suffixIcon: const Icon(Icons.unfold_more),
    );

    // This callback is used by both fields to build the display title from the string value.
    String itemTitleBuilder(String value) => value.titleCase;

    // This callback is used by both fields to get the string value for the form control.
    String valueToString(String value) => value;

    if (isMultiSelect) {
      // For multi-select, the formControl needs to be of type List<String>
      // The current formControl is FormControl<String>, which won't work directly.
      // You'll need to handle the type casting or ensure the form control is created with the correct type.
      // Assuming a compatible FormControl<List<String>>:
      final formControlMulti = formControl as FormControl<List<String>>;

      return ReactiveMultiSelectField<String>(
        formControl: formControlMulti,
        title: templateFieldModel.title ?? '',
        decoration: decoration,
        items: items,
        itemTitleBuilder: itemTitleBuilder,
        valueToString: valueToString,
      );
    } else {
      // For single select, the form control is a String.
      return ReactiveSingleSelectField<String>(
        formControl: formControl,
        title: templateFieldModel.title ?? '',
        decoration: decoration,
        items: items,
        itemTitleBuilder: itemTitleBuilder,
        valueToString: valueToString,
      );
    }
  }
}

class _DynamicSwitchField extends StatelessWidget {
  const _DynamicSwitchField({
    required this.templateFieldModel,
    required this.formControl,
  });

  final TemplateFieldModel templateFieldModel;
  final FormControl<bool> formControl;

  @override
  Widget build(BuildContext context) {
    return InputDecorator(
      decoration: InputDecoration(
        label: Text(templateFieldModel.title ?? ''),
        contentPadding: const EdgeInsets.fromLTRB(16, 0, 8, 0),
      ),
      child: ReactiveSwitchListTile(
        formControl: formControl,
        contentPadding: EdgeInsets.zero,
        title: Text(templateFieldModel.title ?? ''),
      ),
    );
  }
}

class _DynamicDropdownField extends StatelessWidget {
  const _DynamicDropdownField({
    required this.templateFieldModel,
    required this.formControl,
  });

  final TemplateFieldModel templateFieldModel;
  final FormControl<String> formControl;

  @override
  Widget build(BuildContext context) {
    final options = templateFieldModel.options;

    return ReactiveDropdownField<String>(
      formControl: formControl,
      decoration: InputDecoration(labelText: templateFieldModel.title),
      items: options
          .map((val) => DropdownMenuItem(value: val, child: Text(val)))
          .toList(),
    );
  }
}

class _DynamicDateField extends StatelessWidget {
  const _DynamicDateField({
    required this.templateFieldModel,
    required this.formControl,
  });

  final TemplateFieldModel templateFieldModel;
  final FormControl<String> formControl;

  @override
  Widget build(BuildContext context) {
    return ReactiveTimestampPicker(
      formControl: formControl as FormControl<int>,
      type: ReactiveTimestampPickerFieldType.date,
      dateFormat: DateFormat('MMM dd, yyyy'),
      decoration: InputDecoration(labelText: templateFieldModel.title),
    );
  }
}
