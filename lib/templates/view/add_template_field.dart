import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:ui_package/ui_package.dart';

class AddTemplateField extends ConsumerStatefulWidget {
  final TemplateFieldModel? field;

  const AddTemplateField({super.key, this.field});

  @override
  ConsumerState<AddTemplateField> createState() => _AddTemplateFieldState();
}

class _AddTemplateFieldState extends ConsumerState<AddTemplateField> {
  final _formKey = GlobalKey<FormBuilderState>();
  late TemplateFieldModel field;

  @override
  void initState() {
    super.initState();
    field = widget.field ?? TemplateFieldModelX.zero();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.field == null ? 'Add Field' : 'Edit Field'),
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: () {
              final formState = _formKey.currentState;
              if (formState?.saveAndValidate() ?? false) {
                final values = formState!.value;

                field
                  ..title = values['title'].toString()
                  ..description = values['description']?.toString()
                  ..suffixText = values['suffixText']?.toString()
                  // fixing this needs not much code
                  // ignore: avoid_bool_literals_in_conditional_expressions
                  ..isRequired = values['isRequired'] == true ? true : false;

                // TODO: Save or update field via provider or callback
                Navigator.of(context).pop(field);
              }
            },
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: FormBuilder(
          key: _formKey,
          child: ListView(
            children: [
              FormBuilderTextField(
                name: 'title',
                initialValue: field.title,
                decoration: const InputDecoration(labelText: 'Field Title'),
                validator: FormBuilderValidators.required(),
              ),
              FormBuilderTextField(
                name: 'description',
                initialValue: field.description,
                decoration: const InputDecoration(labelText: 'Description'),
              ),
              FormBuilderTextField(
                name: 'suffixText',
                initialValue: field.suffixText,
                decoration: const InputDecoration(labelText: 'Suffix Text'),
              ),
              FormBuilderSwitch(
                name: 'isRequired',
                title: const Text('Required Field'),
                initialValue: field.isRequired,
              ),
              const SizedBox(height: 24),
              // Add more field inputs here (data type, input type, options etc.)
            ].intersperseWidget(const SizedBox(height: 16)).toList(),
          ),
        ),
      ),
    );
  }
}
