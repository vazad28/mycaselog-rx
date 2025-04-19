// lib/src/sources/realm/media_realm_collection.dart

import 'package:realm/realm.dart';

import '../../../../data_package.dart';

class MediaRealmCollection extends RealmCollection<MediaModel> {
  MediaRealmCollection(this.realm, this.userID);

  final Realm realm;
  final String userID;

  @override
  DbCollection get collection => DbCollection.media;

  @override
  List<MediaModel> getAll() {
    return realm.all<MediaModel>().toList();
  }

  @override
  List<MediaModel> getChangedSince(int lastSyncedTimestamp) {
    return realm
        .query<MediaModel>(r'timestamp > $0', [lastSyncedTimestamp]).toList();
  }

  @override
  void save(MediaModel model) {
    realm.write(() {
      realm.add(model, update: true);
    });
  }

  @override
  void insertOrUpdateAll(List<MediaModel> models) {
    realm.write(() {
      for (final model in models) {
        realm.add(model, update: true);
      }
    });
  }

  @override
  void delete(String id) {
    final existing = realm.query<MediaModel>(r'id == $0', [id]).firstOrNull;
    if (existing != null) {
      realm.write(() {
        realm.delete(existing);
      });
    }
  }
}
