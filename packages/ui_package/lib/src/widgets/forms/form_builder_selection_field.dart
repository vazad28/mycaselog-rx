import 'package:flutter/material.dart';

import '../widgets.dart';

// class FormBuilderSelectionField extends FormBuilderField<List<String>> {
//   FormBuilderSelectionField({
//     required BuildContext context,
//     required super.name,
//     required List<String> options,
//     super.key,
//     super.validator,
//     String label = '',
//     bool isMultiSelect = false,
//     List<String>? value,
//     String title = '',
//     Widget? titleAction,
//     ValueChanged<List<String>?>? onChanged,
//     AutovalidateMode super.autovalidateMode = AutovalidateMode.disabled,
//   }) : super(
//           initialValue: value,
//           builder: (FormFieldState<List<String>> field) {
//             return Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 SelectionField(
//                   context: context,
//                   label: label,
//                   options: options,
//                   value: field.value,
//                   isMultiSelect: isMultiSelect,
//                   title: title,
//                   titleAction: titleAction,
//                   onChanged: (value) {
//                     field.didChange(value);
//                     if (onChanged != null) onChanged(value);
//                   },
//                 ),
//                 if (field.hasError)
//                   Padding(
//                     padding: const EdgeInsets.only(top: 8),
//                     child: Text(
//                       field.errorText ?? '',
//                       style: TextStyle(
//                         color: Theme.of(field.context).colorScheme.error,
//                         fontSize: 12,
//                       ),
//                     ),
//                   ),
//               ],
//             );
//           },
//         );
// }

class SelectionField extends StatelessWidget {
  const SelectionField({
    required this.context,
    required this.label,
    required this.options,
    required this.onChanged,
    super.key,
    this.value,
    this.isMultiSelect = false,
    this.title = '',
    this.titleAction,
  }) : _rootContext = context;

  final BuildContext context;
  final String label;
  final List<String>? value;
  final List<String> options;
  final bool isMultiSelect;
  final ValueChanged<List<String>?> onChanged;
  final String title;
  final Widget? titleAction;

  final BuildContext _rootContext;

  List<RadioSelectOption>? get selectedOptionsList => value
      ?.map((e) => e.trim())
      .where((e) => e.isNotEmpty)
      .map((e) => RadioSelectOption(value: e))
      .toList();

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (isMultiSelect) {
          _rootContext
              .openMultiSelectModal(
                options:
                    options.map((e) => RadioSelectOption(value: e)).toList(),
                value: selectedOptionsList,
                title: title,
                titleAction: titleAction,
              )
              .then((result) => onChanged(result));
        } else {
          _rootContext
              .openRadioSelectModal(
                options:
                    options.map((e) => RadioSelectOption(value: e)).toList(),
                value: (selectedOptionsList?.isNotEmpty ?? false)
                    ? selectedOptionsList!.first
                    : null,
                title: title,
                titleAction: titleAction,
              )
              .then((result) => onChanged(result == null ? null : [result]));
        }
      },
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
          suffixIconConstraints: BoxConstraints.tight(const Size(36, 24)),
          suffixIcon: const Icon(Icons.unfold_more),
        ),
        child: Text(
          (value?.isEmpty ?? true) ? 'Select...' : value!.join(','),
          style: TextStyle(
            color: (value?.isEmpty ?? true)
                ? Theme.of(context).hintColor
                : Theme.of(context).textTheme.bodyMedium?.color,
          ),
        ),
      ),
    );
  }
}
