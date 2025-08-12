import 'package:animations/animations.dart';
import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:realm/realm.dart';
import 'package:ui_package/ui_package.dart';

import '../../case_details/case_details.dart';
import '../../cases/cases.dart';
import '../stats.dart';

/// StatsCasesViewer ROOT Widget
class StatsCasesViewer extends ConsumerStatefulWidget {
  const StatsCasesViewer({super.key, this.initialChildSize});

  final double? initialChildSize;
  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _StatsCasesViewerController();
}

/// StatsCasesViewer CONTROLLER Widget
class _StatsCasesViewerController extends ConsumerState<StatsCasesViewer> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 16),
      color: Colors.transparent,
      child: DraggableScrollableSheet(
        initialChildSize: widget.initialChildSize ?? 0.25,
        minChildSize: widget.initialChildSize ?? 0.25,
        expand: false,
        builder: (_, controller) {
          return Material(
            clipBehavior: Clip.antiAlias,
            color: Theme.of(context).colorScheme.surface,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(AppSpacing.md),
                topRight: Radius.circular(AppSpacing.md),
              ),
            ),
            child: _StatsCasesViewerView(this, controller),
          );
        },
      ),
    );
  }

  @override
  void initState() {
    super.initState();
  }
}

/// StatsCasesViewer VIEW Widget
class _StatsCasesViewerView
    extends WidgetView<StatsCasesViewer, _StatsCasesViewerController> {
  const _StatsCasesViewerView(
    super.state,
    ScrollController controller,
  ) : _controller = controller;
  final ScrollController _controller;

  @override
  Widget build(BuildContext context) {
    final statsCases = state.ref.watch(statsCasesNotifierProvider);

    final child = statsCases == null
        ? const Text(' ')
        : _CasesListViewBuilder(
            caseModels: statsCases,
            controller: _controller,
          );

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      transitionBuilder: (Widget child, Animation<double> animation) {
        return FadeTransition(opacity: animation, child: child);
      },
      child: child,
    );
  }
}

class _CasesListViewBuilder extends StatelessWidget {
  const _CasesListViewBuilder({
    required this.caseModels,
    required this.controller,
  });
  final ScrollController controller;
  final RealmResults<CaseModel> caseModels;

  Widget _caseTileBuilder(BuildContext context, CaseModel caseModel) {
    return OpenContainer(
      transitionType: ContainerTransitionType.fadeThrough,
      closedColor: Colors.transparent,
      closedElevation: 0,
      openBuilder: (context, action) => CaseDetailsPage(
        caseID: caseModel.caseID,
      ),
      closedBuilder: (context, action) {
        return _CaseTileWidget(caseModel: caseModel);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final casesList = caseModels.toList().reversed;

    return ListView.builder(
      padding: const EdgeInsets.only(top: 12),
      controller: controller,
      itemBuilder: (context, index) =>
          _CaseTileWidget(caseModel: casesList.elementAt(index)),
      itemCount: casesList.length,
    );
  }
}

class _CaseTileWidget extends ConsumerWidget {
  const _CaseTileWidget({required this.caseModel, super.key});

  final CaseModel caseModel;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = context.theme;
    return ListTile(
        dense: true,
        leading: CircleAvatar(
          backgroundColor: theme.primaryColor,
          child: Text(
            caseModel.patientModel?.initials ?? '',
            style: theme.textTheme.titleMedium?.copyWith(
              color: theme.colorScheme.onPrimary,
            ),
          ),
        ),
        title: Text(caseModel.diagnosis ?? ''),
        subtitle: Text(caseModel.surgery ?? ''),
        isThreeLine: true,
        trailing: Text(
          caseModel.surgeryDate.format('MMM dd, yyyy'),
        ));
  }
}

// class _CaseTileDenseLayout extends StatelessWidget {
//   const _CaseTileDenseLayout({required this.caseModel});

//   final CaseModel caseModel;

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     const leftIndent = 64.0;
//     const spacer = SizedBox(height: 8);

//     return Column(
//       mainAxisAlignment: MainAxisAlignment.center,
//       crossAxisAlignment: CrossAxisAlignment.start,
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         spacer,
//         Row(
//           children: [
//             LeadingInfo(
//               caseModel: caseModel,
//               width: leftIndent,
//               style: theme.textTheme.bodyLarge,
//             ),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   Text(
//                     caseModel.diagnosis ?? S.of(context).noTitle,
//                     style: theme.textTheme.titleSmall,
//                     overflow: TextOverflow.ellipsis,
//                     maxLines: 1,
//                   ),
//                   const SizedBox(height: 6),
//                   Text(
//                     caseModel.surgery ?? S.of(context).noTitle,
//                     style: theme.textTheme.bodySmall,
//                     overflow: TextOverflow.ellipsis,
//                     maxLines: 1,
//                   ),
//                 ],
//               ),
//             ),
//             TrailingInfo(
//               caseModel: caseModel,
//               style: theme.textTheme.bodySmall,
//             ),
//           ],
//         ),
//         spacer,
//         const Divider(
//           indent: leftIndent,
//           height: 1,
//         ),
//       ],
//     );
//   }
// }
