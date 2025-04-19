// lib/src/sources/realm/realm_user_collection.dart

import 'package:realm/realm.dart';

import '../../../../data_package.dart';

class UsersRealmCollection extends RealmCollection<UserModel> {
  UsersRealmCollection(this.realm, this.userID);

  final Realm realm;
  final String userID;

  @override
  DbCollection get collection => DbCollection.user;

  @override
  RealmResults<UserModel> getAll() {
    return realm.all<UserModel>();
  }

  @override
  RealmResults<UserModel> getChangedSince(int lastSyncedTimestamp) {
    return realm.query<UserModel>(r'timestamp > $0', [lastSyncedTimestamp]);
  }

  @override
  void save(UserModel model) {
    realm.write(() {
      realm.add(model, update: true);
    });
  }

  @override
  void insertOrUpdateAll(List<UserModel> models) {
    realm.write(() {
      for (final model in models) {
        realm.add(model, update: true);
      }
    });
  }

  @override
  void delete(String id) {
    final existing = realm.query<UserModel>(r'id == $0', [id]).firstOrNull;
    if (existing != null) {
      realm.write(() {
        realm.delete(existing);
      });
    }
  }
}
