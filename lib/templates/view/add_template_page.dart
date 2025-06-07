import 'package:auto_route/auto_route.dart';
import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:recase/recase.dart';
import 'package:ui_package/ui_package.dart';

import '../../core/app_vars.dart';
import '../../core/providers/providers.dart';
import '../../core/widgets/unsaved_form_pop_scope.dart';
import '../../router/app_router.gr.dart';
import '../../user_profile/user_profile.dart';
import '../templates.dart';

@RoutePage()
class AddTemplatePage extends ConsumerStatefulWidget {
  const AddTemplatePage({super.key, this.templateModel});
  final TemplateModel? templateModel;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _AddTemplatePageState();
}

FormGroup _buildTemplateForm(TemplateModel templateModel) {
  return FormGroup({
    TemplateModelProps.title.name: FormControl<String>(
      value: templateModel.title,
      validators: [const RequiredValidator()],
    ),
    TemplateModelProps.desc.name:
        FormControl<String>(value: templateModel.desc),
  });
}

class _AddTemplatePageState extends ConsumerState<AddTemplatePage> {
  late TemplateModel templateModel;
  late FormGroup form;
  bool initialized = false;

  @override
  void initState() {
    super.initState();

    if (widget.templateModel != null) {
      templateModel = widget.templateModel!.toUnmanaged();
      _initializeForm();
    } else {
      SchedulerBinding.instance.addPostFrameCallback((_) {
        _seedTemplateModel();
      });
    }
  }

  Future<SurgicalSpeciality?> _showSpecialitySelectionSheet() {
    return AppVars.rootContext
        .showDraggableBottomActionSheet<SurgicalSpeciality>(
      actions: SurgicalSpeciality.values.map((e) {
        return BottomSheetTileModel<SurgicalSpeciality>(
          title: e.name.titleCase,
          value: e,
        );
      }).toList(),
      title: '${S.of(context).selectAction} ${S.of(context).speciality}',
    );
  }

  Future<void> _openFieldEditor([TemplateFieldModel? field]) async {
    final edited = await context.router
        .push<TemplateFieldModel>(AddTemplateFieldRoute(field: field));

    if (edited != null) {
      setState(() {
        if (!templateModel.fields.any((f) => f.fieldID == edited.fieldID)) {
          templateModel.fields.add(edited);
        } else {
          final index = templateModel.fields
              .indexWhere((f) => f.fieldID == edited.fieldID);
          templateModel.fields[index] = edited;
        }
      });
      form.markAsDirty(); //important for form warning
    }
  }

  void _onFieldRemove(TemplateFieldModel modelToRemove) {
    final index = templateModel.fields
        .indexWhere((f) => f.fieldID == modelToRemove.fieldID);
    setState(() {
      if (index == -1) return;
      templateModel.fields.removeAt(index);
      form.markAsDirty(); //important for form warning
    });
  }

  Future<void> _saveTemplate() async {
    if (!form.valid) return form.markAllAsTouched();

    final json = {...templateModel.toJson(), ...form.value};
    final newTemplateModel = TemplateModelX.fromJson(json);
    if (newTemplateModel.speciality == null) throw Exception('No speciality');
    await ref
        .watch(templatesNotifierProvider.notifier)
        .addTemplate(newTemplateModel)
        .then((res) {
      if (mounted) Navigator.of(context).pop();
    });

    debugPrint(newTemplateModel.toJson().toString());
  }

  @override
  Widget build(BuildContext context) {
    final scaffold = Scaffold(
      appBar: AppBar(
        title: Text('${S.of(context).add} ${S.of(context).template}'),
        actions: [
          FormSaveButton(
            onPressed: _saveTemplate,
          ),
        ],
      ),
      body: !initialized
          ? const Loading()
          : ReactiveForm(
              formGroup: form,
              child: Column(
                children: [
                  _TemplateFormFields(form: form),
                  _TemplateFieldsSection(
                    fields: templateModel.fields,
                    onAddField: _openFieldEditor,
                    onFieldTap: _openFieldEditor,
                    onFieldRemove: _onFieldRemove,
                  ),
                ],
              ),
            ),
    );

    return UnsavedFormPopScope(
      form: initialized ? form : FormGroup({}),
      child: scaffold,
    );
  }

  void _initializeForm() {
    setState(() {
      form = _buildTemplateForm(templateModel);
      initialized = true;
    });
  }

  void _seedTemplateModel() {
    final userID = ref.read(authUserProvider).id;
    final speciality =
        ref.read(dbProvider).userCollection.getSingle(userID)?.speciality;

    if (speciality != null) {
      templateModel =
          TemplateModelX.zero(userID: userID, speciality: speciality);
      _initializeForm();
    } else {
      _showSpecialitySelectionSheet().then((result) {
        if (result == null) {
          if (mounted) Navigator.of(context).pop();
          return; // pop the calling page
        }
        ref
            .watch(userProfileNotifierProvider.notifier)
            .updateSpeciality(result);

        templateModel =
            TemplateModelX.zero(userID: userID, speciality: result.name);
        _initializeForm();
      });
    }
  }
}

class _TemplateFormFields extends StatelessWidget {
  const _TemplateFormFields({required this.form});

  final FormGroup form;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ReactiveTextField<String>(
          formControlName: TemplateModelProps.title.name,
          decoration: TemplateModelProps.title.inputDecor(context),
          onTapOutside: (_) => primaryFocus?.unfocus(),
        ).formFieldPadding(),
        ReactiveTextField<String>(
          formControlName: TemplateModelProps.desc.name,
          decoration: TemplateModelProps.desc.inputDecor(context),
          onTapOutside: (_) => primaryFocus?.unfocus(),
        ).formFieldPadding(),
        const SizedBox(height: AppSpacing.sm),
      ],
    );
  }
}

class _TemplateFieldsList extends StatelessWidget {
  const _TemplateFieldsList({
    required this.fields,
    required this.onFieldTap,
  });

  final List<TemplateFieldModel> fields;
  final void Function(TemplateFieldModel) onFieldTap;

  @override
  Widget build(BuildContext context) {
    return ReorderableListView.builder(
      itemCount: fields.length,
      onReorder: (oldIndex, newIndex) {
        if (newIndex > oldIndex) newIndex--;
        final field = fields.removeAt(oldIndex);
        fields.insert(newIndex, field);
        for (var i = 0; i < fields.length; i++) {
          fields[i] = fields[i]..idx = i;
        }
      },
      itemBuilder: (context, index) {
        final field = fields[index];
        return ListTile(
          key: ValueKey(field.fieldID),
          visualDensity: VisualDensity.compact,
          title: Text(field.title ?? 'Untitled'),
          subtitle: Text(field.fieldType.name),
          onTap: () => onFieldTap(field),
          trailing: const Icon(Icons.drag_handle),
        );
      },
    );
  }
}

class _TemplateFieldsSection extends StatelessWidget {
  const _TemplateFieldsSection({
    required this.fields,
    required this.onAddField,
    required this.onFieldTap,
    required this.onFieldRemove,
  });

  final List<TemplateFieldModel> fields;
  final VoidCallback onAddField;
  final void Function(TemplateFieldModel) onFieldTap;
  final void Function(TemplateFieldModel) onFieldRemove;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          SectionHeaderBar(
            title: S.of(context).field.pluralize(),
            trailingWidgets: [
              TextButton.icon(
                icon: const Icon(Icons.add),
                label: Text('${S.of(context).add} ${S.of(context).field}'),
                onPressed: onAddField,
              ),
            ],
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: _TemplateFieldsList(
                fields: fields,
                onFieldTap: onFieldTap,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
