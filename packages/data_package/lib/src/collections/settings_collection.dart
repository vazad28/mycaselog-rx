part of 'collections.dart';

class SettingsCollection extends BaseCollection<SettingsModel>
    with SyncManager<SettingsModel> {
  SettingsCollection(super.realmDatabase);

  /// The path to the settings collection in the Firestore database.
  @override
  String get path => '$root/$userID/${DbCollection.settings.name}';

  @override
  String getPrimaryKey(SettingsModel model) => model.userID;

  @override
  SettingsModel mapToModel(Map<String, dynamic> json) =>
      SettingsModelX.fromJson(json);

  @override
  Map<String, dynamic> modelToMap(SettingsModel model) => model.toJson();

  @override
  Future<void> addToFirestore(SettingsModel model) => pushToFirestore(model);

  @override
  Future<void> add(SettingsModel model) {
    return realm.writeAsync(() {
      model.timestamp = ModelUtils.getTimestamp;
      realm.add<SettingsModel>(model, update: true);
      pushToFirestore(model);
    });
  }
}
