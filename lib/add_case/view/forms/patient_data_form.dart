part of '../tabs/basic_data_tab_view.dart';

class PatientDataForm extends ConsumerWidget {
  const PatientDataForm({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeFields = ref.watch(addCaseActiveFieldsProvider);
    final notifier = ref.watch(addCaseNotifierProvider.notifier);
    final formKey = notifier.patientFormKey;
    final caseModel = notifier.caseModel;

    final children = [
      Expanded(
        child: FormBuilderTextField(
          name: PatientDataModelProps.initials.name,
          decoration: PatientDataModelProps.initials.inputDecoration(),
        ),
      ),

      /// Gender field if in acrive fields
      if (activeFields.contains(ActivableCaseField.gender)) ...[
        Expanded(
          child: FormBuilderDropdown(
            name: PatientDataModelProps.gender.name,
            decoration: PatientDataModelProps.gender.inputDecoration(),
            items: S.current.genderList
                .split(',')
                .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                .toList(),
          ),
        ),
      ],

      /// Year of birth field
      if (activeFields.contains(ActivableCaseField.yob)) ...[
        Expanded(
          child: FormBuilderTextField(
            name: PatientDataModelProps.yob.name,
            decoration: PatientDataModelProps.yob.inputDecoration(),
            inputFormatters: <TextInputFormatter>[
              FilteringTextInputFormatter.digitsOnly,
            ],
            keyboardType: TextInputType.number,
          ),
        ),
      ],

      /// Gender field if in acrive fields
      if (activeFields.contains(ActivableCaseField.bmi)) ...[
        Expanded(
          child: FormBuilderTextField(
            name: PatientDataModelProps.bmi.name,
            decoration: PatientDataModelProps.bmi.inputDecoration(),
            inputFormatters: <TextInputFormatter>[
              FilteringTextInputFormatter.digitsOnly,
            ],
            keyboardType: TextInputType.number,
            valueTransformer: (value) => double.tryParse(value ?? ''),
          ),
        ),
      ],
    ];

    final childrensCount = children.length;

    final Widget child = LayoutBuilder(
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
    );

    return FormBuilder(
      key: formKey,
      initialValue: {
        'initials': caseModel.patientModel?.initials,
        'gender': caseModel.patientModel?.gender,
        'yob': caseModel.patientModel?.yob,
        'bmi': caseModel.patientModel?.bmi?.toString() ?? '',
      },
      child: child,
    );
  }
}
