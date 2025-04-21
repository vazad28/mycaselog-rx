part of 'collections.dart';

class TemplatesCollection extends BaseCollection<TemplateModel>
    with SyncManager<TemplateModel> {
  TemplatesCollection(super.realmDatabase);

  /// The path to the templates collection in the Firestore database.
  @override
  String get path => '$root/$userID/${DbCollection.templates.name}';

  @override
  String getPrimaryKey(TemplateModel model) => model.id;

  @override
  TemplateModel mapToModel(Map<String, dynamic> json) =>
      TemplateModelX.fromJson(json);

  @override
  Map<String, dynamic> modelToMap(TemplateModel model) => model.toJson();

  @override
  Future<void> addToFirestore(TemplateModel model) => pushToFirestore(model);

  @override
  Future<void> add(TemplateModel model) {
    return realm.writeAsync(() {
      model.timestamp = ModelUtils.getTimestamp;
      realm.add<TemplateModel>(model, update: true);
      pushToFirestore(model);
    });
  }
}
