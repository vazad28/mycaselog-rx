// lib/src/sync/sync_manager_impl.dart
import 'package:flutter/foundation.dart';
import 'package:realm/realm.dart';

import '../../data_package.dart';

mixin SyncManager<T extends RealmObject> on BaseCollection<T> {
  /// Adds a model object to Firestore.
  Future<void> pushToFirestore(T model) async {
    final docId = getPrimaryKey(model);
    final modelToFirestore = modelToMap(model);

    try {
      await collectionRef.doc(docId).set(modelToFirestore);
      debugPrint('Successfully added model to Firestore (ID: $docId)');
    } catch (e) {
      debugPrint('Error adding to Firestore (ID: $docId): $e');
      rethrow; // Optionally rethrow the error for the caller to handle
    }
  }

  /// Retrieves a model object from Firestore by its primary key.
  Future<T?> pullFromFirestore(String id) async {
    try {
      final docSnapshot = await collectionRef.doc(id).get();
      if (docSnapshot.exists && docSnapshot.data() != null) {
        return mapToModel(docSnapshot.data()!);
      }
      return null;
    } catch (e) {
      debugPrint('Error getting from Firestore (ID: $id): $e');
      rethrow;
    }
  }

  /// Deletes a model object from Firestore by its primary key.
  Future<void> deleteFromFirestore(String id) async {
    try {
      await collectionRef.doc(id).delete();
      debugPrint('Successfully deleted model from Firestore (ID: $id)');
    } catch (e) {
      debugPrint('Error deleting from Firestore (ID: $id): $e');
      rethrow;
    }
  }

  // Future<void> pushLocalChanges() async {
  //   final lastSyncedTimestamp =
  //       await syncMetadataSource.getLastSyncedTimestamp();
  //   final changedItems = realmCollection.getChangedSince(lastSyncedTimestamp);
  //   if (changedItems.isNotEmpty) {
  //     await firestoreCollection.uploadAll(changedItems.toList());
  //   }
  // }

  // Future<void> pullRemoteChanges({required int timestamp}) async {
  //   final query = collectionRef.where('timestamp', isGreaterThan: timestamp);

  //   final snapshot = await query.get();

  //   final remoteItems =
  //       await firestoreCollection.downloadChangedSince(lastSyncedTimestamp);
  //   if (remoteItems.isNotEmpty) {
  //     realmCollection.insertOrUpdateAll(remoteItems);

  //     // Update sync timestamp to newest item's timestamp
  //     final newTimestamp = remoteItems.map(_extractTimestamp).fold<int>(
  //           lastSyncedTimestamp,
  //           (prev, next) => next > prev ? next : prev,
  //         );
  //     await syncMetadataSource.setLastSyncedTimestamp(newTimestamp);
  //   }
  // }

  // void onNetworkReconnect() {
  //   syncModel();
  // }

  // int _extractTimestamp(T model) {
  //   if (model is CaseModel) return model.timestamp;
  //   if (model is MediaModel) return model.timestamp;
  //   throw Exception('No timestamp extractor defined for ${model.runtimeType}');
  // }
}
