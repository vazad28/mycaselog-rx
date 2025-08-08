import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:ui_package/ui_package.dart';

import '../../core/app_annotations.dart';
import '../../core/app_mixins.dart';
import '../../core/app_vars.dart';
import '../../core/failure/app_failure_extension.dart';
import '../../core/providers/providers.dart';
import '../../core/widgets/unsaved_form_pop_scope.dart';
import '../templates.dart';

class AddTemplatePage extends ConsumerStatefulWidget {
  const AddTemplatePage({required this.templateID, super.key});

  final String templateID;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _AddTemplatePageState();
}

class _AddTemplatePageState extends ConsumerState<AddTemplatePage> {
  late TemplateModel templateModel;
  late FormGroup form;
  bool initialized = false;

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      seed();
    });
  }

  void seed() {
    try {
      final userID = ref.watch(authUserProvider).id;
      final model =
          ref.read(dbProvider).templatesCollection.getSingle(widget.templateID);

      setState(() {
        templateModel = model?.toUnmanaged() ??
            TemplateModelX.zero(
              userID: userID,
              speciality: SurgicalSpeciality.noSpeciality.name,
            );
        form = _buildTemplateForm(templateModel);
        initialized = true;
      });
    } on Exception catch (e) {
      e.toAppFailure().showSnackBar();
    }
  }

  FormGroup _buildTemplateForm(TemplateModel templateModel) {
    return FormGroup({
      TemplateModelProps.title.name: FormControl<String>(
        value: templateModel.title,
        validators: [const RequiredValidator()],
      ),
      TemplateModelProps.speciality.name: FormControl<String>(
        value: templateModel.speciality,
        validators: [const RequiredValidator()],
      ),
      TemplateModelProps.desc.name:
          FormControl<String>(value: templateModel.desc),
    });
  }

  Future<void> _openFieldEditor([TemplateFieldModel? field]) async {
    final edited =
        await AppVars.rootContext.openAnimationModal<TemplateFieldModel?>(
      AddTemplateFieldPage(field: field),
    );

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
          FormSaveButton(onPressed: _saveTemplate),
        ],
      ),
      body: !initialized
          ? const Loading()
          : Column(
              children: [
                ReactiveForm(
                  formGroup: form,
                  child: const _TemplateFormFields(),
                ),
                _TemplateFieldsSection(
                  fields: templateModel.fields,
                  onAddField: _openFieldEditor,
                  onFieldTap: _openFieldEditor,
                  onFieldRemove: _onFieldRemove,
                ),
              ],
            ),
    );

    return UnsavedFormPopScope(
      form: initialized ? form : FormGroup({}),
      child: scaffold,
    );
  }
}

class _TemplateFormFields extends ConsumerWidget with AppMixins {
  const _TemplateFormFields();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      children: [
        ReactiveTextField<String>(
          formControlName: TemplateModelProps.title.name,
          decoration: TemplateModelProps.title.inputDecor(context),
          onTapOutside: (_) => primaryFocus?.unfocus(),
        ).formFieldPadding(),
        ReactiveSingleSelectField<SurgicalSpeciality>(
          title: UserModelProps.speciality.name,
          decoration:
              UserModelProps.speciality.inputDecor(context, showSuffix: true),
          items: SurgicalSpeciality.values,
          itemTitleBuilder: (e) => e.name.camelToTitleCase,
          valueToString: (value) => value.name,
          formControlName: UserModelProps.speciality.name,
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
    required this.onFieldRemove, // New callback
  });

  final List<TemplateFieldModel> fields;
  final void Function(TemplateFieldModel) onFieldTap;
  final void Function(TemplateFieldModel) onFieldRemove; // New callback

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
        return Dismissible(
          key: ValueKey(field.fieldID),
          direction:
              DismissDirection.endToStart, // Only swipe from right to left
          background: Container(
            color: Colors.red,
            alignment: Alignment.centerRight,
            child: const Icon(Icons.delete, color: Colors.white),
          ),
          confirmDismiss: (direction) =>
              context.showConfirmDialog(S.of(context).contentHardDeleteWarning),
          onDismissed: (direction) {
            onFieldRemove(field);
          },
          child: ListTile(
            visualDensity: VisualDensity.compact,
            title: Text(field.title ?? 'Untitled'),
            subtitle: Text(field.fieldType.name),
            onTap: () => onFieldTap(field),
            trailing: const Icon(Icons.drag_handle),
          ),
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
                onFieldRemove: onFieldRemove,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
