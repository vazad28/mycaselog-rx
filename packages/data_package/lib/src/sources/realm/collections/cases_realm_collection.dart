// lib/src/sources/realm/realm_cases_collection.dart

import 'package:realm/realm.dart';

import '../../../../data_package.dart';

class CasesRealmCollection extends RealmCollection<CaseModel> {
  CasesRealmCollection(this.realm, this.userID);

  final Realm realm;
  final String userID;

  @override
  DbCollection get collection => DbCollection.cases;

  @override
  List<CaseModel> getAll() {
    return realm.all<CaseModel>().toList();
  }

  @override
  List<CaseModel> getChangedSince(int lastSyncedTimestamp) {
    return realm
        .query<CaseModel>(r'timestamp > $0', [lastSyncedTimestamp]).toList();
  }

  @override
  void save(CaseModel model) {
    realm.write(() {
      realm.add(model, update: true);
    });
  }

  @override
  void insertOrUpdateAll(List<CaseModel> models) {
    realm.write(() {
      for (final model in models) {
        realm.add(model, update: true);
      }
    });
  }

  @override
  void delete(String id) {
    final existing = realm.query<CaseModel>(r'id == $0', [id]).firstOrNull;
    if (existing != null) {
      realm.write(() {
        realm.delete(existing);
      });
    }
  }
}
