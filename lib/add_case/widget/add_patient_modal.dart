import 'package:auto_route/auto_route.dart';
import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:recase/recase.dart';
import 'package:ui_package/ui_package.dart';

import '../../core/widgets/unsaved_form_pop_scope.dart';
import '../add_case.dart';

/// AddPatientModal ROOT Widget
class AddPatientModal extends ConsumerStatefulWidget {
  const AddPatientModal({
    super.key,
    //this.patientModel,
  });

  //final PatientModel? patientModel;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _AddPatientModalController();
}

/// AddPatientModal CONTROLLER Widget
class _AddPatientModalController extends ConsumerState<AddPatientModal>
    with AddCaseMixin {
  late PatientModel patientModel;

  /// Placeholder  variable for our form
  late FormGroup form;

  @override
  void initState() {
    form = createFormGroup();

    super.initState();
  }

  /// controller methods
  FormGroup createFormGroup() {
    final groupProvider = ref.read(patientDataFormGroupProvider);
    final controls = <String, AbstractControl<Object?>>{
      PatientDataModelProps.name.name: FormControl<String>(
        value: groupProvider.control(PatientDataModelProps.name.name).value
            as String?,
        validators: [Validators.required],
      ),
      PatientDataModelProps.mrn.name: FormControl<String>(
        value: groupProvider.control(PatientDataModelProps.mrn.name).value
            as String?,
        validators: [Validators.required],
      ),
    };
    return FormGroup(controls);
  }

  Future<void> onPop(BuildContext context) async {
    if (!form.dirty) {
      if (context.mounted) Navigator.of(context).pop();
      return;
    }

    final shouldPop = await context.showUnsavedChangesDialog();
    if (shouldPop && context.mounted) Navigator.of(context).pop();
  }

  /// controller methods
  void submit() {
    /// validate and if not valid abort
    if (form.invalid) {
      // marks all children as touched
      form.markAllAsTouched();

      return;
    }

    context.pop(form.value);
  }

  @override
  Widget build(BuildContext context) {
    final formWidget = Column(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: AppSpacing.md,
      children: <Widget>[
        Text(
          'Patient Details'.hardcoded,
          style: context.textTheme.titleLarge,
        ),
        const SizedBox(height: AppSpacing.sm),
        ReactiveTextField<String>(
          formControlName: PatientDataModelProps.name.name,
          keyboardType: TextInputType.name,
          textCapitalization: TextCapitalization.words,
          textInputAction: TextInputAction.next,
          autofocus: true,
          decoration: PatientDataModelProps.name.inputDecor(context),
        ),
        ReactiveTextField<String>(
          formControlName: PatientDataModelProps.mrn.name,
          keyboardType: TextInputType.text,
          textInputAction: TextInputAction.next,
          decoration: PatientDataModelProps.mrn.inputDecor(context),
        ),
        FormSubmitButtonBar(
          key: const Key('__patient_data_form_submit_button_bar__'),
          onSubmit: submit,
          onCancel: () => onPop(context),
          buttonText: S.of(context).submit.titleCase,
        ),
      ],
    );

    final body = ConstrainedCenteredWidget(
        child: ReactiveForm(
      formGroup: form,
      child: formWidget,
    ),);

    return UnsavedFormPopScope(
      form: form,
      child: Scaffold(body: body),
    );
  }
}
