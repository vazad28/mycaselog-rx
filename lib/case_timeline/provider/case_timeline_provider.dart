import 'package:data_package/data_package.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:ui_package/ui_package.dart';
import 'package:utils_package/utils_package.dart';
import 'package:rxdart/rxdart.dart';
import '../../core/providers/providers.dart';

part '../../generated/case_timeline/provider/case_timeline_provider.g.dart';

/// ////////////////////////////////////////////////////////////////////
/// Main Provider
/// ////////////////////////////////////////////////////////////////////

@riverpod
class CaseTimelineNotifier extends _$CaseTimelineNotifier {
  @override
  AsyncValue<List<TimelineItemModel>> build(String caseID) {
    final caseModel = ref.watch(dbProvider).casesCollection.getSingle(caseID);

    if (caseModel == null) {
      return AsyncError('No case model', StackTrace.current);
    }

    final mediaStream =
        ref.watch(dbProvider).mediaCollection.getCaseMedia(caseID).changes;

    final timelineNotesStream = ref
        .watch(dbProvider)
        .timelineNotesCollection
        .getCaseNotes(caseID)
        .changes;

    final sub = Rx.combineLatest2(
      mediaStream.map((event) => event.results.toList()),
      timelineNotesStream.map((event) => event.results.toList()),
      (mediaModels, timelineNotes) {
        final items =
            _buildTimelineItems(caseModel, mediaModels, timelineNotes);
        state =
            AsyncValue.data(items); // Update the state with the grouped items
      },
    ).listen((_) {});

    ref.onDispose(sub.cancel);

    return const AsyncData([]);
  }

  List<TimelineItemModel> _buildTimelineItems(
    CaseModel caseModel,
    List<MediaModel> media,
    List<TimelineNoteModel> notes,
  ) {
    final grouped = <String, TimelineItemModel>{};

    void addToGroup({
      required int timestamp,
      MediaModel? mediaItem,
      TimelineNoteModel? noteItem,
    }) {
      final dateKey = _eventDateKey(timestamp);

      final group = grouped.putIfAbsent(
        dateKey,
        () => TimelineItemModel(
          dateKey: dateKey,
          surgeryDate: caseModel.surgeryDate,
          mediaList: [],
          noteList: [],
        ),
      );

      if (mediaItem != null) group.mediaList.add(mediaItem);
      if (noteItem != null) group.noteList.add(noteItem);
    }

    for (final note in notes) {
      addToGroup(timestamp: note.timestamp, noteItem: note);
    }
    for (final m in media) {
      addToGroup(timestamp: m.timestamp, mediaItem: m);
    }

    final groupedItems = grouped.values.toList()

      // Sort entries by date descending
      ..sort((a, b) => b.date.compareTo(a.date));

    return groupedItems;
  }

  String _eventDateKey(int timestamp) {
    final dt = DateTime.fromMillisecondsSinceEpoch(timestamp);
    return "${dt.year}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')}";
  }
}
