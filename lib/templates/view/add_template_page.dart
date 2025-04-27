import 'package:auto_route/auto_route.dart';
import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:recase/recase.dart';
import 'package:ui_package/ui_package.dart';

import '../../core/app_vars.dart';
import '../../core/failure/app_failure.dart';
import '../../core/providers/providers.dart';
import '../../core/utils/functions.dart';
import '../../router/app_router.gr.dart';
import '../../user_profile/user_profile.dart';
import '../templates.dart';

@RoutePage()
class AddTemplatePage extends ConsumerStatefulWidget {
  final TemplateModel? existingTemplate;

  const AddTemplatePage({super.key, this.existingTemplate});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _AddTemplatePageState();
}

class _AddTemplatePageState extends ConsumerState<AddTemplatePage> {
  final _formKey = GlobalKey<FormBuilderState>();
  late TemplateModel templateModel;

  @override
  void initState() {
    super.initState();
    templateModel = (widget.existingTemplate != null)
        ? widget.existingTemplate!.toUnmanaged()
        : TemplateModelX.zero(userID: ref.read(authUserProvider).id);

    SchedulerBinding.instance.addPostFrameCallback((_) {
      _showSpecialitySelectionSheet();
    });
  }

  Future<void> _showSpecialitySelectionSheet() async {
    final userID = ref.read(authUserProvider).id;
    final speciality =
        ref.read(dbProvider).userCollection.getSingle(userID)?.speciality;
    if (speciality != null) return;
    final result = await AppVars.rootContext
        .showDraggableBottomActionSheet<SurgicalSpeciality>(
      actions: SurgicalSpeciality.values.map((e) {
        return BottomSheetTileModel<SurgicalSpeciality>(
          title: e.name.titleCase,
          value: e,
        );
      }).toList(),
      title: '${S.of(context).selectAction} ${S.of(context).speciality}',
    );

    if (result == null) {
      if (mounted) Navigator.of(context).pop(); // pop the calling page
    } else {
      // add speciality to use model
      ref.read(userProfileNotifierProvider.notifier).updateSpeciality(result);
    }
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
    }
  }

  Future<void> _saveTemplate() async {
    if (!(_formKey.currentState?.saveAndValidate() ?? true)) return;
    final values = _formKey.currentState!.value;

    templateModel = templateModel
      ..title = values['title'].toString()
      ..desc = values['desc'].toString()
      ..speciality = values['speciality'].toString()
      ..type = values['type'].toString();
    try {
      //if template version needs increase.
      if (widget.existingTemplate != null &&
          widget.existingTemplate != templateModel) {
        templateModel.versionID += 1;
        templateModel.id =
            '${templateModel.templateID}_v${templateModel.versionID}';
      }
      await ref
          .watch(templatesNotifierProvider.notifier)
          .addTemplate(templateModel);

      if (mounted) context.router.pop();
    } on Exception catch (e, st) {
      e.showFailureSnackBar(stackTrace: st);
    }
  }

  @override
  Widget build(BuildContext context) {
    final fieldsReorderableList = ReorderableListView.builder(
      itemCount: templateModel.fields.length,
      onReorder: (oldIndex, newIndex) {
        setState(() {
          if (newIndex > oldIndex) newIndex--;
          final field = templateModel.fields.removeAt(oldIndex);
          templateModel.fields.insert(newIndex, field);
          for (var i = 0; i < templateModel.fields.length; i++) {
            templateModel.fields[i] = templateModel.fields[i]..idx = i;
          }
        });
      },
      itemBuilder: (context, index) {
        final field = templateModel.fields[index];
        return ListTile(
          key: ValueKey(field.fieldID),
          title: Text(field.title ?? 'Untitled'),
          subtitle: Text(field.fieldInputType.name),
          onTap: () => _openFieldEditor(field),
          trailing: const Icon(Icons.drag_handle),
        );
      },
    );

    final addTemplateForm = FormBuilder(
      key: _formKey,
      child: Column(
        children: [
          FormBuilderTextField(
            name: 'title',
            decoration: InputDecoration(labelText: S.of(context).title),
            initialValue: templateModel.title,
          ),
          FormBuilderTextField(
            name: 'desc',
            decoration: InputDecoration(labelText: S.of(context).description),
            initialValue: templateModel.desc,
          ),
          // FormBuilderSelectionField(
          //     name: 'speciality',
          //     options: SurgicalSpeciality.values
          //         .map((e) =>
          //             RadioSelectOption(value: e, title: e.name.titleCase))
          //         .toList())
          // FormBuilderTextField(
          //   name: 'speciality',
          //   decoration: InputDecoration(labelText: S.of(context).speciality),
          //   initialValue: templateModel.speciality,
          // ),
          // FormBuilderTextField(
          //   name: 'type',
          //   decoration: InputDecoration(labelText: S.of(context).type),
          //   initialValue: templateModel.type,
          // ),
        ].intersperseWidget(const SizedBox(height: 16)).toList(),
      ),
    );

    final scaffold = Scaffold(
      appBar: AppBar(
        title: Text('${S.of(context).add} ${S.of(context).template}'),
        actions: [
          FormSaveButton(
            onPressed: _saveTemplate,
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: addTemplateForm,
          ),
          SectionHeaderBar(
            title: S.of(context).field.pluralize(),
            trailingWidgets: [
              TextButton.icon(
                icon: const Icon(Icons.add),
                label: Text('${S.of(context).add} ${S.of(context).field}'),
                onPressed: _openFieldEditor,
              ),
            ],
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: fieldsReorderableList,
            ),
          ),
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
