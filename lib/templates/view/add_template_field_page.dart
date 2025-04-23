import 'package:auto_route/auto_route.dart';
import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:ui_package/ui_package.dart';

import '../../core/utils/functions.dart';

@RoutePage()
class AddTemplateFieldPage extends StatefulWidget {
  const AddTemplateFieldPage({super.key, this.field});
  final TemplateFieldModel? field;

  @override
  State<AddTemplateFieldPage> createState() => _AddTemplateFieldPageState();
}

class _AddTemplateFieldPageState extends State<AddTemplateFieldPage> {
  final _formKey = GlobalKey<FormBuilderState>();
  late List<String> _options;
  late FieldInputType _inputType;
  late FieldDataType _dataType;

  @override
  void initState() {
    super.initState();
    final f = widget.field;
    _dataType = f?.fieldDataType ?? FieldDataType.string;
    _inputType = f?.fieldInputType ?? FieldInputType.text;
    _options = List.from(f?.options ?? []);
  }

  bool get _needsOptions =>
      _inputType == FieldInputType.toggle ||
      _inputType == FieldInputType.radio ||
      _inputType == FieldInputType.select;

  void _save() {
    if (_formKey.currentState?.saveAndValidate() ?? false) {
      final value = _formKey.currentState!.value;

      final model = TemplateFieldModel(
        widget.field?.fieldID ?? UniqueKey().toString(),
        title: value['title'].toString().trim(),
        fieldInputType: _inputType.name,
        fieldDataType: _dataType.name,
        isRequired: value['required'] as bool? ?? false,
        suffixText: value['suffix']?.toString().trim(),
        options: _needsOptions ? _options : [],
      );

      final defaultVal = value['default']?.toString().trim();
      if (defaultVal?.isNotEmpty ?? false) {
        switch (_dataType) {
          case FieldDataType.number:
            model.setDefaultValue(double.tryParse(defaultVal!));
          case FieldDataType.boolean:
            model.setDefaultValue(defaultVal!.toLowerCase() == 'true');
          case FieldDataType.string:
          case FieldDataType.date:
          case FieldDataType.list:
            model.setDefaultValue(defaultVal);
        }
      }

      print(model.toJson());

      Navigator.pop(context, model);
    }
  }

  Future<void> _addOption() async {
    final controller = TextEditingController();
    final result = await showDialog<String>(
      context: context,
      builder: (BuildContext context) => AlertDialog(
        title: const Text('Add Option'),
        content: TextField(controller: controller, autofocus: true),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, controller.text.trim()),
            child: const Text('Add'),
          ),
        ],
      ),
    );
    if (result != null && result.isNotEmpty) {
      setState(() => _options.add(result));
    }
  }

  @override
  Widget build(BuildContext context) {
    final f = widget.field;

    final scaffold = Scaffold(
      appBar: AppBar(
        title: Text(f == null ? 'Add Field' : 'Edit Field'),
        actions: [FormSaveButton(onPressed: _save)],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: FormBuilder(
              key: _formKey,
              child: Column(
                spacing: AppSpacing.lg,
                mainAxisSize: MainAxisSize.min,
                children: [
                  FormBuilderTextField(
                    name: 'title',
                    initialValue: f?.title,
                    decoration: const InputDecoration(labelText: 'Field Title'),
                    validator: FormBuilderValidators.required(),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<FieldInputType>(
                          value: _inputType,
                          decoration: const InputDecoration(
                            labelText: 'Input Type',
                          ),
                          items: FieldInputType.values
                              .map(
                                (e) => DropdownMenuItem(
                                  value: e,
                                  child: Text(e.name),
                                ),
                              )
                              .toList(),
                          onChanged: (val) => setState(() {
                            if (val != null) _inputType = val;
                          }),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: DropdownButtonFormField<FieldDataType>(
                          value: _dataType,
                          decoration:
                              const InputDecoration(labelText: 'Data Type'),
                          items: FieldDataType.values
                              .map(
                                (e) => DropdownMenuItem(
                                  value: e,
                                  child: Text(e.name),
                                ),
                              )
                              .toList(),
                          onChanged: (val) => setState(() {
                            if (val != null) _dataType = val;
                          }),
                        ),
                      ),
                    ],
                  ),
                  DefaultValueField(
                    initialValue: f?.parsedDefaultValue?.toString(),
                    dataType: _dataType,
                    inputType: _inputType,
                    options: _options,
                  ),
                  FormBuilderTextField(
                    name: 'suffix',
                    initialValue: f?.suffixText,
                    decoration: const InputDecoration(
                      labelText: 'Suffix Label (e.g., ml)',
                    ),
                  ),
                  FormBuilderSwitch(
                    name: 'required',
                    title: Text(
                      'Is this a Required Field',
                      style: context.textTheme.bodyLarge,
                    ),
                    initialValue: f?.isRequired,
                    decoration: const InputDecoration(
                      labelText: 'Required Field',
                      contentPadding: EdgeInsets.fromLTRB(16, 4, 16, 4),
                    ),
                  ),
                  // FormBuilderDropdown<bool>(
                  //   name: 'isRequired',
                  //   initialValue: f?.isRequired,
                  //   decoration: const InputDecoration(
                  //     labelText: 'Required Field',
                  //   ),
                  //   items: const [
                  //     DropdownMenuItem(
                  //       value: true,
                  //       child: Text('True'),
                  //     ),
                  //     DropdownMenuItem(
                  //       value: false,
                  //       child: Text('False'),
                  //     ),
                  //   ],
                  // ),
                ],
              ),
            ),
          ),
          if (_needsOptions) ...[
            SectionHeaderBar(
              title: 'Options'.hardcoded,
              trailingWidgets: [
                TextButton.icon(
                  icon: const Icon(Icons.add),
                  label: Text('Add Option'.hardcoded),
                  onPressed: _addOption,
                ),
              ],
            ),
            ..._options.map(
              (opt) => ListTile(
                title: Text(opt),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () {
                    setState(() => _options.remove(opt));
                  },
                ),
              ),
            ),
          ],
        ],
      ),
    );

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (!didPop) {
          final shouldPop = await onPopInvokedWithResult(context, _formKey);
          if (shouldPop && context.mounted) Navigator.of(context).pop();
        }
      },
      child: scaffold,
    );
  }
}

/// Default Value Field
class DefaultValueField extends StatelessWidget {
  final String? initialValue;
  final FieldInputType inputType;
  final FieldDataType dataType;
  final List<String> options;

  const DefaultValueField({
    super.key,
    required this.inputType,
    required this.dataType,
    this.initialValue,
    this.options = const [],
  });

  @override
  Widget build(BuildContext context) {
    if (inputType == FieldInputType.radio ||
        inputType == FieldInputType.select) {
      return FormBuilderDropdown<String>(
        name: 'default',
        initialValue: options.contains(initialValue) ? initialValue : null,
        decoration: const InputDecoration(
          labelText: 'Default Value',
        ),
        items: options.map((opt) {
          return DropdownMenuItem<String>(
            value: opt,
            child: Text(opt),
          );
        }).toList(),
      );
    }

    switch (dataType) {
      case FieldDataType.boolean:
        return FormBuilderSwitch(
          name: 'default',
          initialValue: initialValue?.toLowerCase() == 'true',
          title: const Text('Default Value'),
          controlAffinity: ListTileControlAffinity.leading,
        );

      case FieldDataType.date:
        return FormBuilderDateTimePicker(
          name: 'default',
          initialValue:
              initialValue != null ? DateTime.tryParse(initialValue!) : null,
          inputType: InputType.date,
          decoration: const InputDecoration(labelText: 'Default Value'),
        );

      case FieldDataType.number:
        return FormBuilderTextField(
          name: 'default',
          initialValue: initialValue,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: 'Default Value'),
        );

      case FieldDataType.string:
      case FieldDataType.list:
        return FormBuilderTextField(
          name: 'default',
          initialValue: initialValue,
          decoration: const InputDecoration(labelText: 'Default Value'),
        );
    }
  }
}
