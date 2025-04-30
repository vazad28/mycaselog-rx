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
    state = updatedPreserved;
  }
}

AbstractControl<Object?> createControl(FieldType type, dynamic initialValue) {
  switch (type) {
    case FieldType.text:
      return FormControl<String>(value: initialValue as String?);
    case FieldType.number:
      return FormControl<String>(value: initialValue?.toString());
    case FieldType.date:
      return FormControl<DateTime>(value: initialValue as DateTime?);
    case FieldType.toggle:
      return FormControl<bool>(value: initialValue as bool? ?? false);
    case FieldType.radio:
    case FieldType.select:
    case FieldType.dropdown:
      return FormControl<String>(value: initialValue as String?);
  }
}

@riverpod
FormGroup templatedDataFormGroup(Ref ref) {
  final templateModel = ref.watch(currentCaseTemplateProvider);
  final preservedValues = ref.watch(templatedDataFormValuesProvider);

  final controls = <String, AbstractControl<Object?>>{};

  if (templateModel == null) return FormGroup({});

  for (final field in templateModel.fields) {
    final slug = field.slug; // or name/id
    final type = field.fieldType;

    final previousValue = preservedValues[slug];
    controls[slug] = createControl(type, previousValue);
  }

  final form = FormGroup(controls);

  // Listen for changes and update preserved values
  form.valueChanges.listen((newValues) {
    if (newValues == null) return;
    final updatedPreserved = {...ref.read(templatedDataFormValuesProvider)}
      ..addAll(newValues as Map<String, dynamic>); // overwrite with new values

    ref.read(templatedDataFormValuesProvider.notifier).update(updatedPreserved);
  });

  return form;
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
    BasicDataModelProps.anesthesiaBlock.name: FormControl<String>(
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
FormGroup patientDataFormGroup(Ref ref) {
  final caseModel = ref.watch(addCaseSeederProvider).requireValue;
  final patientModel = caseModel.patientModel ?? PatientModelX.zero();

  final controls = <String, AbstractControl<Object?>>{
    PatientDataModelProps.patientID.name:
        FormControl<String>(value: patientModel.id),
    PatientDataModelProps.crypt.name:
        FormControl<String>(value: patientModel.crypt),
    PatientDataModelProps.name.name: FormControl<String>(
      value: patientModel.name,
    ),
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
// FormGroup templatedDataFormGroup (Ref ref) {
//   final templateModel = ref.watch(currentCaseTemplateProvider);

//   if (templateModel == null) {
//     // return an empty form group if needed
//     return FormGroup({});
//   }

//   final formValues = ref.watch(formValuesProvider); // assume you store values here

//   final controls = <String, AbstractControl<Object?>>{};

//   for (final field in templateModel.fields) {
//     final fieldName = field.name; // or id, whatever unique
//     final fieldType = field.type; // your FieldType enum
//     final initialValue = formValues[fieldName];

//     controls[fieldName] = createControl(fieldType, initialValue);
//   }

//   return FormGroup(controls);
// });
