// MediaRepository
import 'package:realm/realm.dart';

import '../../data_package.dart';

class MediaRepository extends Repository<MediaModel> {
  MediaRepository({
    required super.realmCollections,
    required super.firestoreCollections,
    required super.authUser,
  });

  @override
  FirestoreCollection<MediaModel> get firestoreCollection =>
      firestoreCollections.media;

  @override
  RealmCollection<MediaModel> get realmCollection => realmCollections.media;

  @override
  RealmSyncMetadata<MediaModel> get syncMetadata =>
      realmCollections.createMetadata<MediaModel>();

  @override
  Future<void> delete(String id) async {
    // Implement the delete operation
    throw UnimplementedError();
  }

  @override
  RealmResults<MediaModel> getAll() {
    // TODO: implement getAll
    throw UnimplementedError();
  }

  @override
  MediaModel? getById(String id) {
    // TODO: implement getById
    throw UnimplementedError();
  }

  @override
  RealmResults<MediaModel> getSinceTimestamp(int timestamp) {
    // TODO: implement getSinceTimestamp
    throw UnimplementedError();
  }

  @override
  Future<void> save(MediaModel item) async {
    // TODO: implement save
    throw UnimplementedError();
  }
}
