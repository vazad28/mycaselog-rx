part of 'collections.dart';

class CasesCollection extends BaseCollection<CaseModel>
    with SyncManager<CaseModel> {
  CasesCollection(super.realmDatabase);

  /// The path to the cases collection in the Firestore database.
  @override
  String get path => '$root/$userID/${DbCollection.cases.name}';

  @override
  String getPrimaryKey(CaseModel model) => model.id;

  @override
  CaseModel mapToModel(Map<String, dynamic> json) => CaseModelX.fromJson(json);

  @override
  Map<String, dynamic> modelToMap(CaseModel model) => model.toJson();

  @override
  Future<void> addToFirestore(CaseModel model) => pushToFirestore(model);

  @override
  Future<void> add(CaseModel model) {
    return realm.writeAsync(() {
      model.timestamp = ModelUtils.getTimestamp;
      realm.add<CaseModel>(model, update: true);
      pushToFirestore(model);
    });
  }
}
