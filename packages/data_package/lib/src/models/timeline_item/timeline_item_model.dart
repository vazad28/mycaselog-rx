import '../models.dart';

class TimelineItemModel {
  TimelineItemModel({
    required this.dateKey,
    required this.surgeryDate,
    this.mediaList = const [],
    this.noteList = const [],
  });

  final String dateKey; // e.g. "2025-05-06"
  final int surgeryDate; // Epoch millis of surgery
  final List<MediaModel> mediaList;
  final List<TimelineNoteModel> noteList;

  DateTime get date => DateTime.parse(dateKey);

  factory TimelineItemModel.zero() {
    return TimelineItemModel(
      dateKey: '',
      surgeryDate: 0,
    );
  }

  TimelineItemModel copyWith({
    String? dateKey,
    int? surgeryDate,
    List<MediaModel>? mediaList,
    List<TimelineNoteModel>? noteList,
  }) {
    return TimelineItemModel(
      dateKey: dateKey ?? this.dateKey,
      surgeryDate: surgeryDate ?? this.surgeryDate,
      mediaList: mediaList ?? this.mediaList,
      noteList: noteList ?? this.noteList,
    );
  }
}
