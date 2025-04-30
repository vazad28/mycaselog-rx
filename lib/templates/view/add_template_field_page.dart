import 'package:auto_route/auto_route.dart';
import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:recase/recase.dart';
import 'package:ui_package/ui_package.dart';

import '../../core/app_vars.dart';
import '../../core/widgets/unsaved_form_pop_scope.dart';
import '../widget/default_value_field.dart';

@RoutePage()
class AddTemplateFieldPage extends ConsumerStatefulWidget {
  const AddTemplateFieldPage({super.key, this.field});
  final TemplateFieldModel? field;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _AddTemplateFieldPageState();
}

FormGroup _buildTemplateFieldForm(TemplateFieldModel f) {
  return FormGroup({
    TemplateFieldModelProps.title.name: FormControl<String>(
      value: f.title,
      validators: [Validators.required, Validators.minLength(3)],
    ),
    TemplateFieldModelProps.fieldType.name: FormControl<String>(
      value: f.fieldType.name,
      validators: [Validators.required],
    ),
    TemplateFieldModelProps.options.name: FormControl<List<String>>(
      value: f.options,
    ),
    TemplateFieldModelProps.defaultValue.name: FormControl<String>(
      value: f.defaultValue,
    ),
    TemplateFieldModelProps.suffixText.name: FormControl<String>(
      value: f.suffixText,
    ),
    TemplateFieldModelProps.isRequired.name: FormControl<bool>(
      value: f.isRequired,
    ),
  });
}

class _AddTemplateFieldPageState extends ConsumerState<AddTemplateFieldPage> {
  late FormGroup form;
  late TemplateFieldModel f;
  late bool _showOptions;

  final fieldNeedOptions = [
    FieldType.radio,
    FieldType.dropdown,
    FieldType.select,
  ];

  @override
  void initState() {
    super.initState();
    f = widget.field?.toUnmanaged() ?? TemplateFieldModelX.zero();
    _showOptions = fieldNeedOptions.contains(f.fieldType);
    form = _buildTemplateFieldForm(f);
  }

  FormControl<List<String>> get _optionsControl =>
      form.control(TemplateFieldModelProps.options.name)
          as FormControl<List<String>>;

  FormControl<String> get _fieldTypeControl =>
      form.control(TemplateFieldModelProps.fieldType.name)
          as FormControl<String>;

  void _saveTemplateField() {
    if (!form.valid) return form.markAllAsTouched();

    final json = {...f.toJson(), ...form.value};

    if (mounted) Navigator.of(context).pop(TemplateFieldModelX.fromJson(json));
  }

  @override
  Widget build(BuildContext context) {
    final scaffold = Scaffold(
      appBar: AppBar(
        title: Text(widget.field == null ? 'Add Field' : 'Edit Field'),
        actions: [
          FormSaveButton(
            onPressed: _saveTemplateField,
          ),
        ],
      ),
      body: ReactiveForm(
        formGroup: form,
        child: Column(
          children: [
            /// Title field
            ReactiveTextField<String>(
              formControlName: TemplateFieldModelProps.title.name,
              decoration: TemplateFieldModelProps.title.inputDecor(context),
            ).formFieldPadding(),

            /// Field input type (Dropdown)
            ReactiveDropdownField<String>(
              formControlName: TemplateFieldModelProps.fieldType.name,
              decoration: TemplateFieldModelProps.fieldType.inputDecor(context),
              items: FieldType.values.map((type) {
                return DropdownMenuItem<String>(
                  value: type.name,
                  child: Text(type.name.titleCase),
                );
              }).toList(),
              onChanged: (control) => _onFieldTypeChange(control.value),
            ).formFieldPadding(),

            DefaultValueField(
              optionsControl: _optionsControl,
              fieldTypeControl: _fieldTypeControl,
            ).formFieldPadding(),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Flexible(
                  child: ReactiveDropdownField<bool>(
                    formControlName: TemplateFieldModelProps.isRequired.name,
                    decoration:
                        TemplateFieldModelProps.isRequired.inputDecor(context),
                    items: const [
                      DropdownMenuItem<bool>(value: true, child: Text('True')),
                      DropdownMenuItem<bool>(
                        value: false,
                        child: Text('False'),
                      ),
                    ],
                  ).paddingOnly(left: 16, top: 8, right: 8, bottom: 8),
                ),
                Flexible(
                  child: ReactiveTextField<String>(
                    formControlName: TemplateFieldModelProps.suffixText.name,
                    decoration:
                        TemplateFieldModelProps.suffixText.inputDecor(context),
                  ).paddingOnly(left: 8, top: 8, right: 16, bottom: 8),
                ),
              ],
            ),
            if (_showOptions)
              _TemplateFieldOptionSection(
                optionsControl: _optionsControl,
                onAddOption: _openOptionEditor,
                onOptionTap: _openOptionEditor,
                onRemoveOption: _onRemoveOption,
              ),
          ],
        ),
      ),
    );

    return UnsavedFormPopScope(
      forms: [form],
      child: scaffold,
    );
  }

  void _onFieldTypeChange(String? value) {
    if (value == null) return;
    final fieldType = FieldType.values.byName(value);
    setState(() {
      _showOptions = fieldNeedOptions.contains(fieldType);
    });
  }

  Future<void> _openOptionEditor([String? option]) async {
    final edited = await context.showInputDialog<String>(
      label: 'Option',
      title: 'Field Option',
      value: option,
    );

    if (edited != null) {
      setState(() {
        if (option == null) {
          _optionsControl.addSafe(edited);
        } else {
          _optionsControl.replaceSafe(option, edited);
        }
      });
    }
  }

  void _onRemoveOption(String option) {
    setState(() => _optionsControl.removeSafe(option));
  }
}

class _TemplateFieldOptionSection extends StatelessWidget {
  const _TemplateFieldOptionSection({
    required this.optionsControl,
    required this.onAddOption,
    required this.onRemoveOption,
    required this.onOptionTap,
  });

  final FormControl<List<String>> optionsControl;
  final VoidCallback onAddOption;
  final void Function(String) onRemoveOption;
  final void Function(String) onOptionTap;

  @override
  Widget build(BuildContext context) {
    final options = optionsControl.value ?? [];

    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SectionHeaderBar(
            title: S.of(context).option.pluralize(),
            trailingWidgets: [
              TextButton.icon(
                icon: const Icon(Icons.add),
                label: Text('${S.of(context).add} ${S.of(context).option}'),
                onPressed: onAddOption,
              ),
            ],
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: ListView.builder(
                itemBuilder: (_, index) {
                  final e = options[index];
                  return ListTile(
                    title: Text(e),
                    contentPadding: const EdgeInsets.only(left: 16),
                    visualDensity: VisualDensity.compact,
                    onTap: () => onOptionTap(e),
                    trailing: IconButton(
                      onPressed: () => onRemoveOption(e),
                      icon: const Icon(Icons.clear),
                    ),
                  );
                },
                itemCount: options.length,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
