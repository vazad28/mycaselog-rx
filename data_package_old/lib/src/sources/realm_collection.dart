import 'package:realm/realm.dart';

import '../domain/domain.dart';

class RealmCollection<T extends RealmObject> {
  final Realm realm;

  RealmCollection(this.realm);

  @override
  List<T> getAll() {
    return realm.all<T>().toList();
  }

  @override
  List<T> getChangedSince(int lastSyncedTimestamp) {
    return realm
        .all<T>()
        .where((obj) => (obj as dynamic).timestamp > lastSyncedTimestamp)
        .toList();
  }

  @override
  void add(T model) {
    realm.write(() {
      realm.add(model);
    });
  }

  @override
  void insertOrUpdateAll(List<T> models) {
    realm.write(() {
      for (final model in models) {
        realm.add(model, update: true);
      }
    });
  }

  @override
  void delete(String id) {
    final obj = realm
        .all<T>()
        .firstWhere((obj) => (obj as dynamic).id == id, orElse: () => null);
    if (obj != null) {
      realm.write(() {
        realm.delete(obj);
      });
    }
  }
}
