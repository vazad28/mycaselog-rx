// lib/src/sync/sync_manager_impl.dart
import '../../data_package.dart';

class SyncManager<T> {
  SyncManager({
    required this.firestoreCollection,
    required this.realmCollection,
    required this.syncMetadataSource,
  });
  final FirestoreCollection<T> firestoreCollection;
  final RealmCollection<T> realmCollection;
  final SyncMetadataSource<T> syncMetadataSource;

  Future<void> syncModel() async {
    await pushLocalChanges();
    await pullRemoteChanges();
  }

  Future<void> pushLocalChanges() async {
    final lastSyncedTimestamp =
        await syncMetadataSource.getLastSyncedTimestamp();
    final changedItems = realmCollection.getChangedSince(lastSyncedTimestamp);
    if (changedItems.isNotEmpty) {
      await firestoreCollection.uploadAll(changedItems.toList());
    }
  }

  Future<void> pullRemoteChanges() async {
    final lastSyncedTimestamp =
        await syncMetadataSource.getLastSyncedTimestamp();
    final remoteItems =
        await firestoreCollection.downloadChangedSince(lastSyncedTimestamp);
    if (remoteItems.isNotEmpty) {
      realmCollection.insertOrUpdateAll(remoteItems);

      // Update sync timestamp to newest item's timestamp
      final newTimestamp = remoteItems.map(_extractTimestamp).fold<int>(
            lastSyncedTimestamp,
            (prev, next) => next > prev ? next : prev,
          );
      await syncMetadataSource.setLastSyncedTimestamp(newTimestamp);
    }
  }

  void onNetworkReconnect() {
    syncModel();
  }

  int _extractTimestamp(T model) {
    if (model is CaseModel) return model.timestamp;
    if (model is MediaModel) return model.timestamp;
    throw Exception('No timestamp extractor defined for ${model.runtimeType}');
  }
}
