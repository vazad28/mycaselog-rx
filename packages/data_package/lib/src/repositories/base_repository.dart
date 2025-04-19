import 'package:auth_package/auth_package.dart';
import 'package:realm/realm.dart';

import '../../data_package.dart';

abstract class BaseRepository<T extends RealmObject> {
  // Retrieves all items from Realm, optionally sorted by a specific field
  RealmResults<T> getAll();

  T? getById(String id);

  RealmResults<T> getSinceTimestamp(int timestamp);

  Future<void> save(T model);
  Future<void> delete(String id);
}

abstract class Repository<T extends RealmObject> implements BaseRepository<T> {
  Repository({required this.dataSource});

  final DataSource dataSource;

  /// create instance of sync Manager for each model
  SyncManager<T>? _syncManager;

  SyncManager<T> get syncManager => _syncManager ??= _createSyncManager();

  SyncManager<T> _createSyncManager() => SyncManager<T>(
        realmCollection: realmCollection,
        firestoreCollection: firestoreCollection,
        syncMetadataSource: dataSource.realmCollections.createMetadata<T>(),
      );

  RealmCollection<T> get realmCollection;
  FirestoreCollection<T> get firestoreCollection;

  @override
  Future<void> save(T model) async {
    realmCollection.save(model);

    await firestoreCollection.upload(model);
  }
}
