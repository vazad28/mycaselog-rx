import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_package/ui_package.dart';

import '../../cases/widget/case_tile_common.dart';

class CaseSearchTile extends ConsumerWidget {
  const CaseSearchTile(this.caseModel, {super.key});

  final CaseModel caseModel;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final timeAgo = caseModel.surgeryDate.timeAgo();
    final formattedDate = caseModel.surgeryDate.formatMDY();
    final yob = caseModel.patientModel?.yob ?? '0000';

    final textSmall = Theme.of(context).textTheme.bodySmall;

    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: AppSpacing.md,
        horizontal: AppSpacing.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Circle with initials inside
          Row(
            children: [
              Text(
                caseModel.patientModel?.initials?.toUpperCase() ?? 'NA',
                style: textSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: caseModel.patientModel?.gender?.toLowerCase() == 'male'
                      ? Colors.blue
                      : Colors.pink,
                ),
              ),

              const SizedBox(width: AppSpacing.sm),
              // YOB below the circle
              Text(
                '$yob \u2022 $formattedDate',
                style: textSmall,
              ),
              const Spacer(),
              Text(
                timeAgo,
                style: textSmall?.lighter(context),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),

          // Diagnosis
          DiagnosisTile(
            caseModel: caseModel,
            style: context.textTheme.bodyMedium,
          ),
          SurgeryTile(caseModel: caseModel, style: context.textTheme.bodySmall),
        ],
      ),
    );
  }

  // return CaseTileFlat(
  //   caseModel: caseModel,
  //   showMedia: false,
  // );
}
