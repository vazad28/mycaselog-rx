import 'package:auto_route/auto_route.dart';
import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:ui_package/ui_package.dart';

import '../../core/utils/functions.dart';
import '../provider/templates_provider.dart';

@RoutePage()
class AddTemplateFieldPage extends ConsumerStatefulWidget {
  const AddTemplateFieldPage({super.key, this.field});
  final TemplateFieldModel? field;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _AddTemplateFieldPageState();
}

class _AddTemplateFieldPageState extends ConsumerState<AddTemplateFieldPage> {
  final _formKey = GlobalKey<FormBuilderState>();
  late List<String> _options;

  final fieldTypesWithOptions = [
    FieldInputType.dropdown,
    FieldInputType.radio,
    FieldInputType.select,
  ];

  @override
  void initState() {
    super.initState();
    _options = List.from(widget.field?.options ?? []);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (widget.field != null) {
        ref
            .watch(defaultValueFieldTypeProvider.notifier)
            .updateFieldType(widget.field!.fieldInputType);
      }
    });
  }

  bool get _needsOptions => fieldTypesWithOptions.contains(_inputType);

  FieldInputType get _inputType => ref.read(defaultValueFieldTypeProvider);

  void _save() {
    if (_formKey.currentState?.saveAndValidate() ?? false) {
      final value = Map<String, dynamic>.from(_formKey.currentState!.value);

      // 🛠 Prepare the data manually
      // final inputType =
      //     FieldInputType.values.byName(value['fieldInputType'].toString());

      // value['defaultValue'] = TemplateFieldModelX.encodeDefaultValue(
      //     _value, inputType); // Using _value

      // final model = TemplateFieldModelX.fromJson(value);

      //Navigator.pop(context, model);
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
                  DropdownButtonFormField<FieldInputType>(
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
                    onChanged: (val) {
                      if (val != null) {
                        ref
                            .watch(defaultValueFieldTypeProvider.notifier)
                            .updateFieldType(val);
                      }
                    },
                  ),
                  Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: DefaultValueField(
                          options: _options,
                          initialValue:
                              widget.field?.defaultValue, // Pass _value as is
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        flex: 1,
                        child: FormBuilderTextField(
                          name: 'suffix',
                          initialValue: f?.suffixText,
                          decoration: const InputDecoration(
                            labelText: 'Suffix Label (e.g., ml)',
                          ),
                        ),
                      ),
                    ],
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
        if (didPop) return;
        final isDirty = _formKey.currentState?.isDirty ?? false;
        if (!isDirty) {
          if (context.mounted) Navigator.of(context).pop(result);
          return;
        }
        final shouldPop = await onUnsavedFormPagePop(context);
        if (shouldPop && context.mounted) Navigator.of(context).pop(result);
      },
      child: scaffold,
    );
  }
}

class DefaultValueField extends ConsumerWidget {
  const DefaultValueField({
    required this.initialValue,
    required this.options,
    super.key,
  });

  final dynamic initialValue;
  final List<String> options;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final inputType = ref.watch(defaultValueFieldTypeProvider);

    final field = TemplateFieldModel(
      'default',
      title: 'Default Value',
      fieldInputType: inputType.name,
      options: options,
      defaultValue: initialValue?.toString(),
    );

    return DynamicTemplateFieldBuilder.buildField(
      context,
      field,
      initialValue: initialValue,
    );
  }

  // This function returns the appropriate default value based on the input type
  dynamic _getDefaultValueForInputType(FieldInputType inputType) {
    switch (inputType) {
      case FieldInputType.toggle:
        return false; // For toggle, we set the default to false (boolean)
      case FieldInputType.date:
        return DateTime.now(); // For date, we set the default to current date
      case FieldInputType.number:
        return 0; // For number, we set the default to 0
      case FieldInputType.text:
        return ''; // For text, we set the default to an empty string
      case FieldInputType.radio:
      case FieldInputType.dropdown:
        return '';
      case FieldInputType.select:
        return <String>[]; // For select/radio, we can keep it as an empty string or set default to the first option
    }
  }
}
