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
    title: TimelineActionEnum.addCameraPhoto.name.camelToTitleCase,
    value: TimelineActionEnum.addCameraPhoto,
    icon: Icons.camera_alt,
  ),
  BottomSheetAction<TimelineActionEnum>(
    title: TimelineActionEnum.addGalleryPhoto.name.camelToTitleCase,
    value: TimelineActionEnum.addGalleryPhoto,
    icon: Icons.photo_library,
  ),
  BottomSheetAction<TimelineActionEnum>(
    title: TimelineActionEnum.addNote.name.camelToTitleCase,
    value: TimelineActionEnum.addNote,
    icon: Icons.mode_edit,
  ),
  BottomSheetAction<TimelineActionEnum>(
    title: TimelineActionEnum.changeTimelineDate.name.camelToTitleCase,
    value: TimelineActionEnum.changeTimelineDate,
    icon: Icons.calendar_today,
  ),
  BottomSheetAction<TimelineActionEnum>(
    title: TimelineActionEnum.shareMedia.name.camelToTitleCase,
    value: TimelineActionEnum.shareMedia,
    icon: Icons.share,
  ),
];

// Media actions long
final mediaActionsLong = [
  BottomSheetAction<TimelineActionEnum>(
    title: TimelineActionEnum.changeMediaDate.name.camelToTitleCase,
    value: TimelineActionEnum.changeMediaDate,
    icon: Icons.calendar_today,
  ),
  BottomSheetAction<TimelineActionEnum>(
    title: TimelineActionEnum.deleteMedia.name.camelToTitleCase,
    value: TimelineActionEnum.deleteMedia,
    icon: Icons.delete,
  ),
  BottomSheetAction<TimelineActionEnum>(
    title: TimelineActionEnum.shareMedia.name.camelToTitleCase,
    value: TimelineActionEnum.shareMedia,
    icon: Icons.share,
  ),
];

// mediaActionsShort
final mediaActionsShort = [
  BottomSheetAction<TimelineActionEnum>(
    title: TimelineActionEnum.deleteMedia.name.camelToTitleCase,
    value: TimelineActionEnum.deleteMedia,
    icon: Icons.delete,
  ),
  BottomSheetAction<TimelineActionEnum>(
    title: TimelineActionEnum.shareMedia.name.camelToTitleCase,
    value: TimelineActionEnum.shareMedia,
    icon: Icons.share,
  ),
];

// timelineNoteActions
final timelineNoteActions = [
  BottomSheetAction<TimelineActionEnum>(
    title: TimelineActionEnum.changeNoteDate.name.camelToTitleCase,
    value: TimelineActionEnum.changeNoteDate,
    icon: Icons.calendar_today,
  ),
  BottomSheetAction<TimelineActionEnum>(
    title: TimelineActionEnum.deleteNote.name.camelToTitleCase,
    value: TimelineActionEnum.deleteNote,
    icon: Icons.delete,
  ),
];
