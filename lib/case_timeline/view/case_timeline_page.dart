import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:ui_package/ui_package.dart';

import '../../core/widgets/async_widgets.dart';
import '../case_timeline.dart';
import 'case_timeline_item_view.dart';

class CaseTimelinePage extends ConsumerWidget {
  const CaseTimelinePage({required this.caseID, super.key});

  final String caseID;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AsyncValueSliverWidget<List<TimelineItemModel>>(
      value: ref.watch(caseTimelineNotifierProvider(caseID)),
      data: (timelineItems) {
        if (timelineItems.isEmpty) {
          return LoadingSliver(
            child: Text(S.of(context).noData),
          );
        } else {
          return SliverList.builder(
            itemCount: timelineItems.length,
            itemBuilder: (context, index) {
              return CaseTimelineItemView(
                timelineItemOriginal: timelineItems[index],
                isFirst: index == 0,
              );
            },
          );
        }
      },
    );
  }
}
