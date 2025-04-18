// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'template_field_model.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

// ignore_for_file: type=lint
class TemplateFieldModel extends $TemplateFieldModel
    with RealmEntity, RealmObjectBase, RealmObject {
  static var _defaultsSet = false;

  TemplateFieldModel(
    String fieldID, {
    String? title,
    String? description,
    String? suffixText,
    int idx = 0,
    bool isRequired = false,
    Iterable<String> options = const [],
    String? defaultValueJson,
    String? fieldInputType,
    String? fieldDataType,
  }) {
    if (!_defaultsSet) {
      _defaultsSet = RealmObjectBase.setDefaults<TemplateFieldModel>({
        'idx': 0,
        'isRequired': false,
      });
    }
    RealmObjectBase.set(this, 'fieldID', fieldID);
    RealmObjectBase.set(this, 'title', title);
    RealmObjectBase.set(this, 'description', description);
    RealmObjectBase.set(this, 'suffixText', suffixText);
    RealmObjectBase.set(this, 'idx', idx);
    RealmObjectBase.set(this, 'isRequired', isRequired);
    RealmObjectBase.set<RealmList<String>>(
        this, 'options', RealmList<String>(options));
    RealmObjectBase.set(this, 'defaultValueJson', defaultValueJson);
    RealmObjectBase.set(this, 'fieldType', fieldInputType);
    RealmObjectBase.set(this, 'fieldDataType', fieldDataType);
  }

  TemplateFieldModel._();

  @override
  String get fieldID => RealmObjectBase.get<String>(this, 'fieldID') as String;
  @override
  set fieldID(String value) => RealmObjectBase.set(this, 'fieldID', value);

  @override
  String? get title => RealmObjectBase.get<String>(this, 'title') as String?;
  @override
  set title(String? value) => RealmObjectBase.set(this, 'title', value);

  @override
  String? get description =>
      RealmObjectBase.get<String>(this, 'description') as String?;
  @override
  set description(String? value) =>
      RealmObjectBase.set(this, 'description', value);

  @override
  String? get suffixText =>
      RealmObjectBase.get<String>(this, 'suffixText') as String?;
  @override
  set suffixText(String? value) =>
      RealmObjectBase.set(this, 'suffixText', value);

  @override
  int get idx => RealmObjectBase.get<int>(this, 'idx') as int;
  @override
  set idx(int value) => RealmObjectBase.set(this, 'idx', value);

  @override
  bool get isRequired => RealmObjectBase.get<bool>(this, 'isRequired') as bool;
  @override
  set isRequired(bool value) => RealmObjectBase.set(this, 'isRequired', value);

  @override
  RealmList<String> get options =>
      RealmObjectBase.get<String>(this, 'options') as RealmList<String>;
  @override
  set options(covariant RealmList<String> value) =>
      throw RealmUnsupportedSetError();

  @override
  String? get defaultValueJson =>
      RealmObjectBase.get<String>(this, 'defaultValueJson') as String?;
  @override
  set defaultValueJson(String? value) =>
      RealmObjectBase.set(this, 'defaultValueJson', value);

  @override
  String? get _fieldInputType =>
      RealmObjectBase.get<String>(this, 'fieldType') as String?;
  @override
  set _fieldInputType(String? value) =>
      RealmObjectBase.set(this, 'fieldType', value);

  @override
  String? get _fieldDataType =>
      RealmObjectBase.get<String>(this, 'fieldDataType') as String?;
  @override
  set _fieldDataType(String? value) =>
      RealmObjectBase.set(this, 'fieldDataType', value);

  @override
  Stream<RealmObjectChanges<TemplateFieldModel>> get changes =>
      RealmObjectBase.getChanges<TemplateFieldModel>(this);

  @override
  Stream<RealmObjectChanges<TemplateFieldModel>> changesFor(
          [List<String>? keyPaths]) =>
      RealmObjectBase.getChangesFor<TemplateFieldModel>(this, keyPaths);

  @override
  TemplateFieldModel freeze() =>
      RealmObjectBase.freezeObject<TemplateFieldModel>(this);

  EJsonValue toEJson() {
    return <String, dynamic>{
      'fieldID': fieldID.toEJson(),
      'title': title.toEJson(),
      'description': description.toEJson(),
      'suffixText': suffixText.toEJson(),
      'idx': idx.toEJson(),
      'isRequired': isRequired.toEJson(),
      'options': options.toEJson(),
      'defaultValueJson': defaultValueJson.toEJson(),
      'fieldType': _fieldInputType.toEJson(),
      'fieldDataType': _fieldDataType.toEJson(),
    };
  }

  static EJsonValue _toEJson(TemplateFieldModel value) => value.toEJson();
  static TemplateFieldModel _fromEJson(EJsonValue ejson) {
    if (ejson is! Map<String, dynamic>) return raiseInvalidEJson(ejson);
    return switch (ejson) {
      {
        'fieldID': EJsonValue fieldID,
      } =>
        TemplateFieldModel(
          fromEJson(fieldID),
          title: fromEJson(ejson['title']),
          description: fromEJson(ejson['description']),
          suffixText: fromEJson(ejson['suffixText']),
          idx: fromEJson(ejson['idx'], defaultValue: 0),
          isRequired: fromEJson(ejson['isRequired'], defaultValue: false),
          options: fromEJson(ejson['options'], defaultValue: const []),
          defaultValueJson: fromEJson(ejson['defaultValueJson']),
          fieldInputType: fromEJson(ejson['fieldType']),
          fieldDataType: fromEJson(ejson['fieldDataType']),
        ),
      _ => raiseInvalidEJson(ejson),
    };
  }

  static final schema = () {
    RealmObjectBase.registerFactory(TemplateFieldModel._);
    register(_toEJson, _fromEJson);
    return const SchemaObject(
        ObjectType.realmObject, TemplateFieldModel, 'TemplateFieldModel', [
      SchemaProperty('fieldID', RealmPropertyType.string),
      SchemaProperty('title', RealmPropertyType.string, optional: true),
      SchemaProperty('description', RealmPropertyType.string, optional: true),
      SchemaProperty('suffixText', RealmPropertyType.string, optional: true),
      SchemaProperty('idx', RealmPropertyType.int),
      SchemaProperty('isRequired', RealmPropertyType.bool),
      SchemaProperty('options', RealmPropertyType.string,
          collectionType: RealmCollectionType.list),
      SchemaProperty('defaultValueJson', RealmPropertyType.string,
          optional: true),
      SchemaProperty('_fieldInputType', RealmPropertyType.string,
          mapTo: 'fieldType', optional: true),
      SchemaProperty('_fieldDataType', RealmPropertyType.string,
          mapTo: 'fieldDataType', optional: true),
    ]);
  }();

  @override
  SchemaObject get objectSchema => RealmObjectBase.getSchema(this) ?? schema;
}
