part of 'add_case_provider.dart';

@riverpod
class TemplatedDataFormValues extends _$TemplatedDataFormValues {
  @override
  Map<String, dynamic> build() {
    final json = ref.watch(addCaseSeederProvider).requireValue.fieldValuesJson;
    final fieldValues = jsonDecode(json ?? '{}');

    return fieldValues as Map<String, dynamic>;
  }

  void update(Map<String, dynamic> updatedPreserved) {
    state = {...state, ...updatedPreserved};
  }
}

@riverpod
class TemplatedDataFormGroup extends _$TemplatedDataFormGroup {
  @override
  FormGroup build() {
    // Listen for template changes
    ref.listen<TemplateModel?>(currentCaseTemplateProvider, (prev, next) {
      if (prev?.templateID != next?.templateID && next != null) {
        // Save current values before changing state
        ref
            .read(templatedDataFormValuesProvider.notifier)
            .update(state.rawValue);

        // Now update form state
        state = _buildForm(next);
      }
    });

    final template = ref.read(currentCaseTemplateProvider);

    return _buildForm(template);
  }

  FormGroup _buildForm(TemplateModel? template) {
    if (template == null) return FormGroup({});

    final preservedValues = ref.read(templatedDataFormValuesProvider);

    final controls = <String, AbstractControl<Object?>>{};
    for (final field in template.fields) {
      final slug = field.slug;
      final type = field.fieldType;
      final initialValue = preservedValues[slug] ?? field.defaultValue;
      controls[slug] = _createControl(type, initialValue);
    }

    return FormGroup(controls);
  }

  /// we are ding this here so the ui widget can use watch on notifer and avoid using
  /// read on this provider to mark form dirty on form change
  void markAsDirty() => state.markAsDirty();

  // Helper function to create form controls based on field type
  static AbstractControl<Object?> _createControl(
    FieldType type,
    Object? initialValue,
  ) {
    switch (type) {
      case FieldType.text:
      case FieldType.number:
      case FieldType.date:
      case FieldType.dropdown:
      case FieldType.radio:
      case FieldType.select:
        return FormControl<String>(value: initialValue as String?);
      case FieldType.toggle:
        return FormControl<bool>(value: initialValue as bool?);
    }
  }
}

@riverpod
FormGroup basicDataFormGroup(Ref ref) {
  final caseModel = ref.watch(addCaseSeederProvider).requireValue;

  final controls = <String, AbstractControl<Object?>>{
    BasicDataModelProps.surgeryDate.name: FormControl<int>(
      value: caseModel.surgeryDate,
      validators: [Validators.required],
    ),
    BasicDataModelProps.diagnosis.name: FormControl<String>(
      value: caseModel.diagnosis,
      validators: [Validators.required],
    ),
    BasicDataModelProps.surgery.name: FormControl<String>(
      value: caseModel.surgery,
      validators: [Validators.required],
    ),
    BasicDataModelProps.anesthesia.name: FormControl<String>(
      value: caseModel.anesthesia,
      validators: [Validators.required],
    ),
    BasicDataModelProps.anesthesiaBlock.name: FormControl<List<String>>(
      value: caseModel.anesthesiaBlock,
      validators: [],
    ),
    BasicDataModelProps.asa.name: FormControl<String>(
      value: caseModel.asa,
      validators: [Validators.required],
    ),
    BasicDataModelProps.side.name: FormControl<String>(
      value: caseModel.side,
      validators: [Validators.required],
    ),
    BasicDataModelProps.ebl.name: FormControl<int>(
      value: caseModel.ebl,
      validators: [],
    ),
    BasicDataModelProps.assistant.name: FormControl<List<String>>(
      value: caseModel.assistant,
      validators: [],
    ),
    BasicDataModelProps.location.name: FormControl<String>(
      value: caseModel.location,
      validators: [Validators.required],
    ),
    BasicDataModelProps.comments.name: FormControl<String>(
      value: caseModel.comments,
      validators: [],
    ),
    BasicDataModelProps.icd.name: FormControl<String>(
      value: caseModel.icd,
      validators: [],
    ),
    BasicDataModelProps.cpt.name: FormControl<String>(
      value: caseModel.cpt,
      validators: [],
    ),
  };

  return FormGroup(controls);
}

@riverpod
class PatientDataFormGroup extends _$PatientDataFormGroup {
  @override
  FormGroup build() {
    final caseModel = ref.watch(addCaseSeederProvider).requireValue;

    return _createFormGroup(
      caseModel.patientModel ?? PatientModelX.zero(),
    );
  }

  /// update patient form group based on updated patient data from OCR
  void updatePatientDataForm(PatientModel patientModel) {
    state = _createFormGroup(patientModel);
  }

  FormGroup _createFormGroup(PatientModel patientModel) {
    final caseModel = ref.watch(addCaseSeederProvider).requireValue;
    final patientModel = caseModel.patientModel ?? PatientModelX.zero();

    final controls = <String, AbstractControl<Object?>>{
      PatientDataModelProps.id.name:
          FormControl<String>(value: patientModel.id),
      PatientDataModelProps.name.name: FormControl<String>(
        value: patientModel.name,
      ),
      PatientDataModelProps.mrn.name:
          FormControl<String>(value: patientModel.mrn),
      PatientDataModelProps.initials.name: FormControl<String>(
        value: patientModel.initials,
        validators: [Validators.required],
      ),
      PatientDataModelProps.yob.name: FormControl<String>(
        value: patientModel.yob,
        validators: [Validators.required, const BirthYearValidator()],
      ),
      PatientDataModelProps.bmi.name:
          FormControl<double>(value: patientModel.bmi),
      PatientDataModelProps.gender.name: FormControl<String>(
        value: patientModel.gender,
        validators: [Validators.required],
      ),
    };
    return FormGroup(controls);
  }
}

/// Validator that validates the control's value must be `true`.
class BirthYearValidator extends Validator<String> {
  const BirthYearValidator() : super();

  @override
  Map<String, dynamic>? validate(AbstractControl<String> control) {
    if (control.value == null) return {'required': true};

    final yobNumber = int.tryParse(control.value!);

    if (yobNumber == null) return {'parse error': true};

    final maxYob = int.parse(DateFormat('y').format(DateTime.now()));

    if (yobNumber < (maxYob - 100) || yobNumber > maxYob) {
      return {'${maxYob - 100} < year < $maxYob': true};
    }

    return null;
  }
}

// @riverpod
// FormGroup templatedDataFormGroup(Ref ref) {
//   final templateModel = ref.watch(currentCaseTemplateProvider);

//   if (templateModel == null) {
//     // return an empty form group if needed
//     return FormGroup({});
//   }

//   // final formValues =
//   //     ref.read(templatedDataFormGroupProvider); // assume you store values here

//   final controls = <String, AbstractControl<Object?>>{};

//   for (final field in templateModel.fields) {
//     final type = field.fieldType;
//     final slug = field.slug;
//     final initialValue = field.defaultValue;
//     controls[slug] = _createControl(type, initialValue);
//   }

//   return FormGroup(controls);
// }
