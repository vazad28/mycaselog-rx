import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:recase/recase.dart';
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

    return ReactiveForm(
      formGroup: form,
      child: Column(
        spacing: AppSpacing.md,
        children: [
          for (final field in templateModel.fields) ...[
            () {
              final formControl = form.control(field.slug) as FormControl;
              // Set default value only if control has no value yet
              if (formControl.value == null && field.defaultValue != null) {
                formControl.value = field.defaultValue;
              }

              switch (field.fieldType) {
                case FieldType.text:
                case FieldType.number:
                case FieldType.date:
                  return _DynamicTextField(
                    templateFieldModel: field,
                    formControl: formControl as FormControl<String>,
                    fieldType: field.fieldType,
                  );

                case FieldType.radio:
                case FieldType.select:
                  return _DynamicRadioSelectField(
                    templateFieldModel: field,
                    formControl: formControl as FormControl<String>,
                    isMultiSelect: field.fieldType == FieldType.select,
                  );

                case FieldType.toggle:
                  return _DynamicSwitchField(
                    templateFieldModel: field,
                    formControl: formControl as FormControl<bool>,
                  );

                case FieldType.dropdown:
                  return _DynamicDropdownField(
                    templateFieldModel: field,
                    formControl: formControl as FormControl<String>,
                  );
              }
            }(),
          ],
        ],
      ).paddingAll(AppSpacing.md),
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

    if (fieldType case FieldType.number) {
      return _buildNumberField(inputDecor: inputDecor);
    } else if (fieldType case FieldType.text) {
      return _buildTextField(inputDecor: inputDecor);
    } else if (fieldType case FieldType.date) {
      return _buildDateField(inputDecor: inputDecor);
    } else {
      return _buildTextField(inputDecor: inputDecor);
    }
  }

  Widget _buildNumberField({required InputDecoration inputDecor}) {
    return ReactiveTextField<int>(
      formControl: formControl as FormControl<int>?,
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
      formControl: formControl as FormControl<String>,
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
    final options = templateFieldModel.options;

    final items =
        options.map((e) => RadioSelectOption(title: e, value: e)).toList();

    return ReactiveTextField<String>(
      formControl: formControl,
      readOnly: true,
      decoration: InputDecoration(
        labelText: templateFieldModel.title,
        suffixIcon: const Icon(Icons.unfold_more),
      ),
      onTap: (control) async {
        if (isMultiSelect) {
          final selected = await AppVars.rootContext.openMultiSelectModal(
            title: templateFieldModel.title ?? '',
            options: items,
            value: formControl.value
                ?.split(',')
                .map((v) => RadioSelectOption(title: v, value: v))
                .toList(),
          );
          if (selected != null) {
            formControl.value = selected.map((e) => e).join(',');
          }
        } else {
          final selected = await AppVars.rootContext.openRadioSelectModal(
            title: templateFieldModel.title ?? '',
            options: items,
            value: formControl.value != null
                ? RadioSelectOption(
                    title: formControl.value,
                    value: formControl.value!,
                  )
                : null,
          );
          if (selected != null) {
            formControl.value = selected;
          }
        }
      },
    );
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
