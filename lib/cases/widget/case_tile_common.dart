import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:ui_package/ui_package.dart';

/// ////////////////////////////////////////////////////////////////////
/// Diagnosis name for case tile
/// ////////////////////////////////////////////////////////////////////
class DiagnosisTile extends StatelessWidget {
  const DiagnosisTile({required this.caseModel, super.key, this.style});

  final CaseModel caseModel;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final textStyle = style ??
        context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold);
    return Text(
      caseModel.diagnosis?.sentenceCase ?? S.of(context).noData,
      overflow: TextOverflow.ellipsis,
      maxLines: 1,
      style: textStyle,
    );
  }
}

/// ////////////////////////////////////////////////////////////////////
/// Surgery tile
/// ////////////////////////////////////////////////////////////////////
class SurgeryTile extends StatelessWidget {
  const SurgeryTile({required this.caseModel, super.key, this.style});

  final CaseModel caseModel;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final textStyle = style ?? context.textTheme.bodyMedium;
    final side = caseModel.side?.toUpperCase(); //.substring(0, 1).

    if (caseModel.surgery == null || side == null) {
      return Text(
        caseModel.surgery?.sentenceCase ?? S.of(context).noData,
        style: textStyle,
        overflow: TextOverflow.ellipsis,
        maxLines: 1,
      );
    }

    final surgery =
        ' ${caseModel.surgery![0].toUpperCase()}${caseModel.surgery!.substring(1)}';

    return Text.rich(
      overflow: TextOverflow.ellipsis,
      maxLines: 1,
      TextSpan(
        children: <InlineSpan>[
          WidgetSpan(
            child: RoundedRect(
              padding: const EdgeInsets.only(left: 6, right: 6),
              color: context.colorScheme.outlineVariant.withAlpha(100),
              child: Text(
                side.toUpperCase(),
                style: context.textTheme.labelSmall,
              ),
            ),
          ),
          TextSpan(
            text: surgery.sentenceCase,
            style: textStyle,
          ),
        ],
      ),
    );
  }
}

/// ////////////////////////////////////////////////////////////////////
/// Media Preview tile
/// ////////////////////////////////////////////////////////////////////
// class MediaPreviewTile extends StatelessWidget {
//   const MediaPreviewTile({super.key});

//   static const double tileHeight = 56;

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: tileHeight,
//       child: SingleChildScrollView(
//         scrollDirection: Axis.horizontal,
//         child: Row(
//           spacing: AppSpacing.sm,
//           children: [
//             _buildPlaceholder(width: 56),
//             _buildPlaceholder(width: 32),
//           ],
//         ),
//       ),
//     );
//   }

//   /// TODO: Replace with actual media preview widgets
//   Widget _buildPlaceholder({required double width}) {
//     return Placeholder(
//       fallbackHeight: tileHeight,
//       fallbackWidth: width,
//     );
//   }
// }
