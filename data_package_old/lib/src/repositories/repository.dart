import 'package:realm/realm.dart';

import '../../data_package.dart';
import '../domain/data_source.dart';
import '../sources/firestore_collection.dart';
import '../sources/realm_collection.dart';
import '../sync/sync_manager.dart';
import '../sync/sync_metadata.dart';

abstract class Repository<T extends RealmObject> {
  Repository(this.dataSource) {
    firestoreCollection = FirestoreCollection<T>(
      firestore: dataSource.firestore,
      userID: dataSource.userID,
      toJson: toJson, // Pass the toJson function
      fromJson: fromJson,
    );
    realmCollection = RealmCollection<T>(dataSource.realm);
    syncManager = SyncManager<T>(
      realmCollection: realmCollection,
      firestoreCollection: firestoreCollection,
      syncMetadata:
          SyncMetadata<T>(realm: dataSource.realm, userID: dataSource.userID),
    );
  }
  late final DataSource dataSource;

  late final SyncManager<T> syncManager;
  late final FirestoreCollection<T> firestoreCollection;
  late final RealmCollection<T> realmCollection;

  Future<List<T>> getAll();
  Future<T?> getById(String id);
  Future<void> add(T item, String id);
  Future<void> update(T item, String id);
  Future<void> delete(String id);

  T fromJson(Map<String, dynamic> json);
  Map<String, dynamic> toJson(T model);
}

class BaseRepository<T extends RealmObject> extends Repository<T> {
  BaseRepository(super.dataSource);

  @override
  Future<List<T>> getAll() {
    throw UnimplementedError();
  }

  @override
  Future<T?> getById(String id) {
    throw UnimplementedError();
  }

  @override
  Future<void> add(T item, String id) {
    throw UnimplementedError();
  }

  @override
  Future<void> update(T item, String id) {
    throw UnimplementedError();
  }

  @override
  Future<void> delete(String id) {
    throw UnimplementedError();
  }

  @override
  T fromJson(Map<String, dynamic> json) {
    // TODO: implement fromJson
    throw UnimplementedError();
  }

  @override
  Map<String, dynamic> toJson(T model) {
    // TODO: implement toJson
    throw UnimplementedError();
  }
}
