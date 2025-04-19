// NotesRepository
import 'package:realm/realm.dart';

import '../../data_package.dart';

class NotesRepository extends Repository<NoteModel> {
  NotesRepository({
    required super.realmCollections,
    required super.firestoreCollections,
    required super.authUser,
  });

  @override
  FirestoreCollection<NoteModel> get firestoreCollection =>
      firestoreCollections.notes;

  @override
  RealmCollection<NoteModel> get realmCollection => realmCollections.notes;

  @override
  RealmSyncMetadata<NoteModel> get syncMetadata =>
      realmCollections.createMetadata<NoteModel>();

  @override
  Future<void> delete(String id) async {
    // Implement the delete operation
    throw UnimplementedError();
  }

  @override
  RealmResults<NoteModel> getAll() {
    // TODO: implement getAll
    throw UnimplementedError();
  }

  @override
  NoteModel? getById(String id) {
    // TODO: implement getById
    throw UnimplementedError();
  }

  @override
  RealmResults<NoteModel> getSinceTimestamp(int timestamp) {
    // TODO: implement getSinceTimestamp
    throw UnimplementedError();
  }

  @override
  Future<void> save(NoteModel item) async {
    // TODO: implement save
    throw UnimplementedError();
  }
}
