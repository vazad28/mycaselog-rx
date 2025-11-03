import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:ui_package/ui_package.dart';

import 'case_tile_common.dart';
import 'media_preview_tile.dart';

class CaseTileAvatar extends StatelessWidget {
  const CaseTileAvatar({required this.caseModel, super.key});

  final CaseModel caseModel;
  @override
  Widget build(BuildContext context) {
    final timeAgo = caseModel.surgeryDate.timeAgo();
    final formattedDate = caseModel.surgeryDate.formatMDY();

    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: AppSpacing.md,
        horizontal: AppSpacing.xs,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left avatar-like initials block
          Column(
            children: [
              // Circle with initials inside
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: caseModel.patientModel?.gender?.toLowerCase() == 'male'
                      ? Colors.blue.shade100
                      : Colors.pink.shade100,
                ),
                alignment: Alignment.center,
                child: Text(
                  caseModel.patientModel?.initials?.toUpperCase() ?? 'NA',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              // YOB below the circle
              Text(
                caseModel.patientModel?.yob ?? '0000',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
          const SizedBox(width: AppSpacing.md),
          // Right content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Diagnosis
                DiagnosisTile(caseModel: caseModel),
                const SizedBox(height: AppSpacing.xs),
                SurgeryTile(caseModel: caseModel),
                const SizedBox(height: AppSpacing.xs),
                // Timestamp and timeAgo
                Text(
                  '$formattedDate \u2022 $timeAgo',
                  style:
                      Theme.of(context).textTheme.bodySmall?.lighter(context),
                ),
                const SizedBox(height: AppSpacing.sm),
                MediaPreviewTile(
                  caseModel: caseModel,
                  leftPadding: AppSpacing.sm,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CaseTileFlat extends StatelessWidget {
  const CaseTileFlat(
      {required this.caseModel, this.showMedia = true, super.key,});

  final CaseModel caseModel;
  final bool showMedia;

  @override
  Widget build(BuildContext context) {
    final timeAgo = caseModel.surgeryDate.timeAgo();
    final formattedDate = caseModel.surgeryDate.formatMDY();
    final yob = caseModel.patientModel?.yob ?? '0000';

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
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: caseModel.patientModel?.gender?.toLowerCase() ==
                              'male'
                          ? Colors.blue
                          : Colors.pink,
                    ),
              ),

              const SizedBox(width: AppSpacing.sm),
              // YOB below the circle
              Text(
                '$yob \u2022 $formattedDate',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const Spacer(),
              Text(
                timeAgo,
                style: Theme.of(context).textTheme.bodyMedium?.lighter(context),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),

          // Diagnosis
          DiagnosisTile(caseModel: caseModel),
          const SizedBox(height: AppSpacing.xs),
          SurgeryTile(caseModel: caseModel),
          const SizedBox(height: AppSpacing.sm),
          if (showMedia)
            MediaPreviewTile(
              caseModel: caseModel,
              leftPadding: AppSpacing.sm,
            ),
        ],
      ),
    );
  }
}

class CaseTileAvatarFlat extends StatelessWidget {
  const CaseTileAvatarFlat({required this.caseModel, super.key});

  final CaseModel caseModel;

  @override
  Widget build(BuildContext context) {
    final timeAgo = caseModel.surgeryDate.timeAgo();
    final formattedDate = caseModel.surgeryDate.formatMDY();

    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: AppSpacing.md,
        horizontal: AppSpacing.xs,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left avatar-like initials block
          Column(
            children: [
              // Circle with initials inside
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: caseModel.patientModel?.gender?.toLowerCase() == 'male'
                      ? Colors.blue.shade100
                      : Colors.pink.shade100,
                ),
                alignment: Alignment.center,
                child: Text(
                  caseModel.patientModel?.initials?.toUpperCase() ?? 'NA',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              // YOB below the circle
              Text(
                caseModel.patientModel?.yob ?? '0000',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
          const SizedBox(width: AppSpacing.md),
          // Right content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      formattedDate,
                      style: context.textTheme.bodySmall,
                    ),
                    const Spacer(),
                    Text(
                      timeAgo,
                      style: context.textTheme.bodySmall?.lighter(context),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xs),

                // Diagnosis
                DiagnosisTile(caseModel: caseModel),
                const SizedBox(height: AppSpacing.xs),
                SurgeryTile(caseModel: caseModel),
                const SizedBox(height: AppSpacing.sm),
                MediaPreviewTile(
                  caseModel: caseModel,
                  leftPadding: AppSpacing.sm,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
