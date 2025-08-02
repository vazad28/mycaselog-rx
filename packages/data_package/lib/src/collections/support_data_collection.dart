part of 'collections.dart';

class SupportDataCollection extends BaseCollection<SupportDataModel>
    with SyncManager<SupportDataModel> {
  SupportDataCollection(super.realmDatabase);

  /// The path to the support data collection in the Firestore database.
  @override
  String get path => '$root/$userID/${DbCollection.supportData.name}';

  @override
  String getPrimaryKey(SupportDataModel model) => model.userID;

  @override
  SupportDataModel mapToModel(Map<String, dynamic> json) =>
      SupportDataModelX.fromJson(json); // Use the correct fromJson method

  @override
  Map<String, dynamic> modelToMap(SupportDataModel model) => model.toJson();

  @override
  Future<void> addToFirestore(SupportDataModel model) => pushToFirestore(model);

  @override
  Future<void> add(SupportDataModel model) {
    return realm.writeAsync(() {
      model.timestamp = ModelUtils.getTimestamp;
      realm.add<SupportDataModel>(model, update: true);
      pushToFirestore(model);
    });
  }

  RealmResults<SupportDataModel> getSupportData() {
    return realm.all<SupportDataModel>();
  }
}
