import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:recase/recase.dart';
import 'package:ui_package/ui_package.dart';

import '../../../core/app_mixins.dart';
import '../../case_details.dart';
import '../../widget/case_details_field.dart';

class CaseDetailsBasicDataTab extends ConsumerWidget {
  const CaseDetailsBasicDataTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final caseDetails = ref.watch(caseDetailsNotifierProvider);

    return caseDetails.maybeWhen(
      orElse: () => const Loading(),
      data: (caseModel) {
        return Builder(
          builder: (context) {
            return CustomScrollView(
              slivers: <Widget>[
                SliverOverlapInjector(
                  handle: NestedScrollView.sliverOverlapAbsorberHandleFor(
                    context,
                  ),
                ),
                SliverList(
                  key: Key(
                    '__case_details_basic_tab_${caseModel.timestamp}__',
                  ),
                  delegate: SliverChildListDelegate([
                    //const SizedBox(height: 8),
                    const LabeledDivider(
                      label: 'Patient Data',
                      height: 36,
                    ),
                    _PatientDetailsWidget(
                      caseModel: caseModel,
                    ),
                    const LabeledDivider(
                      label: 'Basic case data',
                      height: 36,
                    ),
                    _BasicCaseDataWidget(
                      caseModel: caseModel,
                    ),
                  ]),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class _PatientDetailsWidget extends ConsumerWidget with AppMixins {
  const _PatientDetailsWidget({
    required this.caseModel,
  });

  final CaseModel caseModel;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (caseModel.patientModel == null) return Text(S.of(context).noData);

    final activeFieldsList = watchActiveFieldsList(ref);
    final patientModel = caseModel.patientModel!;

    final children = [
      Expanded(
        child: CaseDetailsField(
          label: PatientDataModelProps.name.name,
          value: patientModel.initials,
        ),
      ),
      if (activeFieldsList.contains(ActivableCaseField.gender)) ...[
        Expanded(
          child: CaseDetailsField(
            label: PatientDataModelProps.gender.name,
            value: patientModel.gender,
          ),
        ),
      ],
      if (activeFieldsList.contains(ActivableCaseField.yob)) ...[
        Expanded(
          child: CaseDetailsField(
            label: PatientDataModelProps.yob.name,
            value: patientModel.yob,
          ),
        ),
      ],
      if (activeFieldsList.contains(ActivableCaseField.bmi)) ...[
        Expanded(
          child: CaseDetailsField(
            label: PatientDataModelProps.bmi.name,
            value: patientModel.bmi?.toString() ?? '-',
          ),
        ),
      ],
    ];

    final Widget child = Container(
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 6),
      child: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth > 500 || children.length < 4) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: children,
            );
          } else {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [children[0], children[1]],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [children[2], children[3]],
                ),
              ],
            );
          }
        },
      ),
    );

    return child;
  }
}

class _BasicCaseDataWidget extends ConsumerWidget with AppMixins {
  const _BasicCaseDataWidget({required this.caseModel});

  final CaseModel caseModel;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeFieldsList = watchActiveFieldsList(ref);

    return Container(
      //padding: const EdgeInsets.all(6),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Flexible(
                flex: 2,
                child: CaseDetailsField(
                  label: BasicDataModelProps.surgeryDate.name,
                  value: caseModel.surgeryDate.formatMDY(),
                  suffix: caseModel.surgeryDate.formatHM(),
                ),
              ),
              if (activeFieldsList.contains(ActivableCaseField.asa))
                Flexible(
                  child: CaseDetailsField(
                    label: BasicDataModelProps.asa.name,
                    value: caseModel.asa,
                  ),
                ),
            ],
          ),

          CaseDetailsField(
            label: BasicDataModelProps.diagnosis.name,
            value: caseModel.diagnosis,
          ),

          CaseDetailsField(
            label: BasicDataModelProps.surgery.name,
            value: caseModel.surgery,
          ),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (activeFieldsList.contains(ActivableCaseField.asa))
                Expanded(
                  child: CaseDetailsField(
                    label: BasicDataModelProps.side.name,
                    value: caseModel.side.toString().titleCase,
                  ),
                ),
              if (activeFieldsList.contains(ActivableCaseField.bmi))
                Expanded(
                  child: CaseDetailsField(
                    label: BasicDataModelProps.ebl.name,
                    value: caseModel.ebl.toString(),
                  ),
                ),
            ],
          ),

          if (activeFieldsList.contains(ActivableCaseField.location))
            CaseDetailsField(
              label: S.of(context).location,
              value: caseModel.location,
            ),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: CaseDetailsField(
                  label: S.of(context).anesthesia,
                  value: caseModel.anesthesia,
                ),
              ),
              if (activeFieldsList
                  .contains(ActivableCaseField.anesthesiaBlock)) ...[
                Expanded(
                  child: CaseDetailsField(
                    label: BasicDataModelProps.anesthesiaBlock.name,
                    value: caseModel.anesthesiaBlock ?? '-',
                  ),
                ),
              ],
            ],
          ),
          if (activeFieldsList.contains(ActivableCaseField.assistants)) ...[
            CaseDetailsField(
              label: BasicDataModelProps.assistant.name,
              value: caseModel.assistant.join(','),
            ),
          ],

          CaseDetailsField(
            label: BasicDataModelProps.comments.name,
            value: caseModel.comments ?? '-',
          ),

          // /// PCP field
          // if (activeFieldsList.contains(ActivableCaseField.pcp))
          //   CaseDetailsField(
          //     label: S.of(context).pcp,
          //     value: caseModel.pcpModel?.name ?? '-',
          //   ),

          /// ICD-10 and CPT fields
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (activeFieldsList.contains(ActivableCaseField.icd))
                Expanded(
                  child: CaseDetailsField(
                    label: BasicDataModelProps.icd.name,
                    value: caseModel.icd ?? '-',
                  ),
                ),
              if (activeFieldsList.contains(ActivableCaseField.cpt))
                Expanded(
                  child: CaseDetailsField(
                    label: BasicDataModelProps.cpt.name,
                    value: caseModel.cpt ?? '-',
                  ),
                ),
            ],
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
    //});
  }
}
