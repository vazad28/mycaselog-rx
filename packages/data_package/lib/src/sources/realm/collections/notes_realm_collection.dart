// lib/src/sources/realm/realm_note_collection.dart

import 'package:realm/realm.dart';

import '../../../../data_package.dart';

class NotesRealmCollection extends RealmCollection<NoteModel> {
  NotesRealmCollection(this.realm, this.userID);

  final Realm realm;
  final String userID;

  @override
  DbCollection get collection => DbCollection.notes;

  @override
  List<NoteModel> getAll() {
    return realm.all<NoteModel>().toList();
  }

  @override
  List<NoteModel> getChangedSince(int lastSyncedTimestamp) {
    return realm
        .query<NoteModel>(r'timestamp > $0', [lastSyncedTimestamp]).toList();
  }

  @override
  void save(NoteModel model) {
    realm.write(() {
      realm.add(model, update: true);
    });
  }

  @override
  void insertOrUpdateAll(List<NoteModel> models) {
    realm.write(() {
      for (final model in models) {
        realm.add(model, update: true);
      }
    });
  }

  @override
  void delete(String id) {
    final existing = realm.query<NoteModel>(r'id == $0', [id]).firstOrNull;
    if (existing != null) {
      realm.write(() {
        realm.delete(existing);
      });
    }
  }
}
