// lib/src/domain/sync_source.dart

import 'domain.dart';

abstract class RealmCollection<T> {
  // The specific collection or table within the database that this source interacts with.
  DbCollection get collection;

  // Retrieves all models of type [T] from the data source.
  List<T> getAll();

  // Retrieves a list of models of type [T] that have been changed (created or updated)
  // since the provided [lastSyncedTimestamp]. The timestamp is typically a Unix timestamp.
  List<T> getChangedSince(int lastSyncedTimestamp);

  // Inserts a new [model] of type [T] into the data source or updates an existing one
  // if a model with the same identifier already exists.
  void save(T model);

  // Inserts or updates a list of [models] of type [T] in the data source.
  // For each model, it either inserts a new record or updates an existing one
  // based on its identifier.
  void insertOrUpdateAll(List<T> models);

  // Deletes a model of type [T] from the data source based on its unique [id].
  // Implementations should handle the case where a model with the given [id] does not exist.
  void delete(String id);
}

abstract class FirestoreCollection<T> {
  /// Root path of Firestore data (e.g., /data)
  String get root => '/data';

  /// Full Firestore path to collection (e.g., /data/userId/cases)
  String get path;

  /// Uploads a single model to Firestore
  Future<void> upload(T model);

  /// Uploads a batch of models to Firestore
  Future<void> uploadAll(List<T> models);

  /// Downloads all changed documents since given timestamp
  Future<List<T>> downloadChangedSince(int lastSyncedTimestamp);

  /// Returns the current server timestamp from Firestore
  //Future<int> getServerTimestamp();

  /// Returns the Firestore base path for user data.
  String getFirestoreDataPath(String userID, String collectionName) =>
      '/data/$userID/$collectionName';
}
