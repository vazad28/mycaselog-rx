part of '../case_timeline_item_view.dart';

class CaseTimelineItemHeader extends ConsumerWidget
    with TimelineMixin, AppMixins {
  const CaseTimelineItemHeader({
    required this.timelineItemModel,
    super.key,
  });

  final TimelineItemModel timelineItemModel;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final eventDateTime = DateTime.fromMillisecondsSinceEpoch(
      timelineItemModel.date.millisecondsSinceEpoch,
    );

    final isTodayTimeline = eventDateTime.isToday;

    final timeAgoString = _getTimeAgo();

    final Widget sinceTime = Expanded(
      child: Text(timeAgoString),
    );

    final Widget moreMenu = IconButton(
      icon: const Icon(Icons.more_vert_sharp),
      onPressed: () {
        _onHeaderTap(ref, context);
      },
    );

    final Widget child = ColoredBox(
      color: isTodayTimeline
          ? context.colorScheme.primaryContainer
          : context.colorScheme.surfaceContainerHighest,
      child: SizedBox(
        height: kMinInteractiveDimension,
        child: Row(
          children: [const SizedBox(width: 16), sinceTime, moreMenu],
        ),
      ),
    );

    return child;
  }

  String _getTimeAgo() {
    final eventDateTime = DateTime.fromMillisecondsSinceEpoch(
      timelineItemModel.date.millisecondsSinceEpoch,
    );

    final surgeryDateTime =
        DateTime.fromMillisecondsSinceEpoch(timelineItemModel.surgeryDate);

    final surgeryDateTimeMidNight = DateTime(
      surgeryDateTime.year,
      surgeryDateTime.month,
      surgeryDateTime.day,
    );

    if (eventDateTime.day == surgeryDateTimeMidNight.day) {
      return 'on surgery day';
    } else {
      final timeAgo = surgeryDateTimeMidNight.millisecondsSinceEpoch.timeAgo(
        fromTimestamp: timelineItemModel.date.millisecondsSinceEpoch,
        extended: true,
      );
      return '$timeAgo ${surgeryDateTimeMidNight.difference(eventDateTime).isNegative ? 'post-op' : 'pre-op'}';
    }
  }

  void _onHeaderTap(WidgetRef ref, BuildContext context) {
    context
        .openBottomActionSheet<TimelineActionEnum>(
      actionSheet: BottomActionSheet<TimelineActionEnum>(
        actions: timelineItemActions,
        title: S.of(context).selectAction,
        contentPadding: const EdgeInsets.all(AppSpacing.lg),
        layout: SheetLayoutType.grid,
        //crossAxisCount: 3,
      ),
    )
        .then((headerAction) {
      if (headerAction == null) return;

      return switch (headerAction) {
        TimelineActionEnum.addCameraPhoto => addTimelinePhoto(
            ref,
            caseID: timelineItemModel.caseID,
            source: ImageSource.camera,
            timestamp: timelineItemModel.date.millisecondsSinceEpoch,
          ),
        TimelineActionEnum.addGalleryPhoto => addTimelinePhoto(
            ref,
            caseID: timelineItemModel.caseID,
            source: ImageSource.gallery,
            timestamp: timelineItemModel.date.millisecondsSinceEpoch,
          ),
        TimelineActionEnum.addNote => openTimelineNote(
            ref,
            TimelineNoteModelX.zero(
              caseID: timelineItemModel.caseID,
              authorID: ref.read(authUserProvider).id,
            )..createdAt = timelineItemModel.date.millisecondsSinceEpoch,
          ),
        TimelineActionEnum.shareMedia => shareMedia(
            ref,
            mediaModels: timelineItemModel.mediaList,
          ),
        TimelineActionEnum.changeTimelineDate =>
          changeTimelineEventDate(ref, timelineItemModel),
        _ => throw UnknownAppActionFailure(message: 'Missing timeline action'),
      };
    });
  }
}
