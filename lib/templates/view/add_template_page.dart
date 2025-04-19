import 'package:auto_route/auto_route.dart';
import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:ui_package/ui_package.dart';

import 'add_template_field.dart';

@RoutePage()
class AddTemplatePage extends StatefulWidget {
  final TemplateModel? existingTemplate;

  const AddTemplatePage({super.key, this.existingTemplate});

  @override
  State<AddTemplatePage> createState() => _AddTemplatePageState();
}

class _AddTemplatePageState extends State<AddTemplatePage> {
  final _formKey = GlobalKey<FormBuilderState>();
  late TemplateModel template;

  @override
  void initState() {
    super.initState();
    template = (widget.existingTemplate != null)
        ? widget.existingTemplate!.toUnmanaged()
        : TemplateModelX.zero();
  }

  void _openFieldEditor([TemplateFieldModel? field]) async {
    final edited = await showModalBottomSheet<TemplateFieldModel>(
      context: context,
      isScrollControlled: true,
      builder: (_) => AddTemplateField(field: field),
    );
    if (edited != null) {
      setState(() {
        if (!template.fields.any((f) => f.fieldID == edited.fieldID)) {
          template.fields.add(edited);
        } else {
          final index =
              template.fields.indexWhere((f) => f.fieldID == edited.fieldID);
          template.fields[index] = edited;
        }
      });
    }
  }

  void _saveTemplate() {
    if (_formKey.currentState?.saveAndValidate() ?? false) {
      final values = _formKey.currentState!.value;
      template = template
        ..title = values['title'].toString()
        ..desc = values['desc'].toString()
        ..speciality = values['speciality'].toString()
        ..type = values['type'].toString();

      context.router.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Template'),
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: _saveTemplate,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            FormBuilder(
              key: _formKey,
              child: Column(
                children: [
                  FormBuilderTextField(
                    name: 'title',
                    decoration: const InputDecoration(labelText: 'Title'),
                    initialValue: template.title,
                  ),
                  FormBuilderTextField(
                    name: 'desc',
                    decoration: const InputDecoration(labelText: 'Description'),
                    initialValue: template.desc,
                  ),
                  FormBuilderTextField(
                    name: 'speciality',
                    decoration: const InputDecoration(labelText: 'Speciality'),
                    initialValue: template.speciality,
                  ),
                  FormBuilderTextField(
                    name: 'type',
                    decoration: const InputDecoration(labelText: 'Type'),
                    initialValue: template.type,
                  ),
                ].intersperseWidget(const SizedBox(height: 16)).toList(),
              ),
            ),
            const SizedBox(height: 16),
            const Text('Fields', style: TextStyle(fontWeight: FontWeight.bold)),
            Expanded(
              child: ReorderableListView.builder(
                //physics: const NeverScrollableScrollPhysics(),
                itemCount: template.fields.length,
                onReorder: (oldIndex, newIndex) {
                  setState(() {
                    if (newIndex > oldIndex) newIndex--;
                    final field = template.fields.removeAt(oldIndex);
                    template.fields.insert(newIndex, field);
                    for (var i = 0; i < template.fields.length; i++) {
                      template.fields[i] = template.fields[i]..idx = i;
                    }
                  });
                },
                itemBuilder: (context, index) {
                  final field = template.fields[index];
                  return ListTile(
                    key: ValueKey(field.fieldID),
                    title: Text(field.title ?? 'Untitled'),
                    subtitle: Text(field.fieldInputType.name),
                    onTap: () => _openFieldEditor(field),
                    trailing: const Icon(Icons.drag_handle),
                  );
                },
              ),
            ),
            ElevatedButton.icon(
              icon: const Icon(Icons.add),
              label: const Text('Add Field'),
              onPressed: _openFieldEditor,
            ),
          ],
        ),
      ),
    );
  }
}
