// lib/src/sources/realm/realm_template_collection.dart

import 'package:realm/realm.dart';

import '../../../../data_package.dart';

class TemplatesRealmCollection extends RealmCollection<TemplateModel> {
  TemplatesRealmCollection(this.realm, this.userID);

  final Realm realm;
  final String userID;

  @override
  DbCollection get collection => DbCollection.templates;

  @override
  List<TemplateModel> getAll() {
    return realm.all<TemplateModel>().toList();
  }

  @override
  List<TemplateModel> getChangedSince(int lastSyncedTimestamp) {
    return realm.query<TemplateModel>(
        r'timestamp > $0', [lastSyncedTimestamp]).toList();
  }

  @override
  void save(TemplateModel model) {
    realm.write(() {
      realm.add(model, update: true);
    });
  }

  @override
  void insertOrUpdateAll(List<TemplateModel> models) {
    realm.write(() {
      for (final model in models) {
        realm.add(model, update: true);
      }
    });
  }

  @override
  void delete(String id) {
    final existing = realm.query<TemplateModel>(r'id == $0', [id]).firstOrNull;
    if (existing != null) {
      realm.write(() {
        realm.delete(existing);
      });
    }
  }
}
