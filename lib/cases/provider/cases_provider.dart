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
  void searchCases(String searchTerm) {
    final results = _db.casesCollection.search(searchTerm);
    state = AsyncValue.data(results);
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

// @riverpod
// class CasesNotifier extends _$CasesNotifier {
//   @override
//   Stream<RealmResultsChanges<CaseModel>> build() {
//     /// Listen for settings provider to start or stop firebse sync
//     // ref.listen(firestoreLiveSyncProvider, (previous, next) {
//     //   logger.fine('settingsNotifierProvider listening for sync');
//     // });

//     return ref
//         .watch(dbProvider)
//         .casesCollection
//         .getAll(orderByField: BasicDataModelProps.surgeryDate.name)
//         .changes;
//   }

//   /// Full text search cases
//   RealmResults<CaseModel> searchCases(String searchTerm) {
//     return ref.watch(dbProvider).casesCollection.search(searchTerm);
//   }

//   Future<void> pullToRefresh() {
//     return Future.sync(() => {});
//     //try {
//     //return Future<void>.delayed(const Duration(milliseconds: 1600)).then((_) {
//     //return ref.watch(dbProvider).casesCollection.refreshBacklinks();
//     //});
//     //} on Exception catch (e) {
//     //e.showFailureSnackBar();
//     //}
//   }
// }
