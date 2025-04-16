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
  Repository({
    required this.realmCollections,
    required this.firestoreCollections,
    required this.authUser,
  });

  final RealmCollections realmCollections;
  final FirestoreCollections firestoreCollections;
  final AuthUser authUser;

  SyncManager<T>? _syncManager;

  SyncManager<T> get syncManager => _syncManager ??= _createSyncManager();

  SyncManager<T> _createSyncManager() => SyncManager<T>(
        realmCollection: realmCollection,
        firestoreCollection: firestoreCollection,
        syncMetadataSource: syncMetadata,
      );

  RealmCollection<T> get realmCollection;
  FirestoreCollection<T> get firestoreCollection;
  RealmSyncMetadata<T> get syncMetadata;

  @override
  Future<void> save(T model) async {
    // Step 1: Save to local Realm
    realmCollection.save(model);

    await firestoreCollection.upload(model);
  }
}
