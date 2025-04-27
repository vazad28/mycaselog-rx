import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

import '../../theme/theme.dart';
import 'form_builder_selection_field.dart';

class DynamicTemplateForm extends StatelessWidget {
  const DynamicTemplateForm({
    required this.rootContext,
    required this.template,
    required this.formKey,
    super.key,
    this.initialValues,
  });

  final BuildContext rootContext;
  final TemplateModel template;
  final Map<String, dynamic>? initialValues;
  final GlobalKey<FormBuilderState> formKey;

  @override
  Widget build(BuildContext context) {
    return FormBuilder(
      key: formKey,
      initialValue: initialValues ?? {},
      child: Column(
        children: template.fields
            .map(
              (field) => DynamicTemplateFieldBuilder.buildField(
                context,
                field,
                rootContext: rootContext,
              ),
            )
            .toList(),
      ),
    );
  }
}

class DynamicTemplateFieldBuilder {
  static Widget buildField(
    BuildContext context,
    TemplateFieldModel templateFieldModel, {
    dynamic initialValue,
    BuildContext? rootContext,
  }) {
    final field = templateFieldModel.toUnmanaged();

    final name = field.fieldID;
    final label = field.title;
    final options = field.options.toList();
    final initial = initialValue ?? field.parsedDefaultValue;
    final required = field.isRequired;

    final validators = <String? Function(String?)>[];
    if (required) {
      validators.add(FormBuilderValidators.required());
    }

    switch (field.fieldInputType) {
      case FieldInputType.text:
        return FormBuilderTextField(
          name: name,
          initialValue: initial?.toString(),
          decoration: InputDecoration(labelText: label),
          validator: FormBuilderValidators.compose(validators),
        );

      case FieldInputType.radio:
        return FormBuilderSelectionField(
          context: rootContext ?? context,
          name: name,
          options: options,
          value: initial,
        );

      case FieldInputType.select:
        return FormBuilderSelectionField(
          context: rootContext ?? context,
          name: name,
          options: options,
          value: initial,
          isMultiSelect: true,
        );

      case FieldInputType.dropdown:
        return FormBuilderDropdown<String>(
          name: name,
          initialValue: initial?.toString(),
          decoration: InputDecoration(labelText: label),
          validator: FormBuilderValidators.compose(validators),
          items: options
              .map((opt) => DropdownMenuItem(value: opt, child: Text(opt)))
              .toList(),
        );

      case FieldInputType.toggle:
        return FormBuilderSwitch(
          name: name,
          title: Text(label ?? '', style: context.textTheme.bodyLarge),
          initialValue: initial == true,
          decoration: InputDecoration(
            labelText: label,
            contentPadding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
          ),
          validator: required ? (val) => val == true ? null : 'Required' : null,
        );

      case FieldInputType.date:
        return FormBuilderDateTimePicker(
          name: name,
          initialValue:
              initial is String ? DateTime.tryParse(initial) : initial,
          decoration: InputDecoration(labelText: label),
          inputType: InputType.date,
          validator:
              FormBuilderValidators.compose([FormBuilderValidators.dateTime()]),
        );

      case FieldInputType.number:
        return FormBuilderTextField(
          name: name,
          initialValue: initial?.toString(),
          decoration: InputDecoration(labelText: label),
          validator: FormBuilderValidators.compose(validators),
          inputFormatters: <TextInputFormatter>[
            FilteringTextInputFormatter.digitsOnly,
          ],
          keyboardType: TextInputType.number,
          valueTransformer: (value) => double.tryParse(value ?? ''),
        );
    }
  }
}
