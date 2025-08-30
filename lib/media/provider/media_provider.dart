import 'dart:async';

import 'package:data_package/data_package.dart';
import 'package:realm/realm.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/providers/providers.dart';

part '../../generated/media/provider/media_provider.g.dart';

enum MediaGridStyleEnum { list, grid }

@riverpod
class MediaGridTileStyle extends _$MediaGridTileStyle {
  @override
  int build() {
    final localStorage = ref.watch(localStorageProvider);
    return localStorage.getMediaGridTileStyle();
  }

  /// Toggles the media grid tile style between list and grid
  void update(int toggledStyle) {
    state = toggledStyle;
    ref.read(localStorageProvider).setMediaGridTileStyle(toggledStyle);
  }
}

/// ////////////////////////////////////////////////////////////////////
/// Main Provider
/// ////////////////////////////////////////////////////////////////////

@riverpod
class MediaNotifier extends _$MediaNotifier {
  late final _db = ref.watch(dbProvider);
  StreamSubscription<RealmResultsChanges<MediaModel>>? _subscription;

  @override
  FutureOr<RealmResults<MediaModel>> build() async {
    // Start listening to live Realm results
    final results = _db.mediaCollection.getAll(
      orderByField: 'timestamp',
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
  /// Full text search notes
  void searchMedia(String searchTerm) {
    if (searchTerm.isEmpty) throw Exception('Search term cannot be empty');
    // This will search across all cases for the given term
    final caseResults =
        ref.watch(dbProvider).casesCollection.searchCases(searchTerm);

    // list of case IDs matching the search term
    final ids = caseResults.map((e) => e.caseID);

    final results = ref.watch(dbProvider).mediaCollection.mediaByCaseIDs(ids);
    state = AsyncValue.data(results);
  }
}
