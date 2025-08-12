import 'dart:async';

import 'package:data_package/data_package.dart';
import 'package:realm/realm.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/providers/providers.dart';

part '../../generated/cases/provider/cases_provider.g.dart';

enum CasesItemStyle { card, list }

@riverpod
class CaseTileStyle extends _$CaseTileStyle {
  @override
  int build() {
    return ref.watch(localStorageProvider).getCasesTileStyle();
  }

  void update(int toggledStyle) {
    state = toggledStyle;
    ref.read(localStorageProvider).setCasesTileStyle(toggledStyle);
  }
}

@riverpod
class CaseTileBorderStyle extends _$CaseTileBorderStyle {
  @override
  int build() {
    return ref.watch(localStorageProvider).getCasesTileBorderStyle();
  }

  void update(int toggledStyle) {
    state = toggledStyle;
    ref.read(localStorageProvider).setCasesTileBorderStyle(toggledStyle);
  }
}

@riverpod
class CasesNotifier extends _$CasesNotifier {
  late final _db = ref.watch(dbProvider);
  StreamSubscription<RealmResultsChanges<CaseModel>>? _subscription;

  @override
  FutureOr<RealmResults<CaseModel>> build() async {
    // Start listening to live Realm results
    final results = _db.casesCollection.getAll(
      orderByField: BasicDataModelProps.surgeryDate.name,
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

  /// Imperative search
  RealmResults<CaseModel> searchCases(String searchTerm) {
    return _db.casesCollection.search(searchTerm);
    //final results = _db.casesCollection.search(searchTerm);
    //state = AsyncValue.data(results);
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
  RealmResults<CaseModel> searchCases1(String searchTerm) {
    return ref.watch(dbProvider).casesCollection.search(searchTerm);
  }
}
