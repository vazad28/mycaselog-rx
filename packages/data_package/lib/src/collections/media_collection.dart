part of 'collections.dart';

class MediaCollection extends BaseCollection<MediaModel>
    with SyncManager<MediaModel> {
  MediaCollection(super.realmDatabase);

  /// The path to the media collection in the Firestore database.
  @override
  String get path => '$root/$userID/${DbCollection.media.name}';

  @override
  String getPrimaryKey(MediaModel model) => model.id;

  @override
  MediaModel mapToModel(Map<String, dynamic> json) =>
      MediaModelX.fromJson(json);

  @override
  Map<String, dynamic> modelToMap(MediaModel model) => model.toJson();

  @override
  Future<void> addToFirestore(MediaModel model) => pushToFirestore(model);

  @override
  Future<void> add(MediaModel model) {
    return realm.writeAsync(() {
      model.timestamp = ModelUtils.getTimestamp;
      realm.add<MediaModel>(model, update: true);
      pushToFirestore(model);
    });
  }

  /// ////////////////////////////////////////////////////////////////////
  /// Custom Methods
  /// ////////////////////////////////////////////////////////////////////
  /// Retrieves media items associated with a specific case ID from Realm.
  RealmResults<MediaModel> getCaseMedia(String caseID) {
    return realm
        .query<MediaModel>(r'caseID == $0 AND removed == $1', [caseID, 0]);
  }

  /// Searches for media items based on a list of IDs in Realm.
  RealmResults<MediaModel> search(Iterable<String> ids) {
    return realm.query<MediaModel>(r'caseID IN $0 AND removed == $1', [ids, 0]);
  }

  /// Updates the timestamp for a list of media items in Realm and Firestore.
  Future<void> changeTimelineMediaTimestamp(
    List<MediaModel> mediaList,
    int timestamp,
  ) {
    return realm.writeAsync(() {
      final updatedMediaList = mediaList
        ..map((e) => e.timestamp = timestamp).toList();

      realm.addAll<MediaModel>(updatedMediaList, update: true);
    });
  }
}
