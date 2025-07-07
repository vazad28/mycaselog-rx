import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:recase/recase.dart';
import 'package:ui_package/ui_package.dart';

import '../../../autocomplete/autocomplete.dart';
import '../../../core/app_mixins.dart';
import '../../../core/app_vars.dart';
import '../../../core/failure/logger.dart';
import '../../../support_data/support_data.dart';
import '../../add_case.dart';

class BasicDataForm extends ConsumerWidget with AppMixins {
  const BasicDataForm({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeFields = watchActiveFieldsList(ref);
    //print(activeFields);
    final form = ref.watch(basicDataFormGroupProvider);

    return ReactiveForm(
      formGroup: form,
      child: Column(
        spacing: AppSpacing.md,
        children: [
          const _SurgeryDateField(),
          const _DiagnosisSurgeryField(BasicDataModelProps.diagnosis),
          const _DiagnosisSurgeryField(BasicDataModelProps.surgery),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (activeFields.contains(ActivableCaseField.side))
                const Expanded(child: _SurgerySideField()),
              if (activeFields.contains(ActivableCaseField.side) &&
                  activeFields.contains(ActivableCaseField.ebl))
                const SizedBox(width: AppSpacing.md),
              if (activeFields.contains(ActivableCaseField.ebl))
                const Expanded(child: _EblField()),
            ],
          ),
          if (activeFields.contains(ActivableCaseField.location))
            const _SurgeryLocationField(),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Flexible(flex: 3, child: _AnesthesiaField()),
              if (activeFields.contains(ActivableCaseField.asa)) ...[
                const SizedBox(width: AppSpacing.md),
                const Expanded(child: _AsaField()),
              ],
            ],
          ),
          if (activeFields.contains(ActivableCaseField.anesthesiaBlock))
            const _AnesthesiaBlockField(),
          if (activeFields.contains(ActivableCaseField.assistants))
            const _AssistantsField(),
          const _CommentsField(),
        ],
      ),
    );
  }
}

/// ////////////////////////////////////////////////////////////////////
/// FORM FIELDS
/// ////////////////////////////////////////////////////////////////////

/// ----- Surgery Date -----
class _SurgeryDateField extends StatelessWidget {
  const _SurgeryDateField();

  @override
  Widget build(BuildContext context) {
    return ReactiveTimestampPicker(
      formControlName: BasicDataModelProps.surgeryDate.name,
      type: ReactiveTimestampPickerFieldType.dateTime,
      dateFormat: DateFormat('MMM dd, yyyy'),
      decoration: BasicDataModelProps.surgeryDate.inputDecor(context),
    );
  }
}

/// ---- Diagnosis and Surgery Field
class _DiagnosisSurgeryField extends ConsumerWidget {
  const _DiagnosisSurgeryField(this.field);

  final BasicDataModelProps field;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ReactiveTextField<String>(
      formControlName: field.name,
      decoration: field.inputDecor(context, showSuffix: true),
      readOnly: true,
      onTap: (control) async {
        final currValue = control.value;
        final res = await AppVars.rootContext.openAnimationModal<String?>(
          AutoCompletePage(
            query: currValue,
            searchCallback: (query) => ref
                .read(addCaseNotifierProvider.notifier)
                .autoCompleteData(query, field.name),
          ),
        );
        control.value = res;
      },
    );
  }
}

/// ----- ASA Field -----
class _AsaField extends StatelessWidget {
  const _AsaField();

  @override
  Widget build(BuildContext context) {
    return ReactiveDropdownField<String>(
      formControlName: BasicDataModelProps.asa.name,
      decoration: BasicDataModelProps.asa.inputDecorDropdown(context),
      items: ['1', '2', '3', '4']
          .map(
            (grade) => DropdownMenuItem(value: grade, child: Text(grade)),
          )
          .toList(),
    );
  }
}

/// ----- Location Field -----
class _SurgeryLocationField extends ConsumerWidget with AddCaseMixin {
  const _SurgeryLocationField();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locations = ref
        .watch(supportDataNotifierProvider.select((e) => e.surgeryLocations));
    logger.i(locations);

    final items = locations
        .map(
          (e) => RadioSelectOption(
            title: e.name?.titleCase ?? S.of(context).noData,
            value: e.name ?? S.of(context).noData,
          ),
        )
        .toList();

    // Create the key using location IDs
    final key = ValueKey(
      locations.map((e) => e.locationID).toList(),
    ); // .toList() ensures a concrete list for ValueKey comparison

    return ReactiveSingleSelectField(
      key: key,
      formControlName: BasicDataModelProps.location.name,
      decoration:
          BasicDataModelProps.location.inputDecor(context, showSuffix: true),
      items: items,
      title: S.of(context).location.pluralize(),
      titleAction: IconButton(
        onPressed: () async {
          final newLocation = await ref
              .watch(surgeryLocationEditorProvider)
              .show(context, ref, null);
          if (newLocation != null && !locations.contains(newLocation)) {}
        },
        icon: const Icon(Icons.add),
      ),
    );
  }
}

/// ----- Surgery Side -----
class _SurgerySideField extends StatelessWidget {
  const _SurgerySideField();

  @override
  Widget build(BuildContext context) {
    final name = BasicDataModelProps.side.name;
    return ReactiveDropdownField<String>(
      formControlName: name,
      decoration: context.inputDecorOutline(labelText: name.titleCase),
      items: S
          .of(context)
          .surgerySideList
          .split(',')
          .map(
            (e) => DropdownMenuItem<String>(value: e, child: Text(e.titleCase)),
          )
          .toList(),
    );
  }
}

/// ----- Ebl Field -----
class _EblField extends StatelessWidget {
  const _EblField();

  @override
  Widget build(BuildContext context) {
    return ReactiveTextField<int>(
      formControlName: BasicDataModelProps.ebl.name,
      keyboardType: TextInputType.number,
      decoration: BasicDataModelProps.ebl.inputDecor(context),
    );
  }
}

/// ----- Anesthesia Field -----
class _AnesthesiaField extends ConsumerWidget {
  const _AnesthesiaField();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    /// all options for radio screen
    final items = S
        .of(context)
        .anesthesiaTypes
        .split(',')
        .map((e) => RadioSelectOption(title: e.titleCase, value: e))
        .toList();

    return ReactiveSingleSelectField(
      title: BasicDataModelProps.anesthesia.name,
      formControlName: BasicDataModelProps.anesthesia.name,
      decoration:
          BasicDataModelProps.anesthesia.inputDecor(context, showSuffix: true),
      items: items,
    );
  }
}

/// ----- Anesthesia Block Field -----
class _AnesthesiaBlockField extends ConsumerWidget with AddCaseMixin {
  const _AnesthesiaBlockField();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = anesthesiaBlocks(ref)
        .map((e) => RadioSelectOption(title: e.titleCase, value: e))
        .toList();

    return ReactiveMultiSelectField(
      title: BasicDataModelProps.anesthesiaBlock.name,
      formControlName: BasicDataModelProps.anesthesiaBlock.name,
      decoration: BasicDataModelProps.anesthesiaBlock
          .inputDecor(context, showSuffix: true),
      items: items,
      titleAction: IconButton(
        onPressed: () {
          ref.watch(anesthesiaBlockEditorProvider).show(context, ref, null);
        },
        icon: const Icon(Icons.add),
      ),
    );
  }
}

/// ----- Assistants Field -----
class _AssistantsField extends ConsumerWidget with AddCaseMixin {
  const _AssistantsField();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final name = BasicDataModelProps.assistant.name;

    final assistantsList =
        ref.watch(supportDataNotifierProvider.select((e) => e.assistants));

    final items = assistantsList
        .map(
          (e) => RadioSelectOption(
            value: e.name?.titleCase ?? S.of(context).noData,
          ),
        )
        .toList();

    return ReactiveMultiSelectField(
      title: name,
      formControlName: name,
      decoration:
          BasicDataModelProps.assistant.inputDecor(context, showSuffix: true),
      items: items,
      titleAction: IconButton(
        onPressed: () {
          ref.watch(assistantEditorProvider).show(context, ref, null);
        },
        icon: const Icon(Icons.add),
      ),
    );
  }
}

/// ----- Comments Field -----
class _CommentsField extends StatelessWidget {
  const _CommentsField();

  @override
  Widget build(BuildContext context) {
    return ReactiveTextField<String>(
      formControlName: BasicDataModelProps.comments.name,
      decoration:
          BasicDataModelProps.comments.inputDecor(context, showSuffix: true),
      readOnly: true,
      maxLines: 4,
      minLines: 1,
      onTap: (control) {
        context
            .openAnimationModal<String?>(
          CaseComments(comments: control.value),
        )
            .then((value) {
          control
            ..value = value
            ..unfocus()
            ..updateValueAndValidity()
            ..markAsTouched();
        });
      },
    );
  }
}
