part of 'collections.dart';

class TimelineNotesCollection extends BaseCollection<TimelineNoteModel>
    with SyncManager<TimelineNoteModel> {
  TimelineNotesCollection(super.realmDatabase);

  /// The path to the cases collection in the Firestore database.
  @override
  String get path => '$root/$userID/${DbCollection.timelineNotes.name}';

  @override
  String getPrimaryKey(TimelineNoteModel model) => model.id;

  @override
  TimelineNoteModel mapToModel(Map<String, dynamic> json) =>
      TimelineNoteModelX.fromJson(json);

  @override
  Map<String, dynamic> modelToMap(TimelineNoteModel model) => model.toJson();

  @override
  Future<void> addToFirestore(TimelineNoteModel model) =>
      pushToFirestore(model);

  @override
  Future<void> add(TimelineNoteModel model) {
    return realm.writeAsync(() {
      model.timestamp = ModelUtils.getTimestamp;
      realm.add<TimelineNoteModel>(model, update: true);
      pushToFirestore(model);
    });
  }

  /// ////////////////////////////////////////////////////////////////////
  /// Custom Methods
  /// ////////////////////////////////////////////////////////////////////
  /// Get notes for a case
  RealmResults<TimelineNoteModel> getCaseNotes(String caseID) {
    return realm
        .all<TimelineNoteModel>()
        .query(r'caseID == $0 AND removed == $1', [caseID, 0]);
  }
}
