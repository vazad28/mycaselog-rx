part of 'collections.dart';

class NotesCollection extends BaseCollection<NoteModel>
    with SyncManager<NoteModel> {
  NotesCollection(super.realmDatabase);

  /// The path to the settings collection in the Firestore database.
  @override
  String get path => '$root/$userID/${DbCollection.notes.name}';

  @override
  String getPrimaryKey(NoteModel model) => model.noteID;

  @override
  NoteModel mapToModel(Map<String, dynamic> json) => NoteModelX.fromJson(json);

  @override
  Map<String, dynamic> modelToMap(NoteModel model) => model.toJson();

  @override
  Future<void> addToFirestore(NoteModel model) => pushToFirestore(model);

  @override
  Future<void> add(NoteModel model) {
    return realm.writeAsync(() {
      model.timestamp = ModelUtils.getTimestamp;
      realm.add<NoteModel>(model, update: true);
      pushToFirestore(model);
    });
  }

  RealmResults<NoteModel> searchNotes(String searchTerm) {
    // User's search input
    final normalizedInput = searchTerm.toLowerCase();

    return realm.query<NoteModel>(
      r'title TEXT $0 OR noteText TEXT $0',
      ['$normalizedInput*'],
    );
  }
}
