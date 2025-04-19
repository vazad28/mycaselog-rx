// lib/src/sync/sync_manager_impl.dart
import 'package:realm/realm.dart';

import '../../data_package.dart';
import '../sources/firestore_collection.dart';
import '../sources/realm_collection.dart';
import 'sync_metadata.dart';

class SyncManager<T extends RealmObject> {
  SyncManager({
    required this.firestoreCollection,
    required this.realmCollection,
    required this.syncMetadata,
  });

  final FirestoreCollection<T> firestoreCollection;
  final RealmCollection<T> realmCollection;
  final SyncMetadata<T> syncMetadata;

  Future<void> syncModel() async {
    await pushLocalChanges();
    await pullRemoteChanges();
  }

  Future<void> pushLocalChanges() async {
    final lastSyncedTimestamp = await syncMetadata.getLastSyncedTimestamp();
    final changedItems = realmCollection.getChangedSince(lastSyncedTimestamp);
    if (changedItems.isNotEmpty) {
      await firestoreCollection.uploadAll(changedItems);
    }
  }

  Future<void> pullRemoteChanges() async {
    final lastSyncedTimestamp = await syncMetadata.getLastSyncedTimestamp();
    final remoteItems =
        await firestoreCollection.downloadChangedSince(lastSyncedTimestamp);
    if (remoteItems.isNotEmpty) {
      realmCollection.insertOrUpdateAll(remoteItems);

      // Update sync timestamp to newest item's timestamp
      final newTimestamp = remoteItems.map(_extractTimestamp).fold<int>(
            lastSyncedTimestamp,
            (prev, next) => next > prev ? next : prev,
          );
      await syncMetadata.setLastSyncedTimestamp(newTimestamp);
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
