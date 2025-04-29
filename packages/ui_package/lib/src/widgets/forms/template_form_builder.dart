import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';

// class DynamicTemplateForm extends StatelessWidget {
//   const DynamicTemplateForm({
//     required this.rootContext,
//     required this.template,
//     super.key,
//     this.initialValues,
//   });

//   final BuildContext rootContext;
//   final TemplateModel template;
//   final Map<String, dynamic>? initialValues;
//   //final GlobalKey<FormControlKey>key;

//   @override
//   Widget build(BuildContext context) {
//     return ReactiveFormConsumer(
//       builder: (context, formGroup, child) {
//         // Use the generic type to get the initial value and bind it to the form control
//         return buildField<T>(
//           context,
//           field,
//           formGroup.control(templateFieldModel.title).value as T,
//           onChanged: onChanged,
//         );
//       },
//     );
//   }
// }

class DynamicTemplateFieldBuilder<T> extends StatelessWidget {
  final TemplateFieldModel templateFieldModel;
  final T initialValue;
  final ValueChanged<T>? onChanged;

  const DynamicTemplateFieldBuilder({
    required this.templateFieldModel,
    required this.initialValue,
    this.onChanged,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    FormControl<T> formControl = FormControl<T>(
      value: initialValue,
      validators: templateFieldModel.isRequired ? [Validators.required] : [],
    );

    // Build the field based on the type of field (dropdown, radio, etc.)
    switch (templateFieldModel.fieldType) {
      case FieldType.text:
        return ReactiveTextField<T>(
          formControlName: templateFieldModel.title,
          formControl: formControl,
          decoration: InputDecoration(labelText: templateFieldModel.title),
          onChanged: (val) => onChanged?.call(val as T),
        );
      case FieldType.dropdown:
        return ReactiveDropdownField<T>(
          formControlName: templateFieldModel.title,
          formControl: formControl,
          decoration: InputDecoration(labelText: templateFieldModel.title),
          items: templateFieldModel.options
              .map((opt) => DropdownMenuItem<T>(
                    value: opt as T,
                    child: Text(opt),
                  ))
              .toList(),
          onChanged: (val) => onChanged?.call(val as T),
        );
      case FieldType.radio:
        return ReactiveRadioListTile<T>(
          formControlName: templateFieldModel.title,
          formControl: formControl,
          title: Text(templateFieldModel.title ?? 'Choose option'),
          value: templateFieldModel.options.first as T,
          //groupValue: initialValue,
          onChanged: (val) => onChanged?.call(val as T),
        );
      case FieldType.toggle:
        return ReactiveSwitch(
          formControlName: templateFieldModel.title,
          formControl: formControl as FormControl<bool>,
          //title: Text(templateFieldModel.title),
          onChanged: (val) => onChanged?.call(val as T),
        );
      default:
        return SizedBox(); // For unknown types
    }
  }
}
