part of 'collections.dart';

class MediaCollection extends BaseCollection<MediaModel>
    with SyncManager<MediaModel>, LoggerMixin {
  MediaCollection(super.realmDatabase);

  /// The path to the media collection in the Firestore database.
  @override
  String get path => '$root/$userID/${DbCollection.media.name}';

  @override
  String getPrimaryKey(MediaModel model) => model.mediaID;

  @override
  MediaModel mapToModel(Map<String, dynamic> json) =>
      MediaModelX.fromJson(json);

  @override
  Map<String, dynamic> modelToMap(MediaModel model) => model.toJson();

  @override
  Future<void> addToFirestore(MediaModel model) => pushToFirestore(model);

  @override
  Future<void> add(MediaModel model) async {
    logger.fine('Adding media');
    await realm.writeAsync(() {
      realm.add<MediaModel>(model, update: true);

      /// Update case object if needed
      final caseModel = realm.find<CaseModel>(model.caseID);
      if (caseModel != null && !caseModel.medias.contains(model)) {
        logger.fine('Media model added to caseModel in AddMedia');
        caseModel.medias.add(model);
      }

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
  RealmResults<MediaModel> mediaByCaseIDs(
    Iterable<String> ids, {
    int removed = 0,
  }) {
    return realm
        .query<MediaModel>(r'caseID IN $0 AND removed == $1', [ids, removed]);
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
