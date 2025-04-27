part of '../tabs/basic_data_tab_view.dart';

class BasicDataForm extends ConsumerWidget {
  const BasicDataForm({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeFields = ref.watch(addCaseActiveFieldsProvider);
    final notifier = ref.watch(addCaseNotifierProvider.notifier);

    final formKey = notifier.basicFormKey;
    final caseModel = notifier.caseModel;

    return FormBuilder(
      key: formKey,
      initialValue: {
        'surgeryDate': caseModel.surgeryDate,
        'diagnosis': caseModel.diagnosis,
        'surgery': caseModel.surgery,
        'anesthesia': caseModel.anesthesia,
        'anesthesiaBlock': caseModel.anesthesiaBlock,
        'asa': caseModel.asa,
        'bmi': caseModel.patientModel?.bmi.toString(),
        'side': caseModel.side,
        'ebl': caseModel.ebl.toString(),
        'assistant': caseModel.assistant.join(','),
        'location': caseModel.location,
        'comments': caseModel.comments,
        'icd': caseModel.icd,
        'cpt': caseModel.cpt,
      },
      child: Column(
        spacing: AppSpacing.md,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Flexible(
                flex: 3,
                child: SurgeryDateTimeField(
                  initialTimestamp: caseModel.surgeryDate,
                ),
              ),
              if (activeFields.contains(ActivableCaseField.asa))
                const SizedBox(width: AppSpacing.md),
              if (activeFields.contains(ActivableCaseField.asa))
                Flexible(
                  child: FormBuilderTextField(
                    name: BasicDataModelProps.asa.name,
                    decoration: BasicDataModelProps.asa.inputDecoration(),
                    keyboardType: TextInputType.number,
                  ),
                ),
            ],
          ),
          FormBuilderTextField(
            name: BasicDataModelProps.diagnosis.name,
            decoration:
                BasicDataModelProps.diagnosis.inputDecoration(showSuffix: true),
            readOnly: true,
            onTap: () {
              final currentState = formKey.currentState;
              if (currentState != null) {
                final currentValue = currentState
                    .fields[BasicDataModelProps.diagnosis.name]
                    ?.value as String?;
                AppVars.rootContext
                    .openAnimationModal<String?>(
                      AutoCompletePage(
                        query: currentValue,
                        searchCallback: (String? query) => ref
                            .watch(addCaseNotifierProvider.notifier)
                            .autoCompleteData(
                                query, BasicDataModelProps.surgery.name),
                      ),
                    )
                    .then(
                      (res) => currentState
                          .fields[BasicDataModelProps.diagnosis.name]
                          ?.didChange(res),
                    );
              }
            },
          ),
          FormBuilderTextField(
            name: BasicDataModelProps.surgery.name,
            decoration:
                BasicDataModelProps.surgery.inputDecoration(showSuffix: true),
            readOnly: true,
            onTap: () {
              final currentState = formKey.currentState;
              if (currentState != null) {
                final currentValue = currentState
                    .fields[BasicDataModelProps.surgery.name]?.value as String?;
                AppVars.rootContext
                    .openAnimationModal<String?>(
                      AutoCompletePage(
                        query: currentValue,
                        searchCallback: (String? query) => ref
                            .watch(addCaseNotifierProvider.notifier)
                            .autoCompleteData(
                                query, BasicDataModelProps.surgery.name),
                      ),
                    )
                    .then(
                      (res) => currentState
                          .fields[BasicDataModelProps.diagnosis.name]
                          ?.didChange(res),
                    );
              }
            },
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (activeFields.contains(ActivableCaseField.side))
                Expanded(
                  child: FormBuilderDropdown<String>(
                    name: BasicDataModelProps.side.name,
                    decoration: BasicDataModelProps.side.inputDecoration(),
                    items: [
                      S.of(context).left,
                      S.of(context).right,
                      S.of(context).na
                    ]
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                  ),
                ),
              if (activeFields.contains(ActivableCaseField.side) &&
                  activeFields.contains(ActivableCaseField.ebl))
                const SizedBox(width: AppSpacing.md),
              if (activeFields.contains(ActivableCaseField.ebl))
                Expanded(
                  child: FormBuilderTextField(
                    name: BasicDataModelProps.ebl.name,
                    decoration: BasicDataModelProps.ebl.inputDecoration(),
                    keyboardType: TextInputType.number,
                    valueTransformer: (value) => int.tryParse(value ?? ''),
                  ),
                ),
            ],
          ),
          if (activeFields.contains(ActivableCaseField.location))
            FormBuilderTextField(
                name: BasicDataModelProps.location.name,
                decoration: BasicDataModelProps.location.inputDecoration()),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: FormBuilderTextField(
                    name: BasicDataModelProps.anesthesia.name,
                    decoration:
                        BasicDataModelProps.anesthesia.inputDecoration()),
              ),
              if (activeFields
                  .contains(ActivableCaseField.anesthesiaBlock)) ...[
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: FormBuilderTextField(
                    name: BasicDataModelProps.anesthesiaBlock.name,
                    decoration:
                        BasicDataModelProps.anesthesiaBlock.inputDecoration(),
                  ),
                ),
              ],
            ],
          ),
          if (activeFields.contains(ActivableCaseField.assistants)) ...[
            FormBuilderTextField(
              name: BasicDataModelProps.assistant.name,
              decoration: BasicDataModelProps.assistant.inputDecoration(),
            ),
          ],
          FormBuilderTextField(
              maxLines: 2,
              name: BasicDataModelProps.comments.name,
              decoration: BasicDataModelProps.comments.inputDecoration()),
        ],
      ),
    );
  }
}
