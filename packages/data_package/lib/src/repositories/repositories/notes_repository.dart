// NotesRepository
import 'package:realm/realm.dart';

import '../../../data_package.dart';

class NotesRepository extends Repository<NoteModel> {
  NotesRepository({required super.dataSource});

  @override
  FirestoreCollection<NoteModel> get firestoreCollection =>
      dataSource.firestoreCollections.notes;

  @override
  RealmCollection<NoteModel> get realmCollection =>
      dataSource.realmCollections.notes;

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
