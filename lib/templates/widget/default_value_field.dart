import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:ui_package/ui_package.dart';

import '../../../core/app_vars.dart';

class DefaultValueField extends StatelessWidget {
  const DefaultValueField({
    required this.optionsControl,
    required this.fieldTypeControl,
    super.key,
  });

  final FormControl<List<String>> optionsControl;
  final FormControl<String> fieldTypeControl;

  @override
  Widget build(BuildContext context) {
    if (fieldTypeControl.value == null) {
      throw Exception('No field type for default value field');
    }

    final currFieldType = FieldType.values.byName(fieldTypeControl.value!);

    if (currFieldType == null) {
      throw Exception('No field type for default value field');
    }

    switch (currFieldType) {
      case FieldType.text:
      case FieldType.number:
      case FieldType.date:
        return _DefaultValueSimpleTextField(fieldType: currFieldType);
      case FieldType.radio:
      case FieldType.select:
        return _DefaultValueRadioSelectField(
          isMultiSelect: currFieldType == FieldType.select,
          optionsControl: optionsControl,
        );
      case FieldType.toggle:
        return const _DefaultValueBoolDropdown();
      case FieldType.dropdown:
        return _DefaultValueDropdownField(
          optionsControl: optionsControl,
        );
    }
  }
}

class _DefaultValueDropdownField extends StatelessWidget {
  const _DefaultValueDropdownField({required this.optionsControl});

  final FormControl<List<String>> optionsControl;

  @override
  Widget build(BuildContext context) {
    final options = optionsControl.value ?? <String>[];
    final items = options
        .map((e) => DropdownMenuItem(value: e, child: Text(e.titleCase)))
        .toList();

    return ReactiveDropdownField<String>(
      formControlName: TemplateFieldModelProps.defaultValue.name,
      decoration: TemplateFieldModelProps.defaultValue.inputDecor(context),
      items: items,
    );
  }
}

class _DefaultValueSimpleTextField extends StatelessWidget {
  const _DefaultValueSimpleTextField({required this.fieldType});

  final FieldType fieldType;

  @override
  Widget build(BuildContext context) {
    TextInputType? keyboardType;
    if (fieldType == FieldType.number) {
      keyboardType = TextInputType.number;
    } else if (fieldType == FieldType.date) {
      // date input special handling could go here later
    }

    return ReactiveTextField<String>(
      formControlName: TemplateFieldModelProps.defaultValue.name,
      textInputAction: TextInputAction.next,
      keyboardType: keyboardType,
      decoration: TemplateFieldModelProps.defaultValue.inputDecor(context),
    );
  }
}

class _DefaultValueBoolDropdown extends StatelessWidget {
  const _DefaultValueBoolDropdown();

  @override
  Widget build(BuildContext context) {
    return ReactiveDropdownField<String>(
      formControlName: TemplateFieldModelProps.defaultValue.name,
      decoration: TemplateFieldModelProps.defaultValue.inputDecor(context),
      items: ['true', 'false']
          .map(
            (e) => DropdownMenuItem<String>(
              value: e,
              child: Text(e.titleCase),
            ),
          )
          .toList(),
    );
  }
}

class _DefaultValueRadioSelectField extends ConsumerWidget {
  const _DefaultValueRadioSelectField({
    required this.isMultiSelect,
    required this.optionsControl,
  });
  final bool isMultiSelect;
  final FormControl<List<String>> optionsControl;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final options = optionsControl.value ?? <String>[];
    final items =
        options.map((e) => RadioSelectOption(title: e, value: e)).toList();

    return ReactiveTextField<String>(
      formControlName: TemplateFieldModelProps.defaultValue.name,
      textInputAction: TextInputAction.next,
      decoration: TemplateFieldModelProps.defaultValue
          .inputDecor(context, showSuffix: true),
      readOnly: true,
      onTap: (formCtrl) => options.isEmpty
          ? null
          : isMultiSelect
              ? AppVars.rootContext
                  .openMultiSelectModal(
                  options: items,
                  value: formCtrl.value
                      ?.split(',')
                      .map((e) => RadioSelectOption(title: e, value: e))
                      .toList(),
                  title: TemplateFieldModelProps.defaultValue.name,
                )
                  .then((newValue) {
                  if (newValue != null) {
                    formCtrl.value = newValue.join(',');
                  }
                })
              : AppVars.rootContext
                  .openRadioSelectModal(
                  value: formCtrl.value != null
                      ? RadioSelectOption(
                          title: formCtrl.value,
                          value: formCtrl.value!,
                        )
                      : null,
                  options: items,
                  title: TemplateFieldModelProps.defaultValue.name,
                )
                  .then((newValue) {
                  if (newValue != null) {
                    formCtrl.value = newValue;
                  }
                }),
    );
  }
}
