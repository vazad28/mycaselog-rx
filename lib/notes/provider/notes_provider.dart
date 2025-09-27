import 'dart:async';

import 'package:data_package/data_package.dart';
import 'package:realm/realm.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/providers/providers.dart';

part '../../generated/notes/provider/notes_provider.g.dart';

enum NoteTileStyleEnum { list, grid }

/// note tile style provider
@riverpod
class NoteTileStyle extends _$NoteTileStyle {
  @override
  NoteTileStyleEnum build() {
    final localStorage = ref.watch(localStorageProvider);
    final index = localStorage.noteListTileStyle();
    return NoteTileStyleEnum.values.elementAt(index);
  }

  // ignore: use_setters_to_change_properties
  void toggle(NoteTileStyleEnum noteStyle) {
    final index = NoteTileStyleEnum.values.indexOf(noteStyle);
    final toggledIndex = index == 0 ? 1 : 0;
    state = NoteTileStyleEnum.values.elementAt(toggledIndex);
    ref.read(localStorageProvider).setNoteListTileStyle(toggledIndex);
  }
}

/// ////////////////////////////////////////////////////////////////////
/// Main Provider
/// ////////////////////////////////////////////////////////////////////

@riverpod
class NotesNotifier extends _$NotesNotifier {
  late final _db = ref.watch(dbProvider);
  StreamSubscription<RealmResultsChanges<NoteModel>>? _subscription;

  @override
  FutureOr<RealmResults<NoteModel>> build() async {
    // Start listening to live Realm results
    final results = _db.notesCollection.getAll(
      orderByField: NoteModelProps.createdAt.name,
      orderByType: OrderByType.descending,
      removed: 0,
    );

    // Keep initial data
    state = AsyncValue.data(results);

    // Subscribe to Realm changes
    _subscription = results.changes.listen((change) {
      state = AsyncValue.data(change.results);
    });

    // Dispose subscription when provider is destroyed
    ref.onDispose(() {
      _subscription?.cancel();
    });

    return results;
  }

  /// Clear search and resume live updates
  void resetSearch() {
    build(); // Re-invoke initial logic
  }

  Future<void> pullToRefresh() async {
    // If you're syncing with Firestore or refreshing Realm links
    return Future.sync(() => {});
    //await _db.casesCollection.refreshBacklinks();
  }

  /// Full text search cases
  void searchNotes(String searchTerm) {
    final results =
        ref.watch(dbProvider).notesCollection.searchNotes(searchTerm);
    state = AsyncValue.data(results);
  }
}
