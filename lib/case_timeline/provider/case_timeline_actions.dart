part of './case_timeline_provider.dart';

/// Timeline actions ENUM
enum TimelineActionEnum {
  addCameraPhoto,
  addCameraVideo,
  addGalleryPhoto,
  addGalleryVideo,
  addMedia,
  addNote,
  changeAllMediaDate,
  changeMediaDate,
  changeNoteDate,
  changeTimelineDate,
  deleteMedia,
  deleteNote,
  shareMedia,
}

/// model class
class TimelineHeaderAction {
  TimelineHeaderAction(this.action, this.icon);

  final TimelineActionEnum action;
  final IconData icon;
}

//Timeline actions
final timelineItemActions = [
  BottomSheetAction<TimelineActionEnum>(
    title: TimelineActionEnum.addCameraPhoto.titleCase,
    value: TimelineActionEnum.addCameraPhoto,
    icon: Icons.camera_alt,
  ),
  BottomSheetAction<TimelineActionEnum>(
    title: TimelineActionEnum.addGalleryPhoto.titleCase,
    value: TimelineActionEnum.addGalleryPhoto,
    icon: Icons.photo_library,
  ),
  BottomSheetAction<TimelineActionEnum>(
    title: TimelineActionEnum.addNote.titleCase,
    value: TimelineActionEnum.addNote,
    icon: Icons.mode_edit,
  ),
  BottomSheetAction<TimelineActionEnum>(
    title: TimelineActionEnum.changeTimelineDate.titleCase,
    value: TimelineActionEnum.changeTimelineDate,
    icon: Icons.calendar_today,
  ),
  BottomSheetAction<TimelineActionEnum>(
    title: TimelineActionEnum.shareMedia.titleCase,
    value: TimelineActionEnum.shareMedia,
    icon: Icons.share,
  ),
];

// Media actions long
final mediaActionsLong = [
  BottomSheetAction<TimelineActionEnum>(
    title: TimelineActionEnum.changeMediaDate.titleCase,
    value: TimelineActionEnum.changeMediaDate,
    icon: Icons.calendar_today,
  ),
  BottomSheetAction<TimelineActionEnum>(
    title: TimelineActionEnum.deleteMedia.titleCase,
    value: TimelineActionEnum.deleteMedia,
    icon: Icons.delete,
  ),
  BottomSheetAction<TimelineActionEnum>(
    title: TimelineActionEnum.shareMedia.titleCase,
    value: TimelineActionEnum.shareMedia,
    icon: Icons.share,
  ),
];

// mediaActionsShort
final mediaActionsShort = [
  BottomSheetAction<TimelineActionEnum>(
    title: TimelineActionEnum.deleteMedia.titleCase,
    value: TimelineActionEnum.deleteMedia,
    icon: Icons.delete,
  ),
  BottomSheetAction<TimelineActionEnum>(
    title: TimelineActionEnum.shareMedia.titleCase,
    value: TimelineActionEnum.shareMedia,
    icon: Icons.share,
  ),
];

// timelineNoteActions
final timelineNoteActions = [
  BottomSheetAction<TimelineActionEnum>(
    title: TimelineActionEnum.changeNoteDate.titleCase,
    value: TimelineActionEnum.changeNoteDate,
    icon: Icons.calendar_today,
  ),
  BottomSheetAction<TimelineActionEnum>(
    title: TimelineActionEnum.deleteNote.titleCase,
    value: TimelineActionEnum.deleteNote,
    icon: Icons.delete,
  ),
];
