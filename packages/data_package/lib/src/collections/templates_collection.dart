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
      //return realm.deleteAll<TemplateModel>();
      model.timestamp = ModelUtils.getTimestamp;
      realm.add<TemplateModel>(model, update: true);
      pushToFirestore(model);
    });
  }

  TemplateModel? getTemplateWithVersion(String? templateID, int? versionID) {
    if (templateID == null || versionID == null) {
      throw Exception('No template id or version id provided');
    }

    final templates = realm.query<TemplateModel>(
      r'''
        removed == 0 AND 
        id == $0''',
      ['${templateID}_v$versionID'],
    );

    return templates.isEmpty ? null : templates.first;
  }

  TemplateModel getLatestTemplate(String templateID) {
    final template = realm.query<TemplateModel>(
      r'removed == 0 AND templateID == $0 AND TRUEPREDICATE SORT(versionID DESC)',
      [templateID],
    ).first;

    return template;
  }
}
