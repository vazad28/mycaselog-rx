import '../models.dart';

class TimelineItemModel {
  TimelineItemModel({
    required this.caseID,

    /// dateKey is expected to be in the format "YYYY-MM-DD"
    required this.dateKey,
    required this.surgeryDate,
    this.mediaList = const [],
    this.noteList = const [],
  });

  factory TimelineItemModel.zero({required String caseID}) {
    return TimelineItemModel(
      caseID: caseID,
      dateKey: '',
      surgeryDate: 0,
    );
  }

  final String caseID; // Unique identifier for the case
  final String dateKey; // e.g. "2025-05-06"
  final int surgeryDate; // Epoch millis of surgery
  final List<MediaModel> mediaList;
  final List<TimelineNoteModel> noteList;

  /// Returns the date as a DateTime object.
  /// The dateKey is expected to be in the format "YYYY-MM-DD".
  DateTime get date => DateTime.parse(dateKey);

  TimelineItemModel copyWith({
    String? caseID,
    String? dateKey,
    int? surgeryDate,
    List<MediaModel>? mediaList,
    List<TimelineNoteModel>? noteList,
  }) {
    return TimelineItemModel(
      caseID: caseID ?? this.caseID,
      dateKey: dateKey ?? this.dateKey,
      surgeryDate: surgeryDate ?? this.surgeryDate,
      mediaList: mediaList ?? this.mediaList,
      noteList: noteList ?? this.noteList,
    );
  }
}
