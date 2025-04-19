// lib/src/sources/realm/realm_settings_collection.dart

import 'package:realm/realm.dart';

import '../../../../data_package.dart';

class SettingsRealmCollection extends RealmCollection<SettingsModel> {
  SettingsRealmCollection(this.realm, this.userID);

  final Realm realm;
  final String userID;

  @override
  DbCollection get collection => DbCollection.settings;

  @override
  List<SettingsModel> getAll() {
    return realm.all<SettingsModel>().toList();
  }

  @override
  List<SettingsModel> getChangedSince(int lastSyncedTimestamp) {
    return realm.query<SettingsModel>(
        r'timestamp > $0', [lastSyncedTimestamp]).toList();
  }

  @override
  void save(SettingsModel model) {
    realm.write(() {
      realm.add(model, update: true);
    });
  }

  @override
  void insertOrUpdateAll(List<SettingsModel> models) {
    realm.write(() {
      for (final model in models) {
        realm.add(model, update: true);
      }
    });
  }

  @override
  void delete(String id) {
    final existing = realm.query<SettingsModel>(r'id == $0', [id]).firstOrNull;
    if (existing != null) {
      realm.write(() {
        realm.delete(existing);
      });
    }
  }
}
