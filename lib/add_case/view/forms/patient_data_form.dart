import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:ocr_package/ocr_package.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:recase/recase.dart';
import 'package:ui_package/ui_package.dart';

import '../../../core/app_mixins.dart';
import '../../../core/app_vars.dart';
import '../../../core/providers/providers.dart';
import '../../../settings/settings.dart';
import '../../add_case.dart';

class PatientDataForm extends ConsumerWidget with AppMixins {
  const PatientDataForm({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeFieldsList = watchActiveFieldsList(ref);

    final form = ref.watch(patientDataFormGroupProvider);

    final caseModel = ref.watch(addCaseSeederProvider).requireValue;

    final children = [
      /// Name initial field
      Expanded(
          child: Stack(
        alignment: Alignment.centerRight,
        children: [
          _PatientNameField(form: form),
          RawMaterialButton(
            padding: const EdgeInsets.all(AppSpacing.md),
            fillColor: Theme.of(context).colorScheme.primaryContainer,
            elevation: 4,
            constraints: const BoxConstraints(minWidth: 24, minHeight: 24),
            shape: const CircleBorder(),
            onPressed: () {
              final patientModel = caseModel.patientModel;
              if (patientModel == null) return;
              context
                  .openAnimationModal<PatientModel?>(
                SahLabelOcr<PatientModel>(model: patientModel),
              )
                  .then((patientModel) {
                if (patientModel == null) return;
                ref
                    .watch(patientDataFormGroupProvider.notifier)
                    .updatePatientDataForm(patientModel);
              });
            },
            child: Icon(
              Icons.scanner,
              color: Theme.of(context).colorScheme.onPrimaryContainer,
            ),
          ),
        ],
      )),

      /// Gender field if in acrive fields
      if (activeFieldsList.contains(ActivableCaseField.gender)) ...[
        const Expanded(child: _PatientGenderField()),
      ],

      /// Year of birth field
      if (activeFieldsList.contains(ActivableCaseField.yob)) ...[
        const Expanded(child: _PatientYobField()),
      ],

      /// Gender field if in acrive fields
      if (activeFieldsList.contains(ActivableCaseField.bmi)) ...[
        const Expanded(child: _PatientBmiField()),
      ],
    ];

    final childrensCount = children.length;

    final Widget child = ColoredBox(
      color: context.colorScheme.surface,
      child: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth > 500 || children.length < 4) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: (children as List<Widget>)
                  .intersperse(
                    const SizedBox(
                      width: AppSpacing.sm,
                    ),
                  )
                  .toList(),
            );
          } else {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    children[0],
                    if (childrensCount > 1) HorizontalSpacer.md,
                    children[1],
                  ],
                ),
                if (children.length > 2) VerticalSpacer.md,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    children[2],
                    if (childrensCount > 3) HorizontalSpacer.md,
                    children[3],
                  ],
                ),
              ],
            );
          }
        },
      ),
    );

    return ReactiveForm(
      key: ObjectKey(form),

      /// important else the vies does not update on OCR
      formGroup: form,
      child: child,
    );
  }
}

/// ////////////////////////////////////////////////////////////////////
/// FIELDS
/// ////////////////////////////////////////////////////////////////////
/// ----- Patient name field -----
class _PatientNameField extends ConsumerWidget {
  const _PatientNameField({
    required this.form,
  });

  final FormGroup form;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ReactiveTextField<String>(
      formControlName: PatientDataModelProps.initials.name,
      // decoration: PatientDataModelProps.initials.inputDecor(
      //   context,
      //   showSuffix: true,
      // ),
      decoration: context.inputDecorOutline(
        labelText: PatientDataModelProps.initials.name.titleCase,
        hintText: PatientDataModelProps.initials.name.sentenceCase,
        //contentPadding: EdgeInsets.all(AppSpacing.lg),
      ),
      // suffix: SizedBox(
      //     width: 26,
      //     height: 26,
      //     child: GestureDetector(
      //         onTap: () {
      //           final caseModel =
      //               ref.watch(addCaseSeederProvider).requireValue;
      //           final patientModel = caseModel.patientModel;
      //           if (patientModel == null) return;
      //           // context
      //           //     .openModalScreen<PatientModel?>(
      //           //   SahLabelOcr<PatientModel>(model: patientModel),
      //           // )
      //           //     .then((patientModel) {
      //           //   if (patientModel == null) return;
      //           //   updatePatientDataForm(ref, patientModel);
      //           // });
      //         },
      //         child: Icon(Icons.scanner, size: 24)))),
      readOnly: true,
      onTap: (control) async {
        try {
          /// check local auth if not debug mode
          if (buildMode == BuildMode.release &&
              ref.read(settingsNotifierProvider).localAuthEnabled) {
            final authenticated =
                await ref.read(dialogServiceProvider).localAuth();
            if (!authenticated) return;
          }

          if (!AppVars.rootContext.mounted) return;

          final editedData = await AppVars.rootContext
              .openAnimationModal<Map<String, Object?>?>(
            const AddPatientModal(),
          );

          if (editedData == null) return;

          control.value =
              (editedData['name'] as String?)?.initials.toUpperCase();
          form.control(PatientDataModelProps.name.name).value =
              editedData['name'] as String?;
          form.control(PatientDataModelProps.mrn.name).value =
              editedData['mrn'] as String?;
        } on Exception catch (err) {
          ref.watch(dialogServiceProvider).showSnackBar('err: $err');
        }
      },
    );
  }
}

/// ----- Patient  Gender  Field -----
class _PatientGenderField extends StatelessWidget {
  const _PatientGenderField();

  @override
  Widget build(BuildContext context) {
    return ReactiveDropdownField<String>(
      formControlName: PatientDataModelProps.gender.name,
      decoration: PatientDataModelProps.gender.inputDecorDropdown(context),
      items: S.current.genderList
          .split(',')
          .map((e) => DropdownMenuItem(value: e, child: Text(e)))
          .toList(),
    );
  }
}

/// ----- Patient Year of Birth  Field -----
class _PatientYobField extends StatelessWidget {
  const _PatientYobField();

  @override
  Widget build(BuildContext context) {
    final name = PatientDataModelProps.yob.name;
    return ReactiveTextField<String>(
      formControlName: name,
      decoration: context.inputDecorOutline(
        labelText: name.titleCase,
        hintText: 'Birth year'.hardcoded,
      ),
      inputFormatters: <TextInputFormatter>[
        FilteringTextInputFormatter.digitsOnly,
      ],
      keyboardType: TextInputType.number,
    );
  }
}

/// ----- BMI field -----
class _PatientBmiField extends StatelessWidget {
  const _PatientBmiField();

  @override
  Widget build(BuildContext context) {
    final name = PatientDataModelProps.bmi.name;
    return ReactiveTextField<double>(
      formControlName: name,
      decoration: context.inputDecorOutline(labelText: name.titleCase),
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
    );
  }
}
