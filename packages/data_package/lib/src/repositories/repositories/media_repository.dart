// MediaRepository
import 'package:realm/realm.dart';

import '../../../data_package.dart';

class MediaRepository extends Repository<MediaModel> {
  MediaRepository({required super.dataSource});

  @override
  FirestoreCollection<MediaModel> get firestoreCollection =>
      dataSource.firestoreCollections.media;

  @override
  RealmCollection<MediaModel> get realmCollection =>
      dataSource.realmCollections.media;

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
