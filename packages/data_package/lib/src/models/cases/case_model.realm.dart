// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'case_model.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
class CaseModel extends _CaseModel
    with RealmEntity, RealmObjectBase, RealmObject {
  static var _defaultsSet = false;

  CaseModel(
    String caseID, {
    int surgeryDate = 0,
    int createdAt = 0,
    String? anesthesia,
    Iterable<String> anesthesiaBlock = const [],
    String asa = '2',
    Iterable<String> assistant = const [],
    String? comments,
    String? cpt,
    String? diagnosis,
    int ebl = 0,
    String? icd,
    String? location,
    String? side,
    String? surgery,
    String? templateID,
    int? versionID,
    int removed = 0,
    int timestamp = 0,
    PatientModel? patientModel,
    String? fieldValuesJson,
    Iterable<MediaModel> medias = const [],
    Iterable<TimelineNoteModel> notes = const [],
    String? searchText,
  }) {
    if (!_defaultsSet) {
      _defaultsSet = RealmObjectBase.setDefaults<CaseModel>({
        'surgeryDate': 0,
        'createdAt': 0,
        'asa': '2',
        'ebl': 0,
        'removed': 0,
        'timestamp': 0,
      });
    }
    RealmObjectBase.set(this, 'caseID', caseID);
    RealmObjectBase.set(this, 'surgeryDate', surgeryDate);
    RealmObjectBase.set(this, 'createdAt', createdAt);
    RealmObjectBase.set(this, 'anesthesia', anesthesia);
    RealmObjectBase.set<RealmList<String>>(
        this, 'anesthesiaBlock', RealmList<String>(anesthesiaBlock));
    RealmObjectBase.set(this, 'asa', asa);
    RealmObjectBase.set<RealmList<String>>(
        this, 'assistant', RealmList<String>(assistant));
    RealmObjectBase.set(this, 'comments', comments);
    RealmObjectBase.set(this, 'cpt', cpt);
    RealmObjectBase.set(this, 'diagnosis', diagnosis);
    RealmObjectBase.set(this, 'ebl', ebl);
    RealmObjectBase.set(this, 'icd', icd);
    RealmObjectBase.set(this, 'location', location);
    RealmObjectBase.set(this, 'side', side);
    RealmObjectBase.set(this, 'surgery', surgery);
    RealmObjectBase.set(this, 'templateID', templateID);
    RealmObjectBase.set(this, 'versionID', versionID);
    RealmObjectBase.set(this, 'removed', removed);
    RealmObjectBase.set(this, 'timestamp', timestamp);
    RealmObjectBase.set(this, 'patientModel', patientModel);
    RealmObjectBase.set(this, 'fieldValuesJson', fieldValuesJson);
    RealmObjectBase.set<RealmList<MediaModel>>(
        this, 'medias', RealmList<MediaModel>(medias));
    RealmObjectBase.set<RealmList<TimelineNoteModel>>(
        this, 'notes', RealmList<TimelineNoteModel>(notes));
    RealmObjectBase.set(this, 'searchText', searchText);
  }

  CaseModel._();

  @override
  String get caseID => RealmObjectBase.get<String>(this, 'caseID') as String;
  @override
  set caseID(String value) => RealmObjectBase.set(this, 'caseID', value);

  @override
  int get surgeryDate => RealmObjectBase.get<int>(this, 'surgeryDate') as int;
  @override
  set surgeryDate(int value) => RealmObjectBase.set(this, 'surgeryDate', value);

  @override
  int get createdAt => RealmObjectBase.get<int>(this, 'createdAt') as int;
  @override
  set createdAt(int value) => RealmObjectBase.set(this, 'createdAt', value);

  @override
  String? get anesthesia =>
      RealmObjectBase.get<String>(this, 'anesthesia') as String?;
  @override
  set anesthesia(String? value) =>
      RealmObjectBase.set(this, 'anesthesia', value);

  @override
  RealmList<String> get anesthesiaBlock =>
      RealmObjectBase.get<String>(this, 'anesthesiaBlock') as RealmList<String>;
  @override
  set anesthesiaBlock(covariant RealmList<String> value) =>
      throw RealmUnsupportedSetError();

  @override
  String get asa => RealmObjectBase.get<String>(this, 'asa') as String;
  @override
  set asa(String value) => RealmObjectBase.set(this, 'asa', value);

  @override
  RealmList<String> get assistant =>
      RealmObjectBase.get<String>(this, 'assistant') as RealmList<String>;
  @override
  set assistant(covariant RealmList<String> value) =>
      throw RealmUnsupportedSetError();

  @override
  String? get comments =>
      RealmObjectBase.get<String>(this, 'comments') as String?;
  @override
  set comments(String? value) => RealmObjectBase.set(this, 'comments', value);

  @override
  String? get cpt => RealmObjectBase.get<String>(this, 'cpt') as String?;
  @override
  set cpt(String? value) => RealmObjectBase.set(this, 'cpt', value);

  @override
  String? get diagnosis =>
      RealmObjectBase.get<String>(this, 'diagnosis') as String?;
  @override
  set diagnosis(String? value) => RealmObjectBase.set(this, 'diagnosis', value);

  @override
  int get ebl => RealmObjectBase.get<int>(this, 'ebl') as int;
  @override
  set ebl(int value) => RealmObjectBase.set(this, 'ebl', value);

  @override
  String? get icd => RealmObjectBase.get<String>(this, 'icd') as String?;
  @override
  set icd(String? value) => RealmObjectBase.set(this, 'icd', value);

  @override
  String? get location =>
      RealmObjectBase.get<String>(this, 'location') as String?;
  @override
  set location(String? value) => RealmObjectBase.set(this, 'location', value);

  @override
  String? get side => RealmObjectBase.get<String>(this, 'side') as String?;
  @override
  set side(String? value) => RealmObjectBase.set(this, 'side', value);

  @override
  String? get surgery =>
      RealmObjectBase.get<String>(this, 'surgery') as String?;
  @override
  set surgery(String? value) => RealmObjectBase.set(this, 'surgery', value);

  @override
  String? get templateID =>
      RealmObjectBase.get<String>(this, 'templateID') as String?;
  @override
  set templateID(String? value) =>
      RealmObjectBase.set(this, 'templateID', value);

  @override
  int? get versionID => RealmObjectBase.get<int>(this, 'versionID') as int?;
  @override
  set versionID(int? value) => RealmObjectBase.set(this, 'versionID', value);

  @override
  int get removed => RealmObjectBase.get<int>(this, 'removed') as int;
  @override
  set removed(int value) => RealmObjectBase.set(this, 'removed', value);

  @override
  int get timestamp => RealmObjectBase.get<int>(this, 'timestamp') as int;
  @override
  set timestamp(int value) => RealmObjectBase.set(this, 'timestamp', value);

  @override
  PatientModel? get patientModel =>
      RealmObjectBase.get<PatientModel>(this, 'patientModel') as PatientModel?;
  @override
  set patientModel(covariant PatientModel? value) =>
      RealmObjectBase.set(this, 'patientModel', value);

  @override
  String? get fieldValuesJson =>
      RealmObjectBase.get<String>(this, 'fieldValuesJson') as String?;
  @override
  set fieldValuesJson(String? value) =>
      RealmObjectBase.set(this, 'fieldValuesJson', value);

  @override
  RealmList<MediaModel> get medias =>
      RealmObjectBase.get<MediaModel>(this, 'medias') as RealmList<MediaModel>;
  @override
  set medias(covariant RealmList<MediaModel> value) =>
      throw RealmUnsupportedSetError();

  @override
  RealmList<TimelineNoteModel> get notes =>
      RealmObjectBase.get<TimelineNoteModel>(this, 'notes')
          as RealmList<TimelineNoteModel>;
  @override
  set notes(covariant RealmList<TimelineNoteModel> value) =>
      throw RealmUnsupportedSetError();

  @override
  String? get searchText =>
      RealmObjectBase.get<String>(this, 'searchText') as String?;
  @override
  set searchText(String? value) =>
      RealmObjectBase.set(this, 'searchText', value);

  @override
  Stream<RealmObjectChanges<CaseModel>> get changes =>
      RealmObjectBase.getChanges<CaseModel>(this);

  @override
  Stream<RealmObjectChanges<CaseModel>> changesFor([List<String>? keyPaths]) =>
      RealmObjectBase.getChangesFor<CaseModel>(this, keyPaths);

  @override
  CaseModel freeze() => RealmObjectBase.freezeObject<CaseModel>(this);

  EJsonValue toEJson() {
    return <String, dynamic>{
      'caseID': caseID.toEJson(),
      'surgeryDate': surgeryDate.toEJson(),
      'createdAt': createdAt.toEJson(),
      'anesthesia': anesthesia.toEJson(),
      'anesthesiaBlock': anesthesiaBlock.toEJson(),
      'asa': asa.toEJson(),
      'assistant': assistant.toEJson(),
      'comments': comments.toEJson(),
      'cpt': cpt.toEJson(),
      'diagnosis': diagnosis.toEJson(),
      'ebl': ebl.toEJson(),
      'icd': icd.toEJson(),
      'location': location.toEJson(),
      'side': side.toEJson(),
      'surgery': surgery.toEJson(),
      'templateID': templateID.toEJson(),
      'versionID': versionID.toEJson(),
      'removed': removed.toEJson(),
      'timestamp': timestamp.toEJson(),
      'patientModel': patientModel.toEJson(),
      'fieldValuesJson': fieldValuesJson.toEJson(),
      'medias': medias.toEJson(),
      'notes': notes.toEJson(),
      'searchText': searchText.toEJson(),
    };
  }

  static EJsonValue _toEJson(CaseModel value) => value.toEJson();
  static CaseModel _fromEJson(EJsonValue ejson) {
    if (ejson is! Map<String, dynamic>) return raiseInvalidEJson(ejson);
    return switch (ejson) {
      {
        'caseID': EJsonValue caseID,
      } =>
        CaseModel(
          fromEJson(caseID),
          surgeryDate: fromEJson(ejson['surgeryDate'], defaultValue: 0),
          createdAt: fromEJson(ejson['createdAt'], defaultValue: 0),
          anesthesia: fromEJson(ejson['anesthesia']),
          anesthesiaBlock:
              fromEJson(ejson['anesthesiaBlock'], defaultValue: const []),
          asa: fromEJson(ejson['asa'], defaultValue: '2'),
          assistant: fromEJson(ejson['assistant'], defaultValue: const []),
          comments: fromEJson(ejson['comments']),
          cpt: fromEJson(ejson['cpt']),
          diagnosis: fromEJson(ejson['diagnosis']),
          ebl: fromEJson(ejson['ebl'], defaultValue: 0),
          icd: fromEJson(ejson['icd']),
          location: fromEJson(ejson['location']),
          side: fromEJson(ejson['side']),
          surgery: fromEJson(ejson['surgery']),
          templateID: fromEJson(ejson['templateID']),
          versionID: fromEJson(ejson['versionID']),
          removed: fromEJson(ejson['removed'], defaultValue: 0),
          timestamp: fromEJson(ejson['timestamp'], defaultValue: 0),
          patientModel: fromEJson(ejson['patientModel']),
          fieldValuesJson: fromEJson(ejson['fieldValuesJson']),
          medias: fromEJson(ejson['medias'], defaultValue: const []),
          notes: fromEJson(ejson['notes'], defaultValue: const []),
          searchText: fromEJson(ejson['searchText']),
        ),
      _ => raiseInvalidEJson(ejson),
    };
  }

  static final schema = () {
    RealmObjectBase.registerFactory(CaseModel._);
    register(_toEJson, _fromEJson);
    return const SchemaObject(ObjectType.realmObject, CaseModel, 'CaseModel', [
      SchemaProperty('caseID', RealmPropertyType.string, primaryKey: true),
      SchemaProperty('surgeryDate', RealmPropertyType.int),
      SchemaProperty('createdAt', RealmPropertyType.int),
      SchemaProperty('anesthesia', RealmPropertyType.string, optional: true),
      SchemaProperty('anesthesiaBlock', RealmPropertyType.string,
          collectionType: RealmCollectionType.list),
      SchemaProperty('asa', RealmPropertyType.string),
      SchemaProperty('assistant', RealmPropertyType.string,
          collectionType: RealmCollectionType.list),
      SchemaProperty('comments', RealmPropertyType.string,
          optional: true, indexType: RealmIndexType.fullText),
      SchemaProperty('cpt', RealmPropertyType.string, optional: true),
      SchemaProperty('diagnosis', RealmPropertyType.string,
          optional: true, indexType: RealmIndexType.fullText),
      SchemaProperty('ebl', RealmPropertyType.int),
      SchemaProperty('icd', RealmPropertyType.string, optional: true),
      SchemaProperty('location', RealmPropertyType.string,
          optional: true, indexType: RealmIndexType.regular),
      SchemaProperty('side', RealmPropertyType.string, optional: true),
      SchemaProperty('surgery', RealmPropertyType.string,
          optional: true, indexType: RealmIndexType.fullText),
      SchemaProperty('templateID', RealmPropertyType.string, optional: true),
      SchemaProperty('versionID', RealmPropertyType.int, optional: true),
      SchemaProperty('removed', RealmPropertyType.int,
          indexType: RealmIndexType.regular),
      SchemaProperty('timestamp', RealmPropertyType.int),
      SchemaProperty('patientModel', RealmPropertyType.object,
          optional: true, linkTarget: 'PatientModel'),
      SchemaProperty('fieldValuesJson', RealmPropertyType.string,
          optional: true),
      SchemaProperty('medias', RealmPropertyType.object,
          linkTarget: 'MediaModel', collectionType: RealmCollectionType.list),
      SchemaProperty('notes', RealmPropertyType.object,
          linkTarget: 'TimelineNoteModel',
          collectionType: RealmCollectionType.list),
      SchemaProperty('searchText', RealmPropertyType.string, optional: true),
    ]);
  }();

  @override
  SchemaObject get objectSchema => RealmObjectBase.getSchema(this) ?? schema;
}

class PatientModel extends _PatientModel
    with RealmEntity, RealmObjectBase, RealmObject {
  PatientModel(
    String? patientID, {
    String? crypt,
    String? initials,
    String? name,
    String? yob,
    double? bmi,
    String? gender,
    String? mrn,
    String? phone,
    String? address,
  }) {
    RealmObjectBase.set(this, 'patientID', patientID);
    RealmObjectBase.set(this, 'crypt', crypt);
    RealmObjectBase.set(this, 'initials', initials);
    RealmObjectBase.set(this, 'name', name);
    RealmObjectBase.set(this, 'yob', yob);
    RealmObjectBase.set(this, 'bmi', bmi);
    RealmObjectBase.set(this, 'gender', gender);
    RealmObjectBase.set(this, 'mrn', mrn);
    RealmObjectBase.set(this, 'phone', phone);
    RealmObjectBase.set(this, 'address', address);
  }

  PatientModel._();

  @override
  String? get patientID =>
      RealmObjectBase.get<String>(this, 'patientID') as String?;
  @override
  set patientID(String? value) => RealmObjectBase.set(this, 'patientID', value);

  @override
  String? get crypt => RealmObjectBase.get<String>(this, 'crypt') as String?;
  @override
  set crypt(String? value) => RealmObjectBase.set(this, 'crypt', value);

  @override
  String? get initials =>
      RealmObjectBase.get<String>(this, 'initials') as String?;
  @override
  set initials(String? value) => RealmObjectBase.set(this, 'initials', value);

  @override
  String? get name => RealmObjectBase.get<String>(this, 'name') as String?;
  @override
  set name(String? value) => RealmObjectBase.set(this, 'name', value);

  @override
  String? get yob => RealmObjectBase.get<String>(this, 'yob') as String?;
  @override
  set yob(String? value) => RealmObjectBase.set(this, 'yob', value);

  @override
  double? get bmi => RealmObjectBase.get<double>(this, 'bmi') as double?;
  @override
  set bmi(double? value) => RealmObjectBase.set(this, 'bmi', value);

  @override
  String? get gender => RealmObjectBase.get<String>(this, 'gender') as String?;
  @override
  set gender(String? value) => RealmObjectBase.set(this, 'gender', value);

  @override
  String? get mrn => RealmObjectBase.get<String>(this, 'mrn') as String?;
  @override
  set mrn(String? value) => RealmObjectBase.set(this, 'mrn', value);

  @override
  String? get phone => RealmObjectBase.get<String>(this, 'phone') as String?;
  @override
  set phone(String? value) => RealmObjectBase.set(this, 'phone', value);

  @override
  String? get address =>
      RealmObjectBase.get<String>(this, 'address') as String?;
  @override
  set address(String? value) => RealmObjectBase.set(this, 'address', value);

  @override
  Stream<RealmObjectChanges<PatientModel>> get changes =>
      RealmObjectBase.getChanges<PatientModel>(this);

  @override
  Stream<RealmObjectChanges<PatientModel>> changesFor(
          [List<String>? keyPaths]) =>
      RealmObjectBase.getChangesFor<PatientModel>(this, keyPaths);

  @override
  PatientModel freeze() => RealmObjectBase.freezeObject<PatientModel>(this);

  EJsonValue toEJson() {
    return <String, dynamic>{
      'patientID': patientID.toEJson(),
      'crypt': crypt.toEJson(),
      'initials': initials.toEJson(),
      'name': name.toEJson(),
      'yob': yob.toEJson(),
      'bmi': bmi.toEJson(),
      'gender': gender.toEJson(),
      'mrn': mrn.toEJson(),
      'phone': phone.toEJson(),
      'address': address.toEJson(),
    };
  }

  static EJsonValue _toEJson(PatientModel value) => value.toEJson();
  static PatientModel _fromEJson(EJsonValue ejson) {
    if (ejson is! Map<String, dynamic>) return raiseInvalidEJson(ejson);
    return switch (ejson) {
      {
        'patientID': EJsonValue patientID,
      } =>
        PatientModel(
          fromEJson(ejson['patientID']),
          crypt: fromEJson(ejson['crypt']),
          initials: fromEJson(ejson['initials']),
          name: fromEJson(ejson['name']),
          yob: fromEJson(ejson['yob']),
          bmi: fromEJson(ejson['bmi']),
          gender: fromEJson(ejson['gender']),
          mrn: fromEJson(ejson['mrn']),
          phone: fromEJson(ejson['phone']),
          address: fromEJson(ejson['address']),
        ),
      _ => raiseInvalidEJson(ejson),
    };
  }

  static final schema = () {
    RealmObjectBase.registerFactory(PatientModel._);
    register(_toEJson, _fromEJson);
    return const SchemaObject(
        ObjectType.realmObject, PatientModel, 'PatientModel', [
      SchemaProperty('patientID', RealmPropertyType.string,
          optional: true, primaryKey: true),
      SchemaProperty('crypt', RealmPropertyType.string, optional: true),
      SchemaProperty('initials', RealmPropertyType.string,
          optional: true, indexType: RealmIndexType.fullText),
      SchemaProperty('name', RealmPropertyType.string,
          optional: true, indexType: RealmIndexType.fullText),
      SchemaProperty('yob', RealmPropertyType.string, optional: true),
      SchemaProperty('bmi', RealmPropertyType.double, optional: true),
      SchemaProperty('gender', RealmPropertyType.string, optional: true),
      SchemaProperty('mrn', RealmPropertyType.string, optional: true),
      SchemaProperty('phone', RealmPropertyType.string, optional: true),
      SchemaProperty('address', RealmPropertyType.string, optional: true),
    ]);
  }();

  @override
  SchemaObject get objectSchema => RealmObjectBase.getSchema(this) ?? schema;
}

class MediaModel extends _MediaModel
    with RealmEntity, RealmObjectBase, RealmObject {
  static var _defaultsSet = false;

  MediaModel(
    String mediaID,
    String authorID, {
    String caseID = 'unknown',
    String? fileType,
    String? fileName,
    String? fileUri,
    String? mediumUri,
    String? thumbUri,
    String? status,
    String? comment,
    int removed = 0,
    int createdAt = 0,
    int timestamp = 0,
  }) {
    if (!_defaultsSet) {
      _defaultsSet = RealmObjectBase.setDefaults<MediaModel>({
        'caseID': 'unknown',
        'removed': 0,
        'createdAt': 0,
        'timestamp': 0,
      });
    }
    RealmObjectBase.set(this, 'mediaID', mediaID);
    RealmObjectBase.set(this, 'authorID', authorID);
    RealmObjectBase.set(this, 'caseID', caseID);
    RealmObjectBase.set(this, 'fileType', fileType);
    RealmObjectBase.set(this, 'fileName', fileName);
    RealmObjectBase.set(this, 'fileUri', fileUri);
    RealmObjectBase.set(this, 'mediumUri', mediumUri);
    RealmObjectBase.set(this, 'thumbUri', thumbUri);
    RealmObjectBase.set(this, 'status', status);
    RealmObjectBase.set(this, 'comment', comment);
    RealmObjectBase.set(this, 'removed', removed);
    RealmObjectBase.set(this, 'createdAt', createdAt);
    RealmObjectBase.set(this, 'timestamp', timestamp);
  }

  MediaModel._();

  @override
  String get mediaID => RealmObjectBase.get<String>(this, 'mediaID') as String;
  @override
  set mediaID(String value) => RealmObjectBase.set(this, 'mediaID', value);

  @override
  String get authorID =>
      RealmObjectBase.get<String>(this, 'authorID') as String;
  @override
  set authorID(String value) => RealmObjectBase.set(this, 'authorID', value);

  @override
  String get caseID => RealmObjectBase.get<String>(this, 'caseID') as String;
  @override
  set caseID(String value) => RealmObjectBase.set(this, 'caseID', value);

  @override
  String? get fileType =>
      RealmObjectBase.get<String>(this, 'fileType') as String?;
  @override
  set fileType(String? value) => RealmObjectBase.set(this, 'fileType', value);

  @override
  String? get fileName =>
      RealmObjectBase.get<String>(this, 'fileName') as String?;
  @override
  set fileName(String? value) => RealmObjectBase.set(this, 'fileName', value);

  @override
  String? get fileUri =>
      RealmObjectBase.get<String>(this, 'fileUri') as String?;
  @override
  set fileUri(String? value) => RealmObjectBase.set(this, 'fileUri', value);

  @override
  String? get mediumUri =>
      RealmObjectBase.get<String>(this, 'mediumUri') as String?;
  @override
  set mediumUri(String? value) => RealmObjectBase.set(this, 'mediumUri', value);

  @override
  String? get thumbUri =>
      RealmObjectBase.get<String>(this, 'thumbUri') as String?;
  @override
  set thumbUri(String? value) => RealmObjectBase.set(this, 'thumbUri', value);

  @override
  String? get _status => RealmObjectBase.get<String>(this, 'status') as String?;
  @override
  set _status(String? value) => RealmObjectBase.set(this, 'status', value);

  @override
  String? get comment =>
      RealmObjectBase.get<String>(this, 'comment') as String?;
  @override
  set comment(String? value) => RealmObjectBase.set(this, 'comment', value);

  @override
  int get removed => RealmObjectBase.get<int>(this, 'removed') as int;
  @override
  set removed(int value) => RealmObjectBase.set(this, 'removed', value);

  @override
  int get createdAt => RealmObjectBase.get<int>(this, 'createdAt') as int;
  @override
  set createdAt(int value) => RealmObjectBase.set(this, 'createdAt', value);

  @override
  int get timestamp => RealmObjectBase.get<int>(this, 'timestamp') as int;
  @override
  set timestamp(int value) => RealmObjectBase.set(this, 'timestamp', value);

  @override
  RealmResults<CaseModel> get linkedCaseModel {
    if (!isManaged) {
      throw RealmError('Using backlinks is only possible for managed objects.');
    }
    return RealmObjectBase.get<CaseModel>(this, 'linkedCaseModel')
        as RealmResults<CaseModel>;
  }

  @override
  set linkedCaseModel(covariant RealmResults<CaseModel> value) =>
      throw RealmUnsupportedSetError();

  @override
  Stream<RealmObjectChanges<MediaModel>> get changes =>
      RealmObjectBase.getChanges<MediaModel>(this);

  @override
  Stream<RealmObjectChanges<MediaModel>> changesFor([List<String>? keyPaths]) =>
      RealmObjectBase.getChangesFor<MediaModel>(this, keyPaths);

  @override
  MediaModel freeze() => RealmObjectBase.freezeObject<MediaModel>(this);

  EJsonValue toEJson() {
    return <String, dynamic>{
      'mediaID': mediaID.toEJson(),
      'authorID': authorID.toEJson(),
      'caseID': caseID.toEJson(),
      'fileType': fileType.toEJson(),
      'fileName': fileName.toEJson(),
      'fileUri': fileUri.toEJson(),
      'mediumUri': mediumUri.toEJson(),
      'thumbUri': thumbUri.toEJson(),
      'status': _status.toEJson(),
      'comment': comment.toEJson(),
      'removed': removed.toEJson(),
      'createdAt': createdAt.toEJson(),
      'timestamp': timestamp.toEJson(),
    };
  }

  static EJsonValue _toEJson(MediaModel value) => value.toEJson();
  static MediaModel _fromEJson(EJsonValue ejson) {
    if (ejson is! Map<String, dynamic>) return raiseInvalidEJson(ejson);
    return switch (ejson) {
      {
        'mediaID': EJsonValue mediaID,
        'authorID': EJsonValue authorID,
      } =>
        MediaModel(
          fromEJson(mediaID),
          fromEJson(authorID),
          caseID: fromEJson(ejson['caseID'], defaultValue: 'unknown'),
          fileType: fromEJson(ejson['fileType']),
          fileName: fromEJson(ejson['fileName']),
          fileUri: fromEJson(ejson['fileUri']),
          mediumUri: fromEJson(ejson['mediumUri']),
          thumbUri: fromEJson(ejson['thumbUri']),
          status: fromEJson(ejson['status']),
          comment: fromEJson(ejson['comment']),
          removed: fromEJson(ejson['removed'], defaultValue: 0),
          createdAt: fromEJson(ejson['createdAt'], defaultValue: 0),
          timestamp: fromEJson(ejson['timestamp'], defaultValue: 0),
        ),
      _ => raiseInvalidEJson(ejson),
    };
  }

  static final schema = () {
    RealmObjectBase.registerFactory(MediaModel._);
    register(_toEJson, _fromEJson);
    return const SchemaObject(
        ObjectType.realmObject, MediaModel, 'MediaModel', [
      SchemaProperty('mediaID', RealmPropertyType.string, primaryKey: true),
      SchemaProperty('authorID', RealmPropertyType.string),
      SchemaProperty('caseID', RealmPropertyType.string),
      SchemaProperty('fileType', RealmPropertyType.string, optional: true),
      SchemaProperty('fileName', RealmPropertyType.string, optional: true),
      SchemaProperty('fileUri', RealmPropertyType.string, optional: true),
      SchemaProperty('mediumUri', RealmPropertyType.string, optional: true),
      SchemaProperty('thumbUri', RealmPropertyType.string, optional: true),
      SchemaProperty('_status', RealmPropertyType.string,
          mapTo: 'status', optional: true),
      SchemaProperty('comment', RealmPropertyType.string,
          optional: true, indexType: RealmIndexType.fullText),
      SchemaProperty('removed', RealmPropertyType.int,
          indexType: RealmIndexType.regular),
      SchemaProperty('createdAt', RealmPropertyType.int),
      SchemaProperty('timestamp', RealmPropertyType.int),
      SchemaProperty('linkedCaseModel', RealmPropertyType.linkingObjects,
          linkOriginProperty: 'medias',
          collectionType: RealmCollectionType.list,
          linkTarget: 'CaseModel'),
    ]);
  }();

  @override
  SchemaObject get objectSchema => RealmObjectBase.getSchema(this) ?? schema;
}

class TimelineNoteModel extends _TimelineNoteModel
    with RealmEntity, RealmObjectBase, RealmObject {
  static var _defaultsSet = false;

  TimelineNoteModel(
    String timelineNoteID, {
    String authorID = 'unknown',
    String caseID = 'unknown',
    String? note,
    int createdAt = 0,
    int timestamp = 0,
    int removed = 0,
  }) {
    if (!_defaultsSet) {
      _defaultsSet = RealmObjectBase.setDefaults<TimelineNoteModel>({
        'authorID': 'unknown',
        'caseID': 'unknown',
        'createdAt': 0,
        'timestamp': 0,
        'removed': 0,
      });
    }
    RealmObjectBase.set(this, 'timelineNoteID', timelineNoteID);
    RealmObjectBase.set(this, 'authorID', authorID);
    RealmObjectBase.set(this, 'caseID', caseID);
    RealmObjectBase.set(this, 'note', note);
    RealmObjectBase.set(this, 'createdAt', createdAt);
    RealmObjectBase.set(this, 'timestamp', timestamp);
    RealmObjectBase.set(this, 'removed', removed);
  }

  TimelineNoteModel._();

  @override
  String get timelineNoteID =>
      RealmObjectBase.get<String>(this, 'timelineNoteID') as String;
  @override
  set timelineNoteID(String value) =>
      RealmObjectBase.set(this, 'timelineNoteID', value);

  @override
  String get authorID =>
      RealmObjectBase.get<String>(this, 'authorID') as String;
  @override
  set authorID(String value) => RealmObjectBase.set(this, 'authorID', value);

  @override
  String get caseID => RealmObjectBase.get<String>(this, 'caseID') as String;
  @override
  set caseID(String value) => RealmObjectBase.set(this, 'caseID', value);

  @override
  String? get note => RealmObjectBase.get<String>(this, 'note') as String?;
  @override
  set note(String? value) => RealmObjectBase.set(this, 'note', value);

  @override
  int get createdAt => RealmObjectBase.get<int>(this, 'createdAt') as int;
  @override
  set createdAt(int value) => RealmObjectBase.set(this, 'createdAt', value);

  @override
  int get timestamp => RealmObjectBase.get<int>(this, 'timestamp') as int;
  @override
  set timestamp(int value) => RealmObjectBase.set(this, 'timestamp', value);

  @override
  int get removed => RealmObjectBase.get<int>(this, 'removed') as int;
  @override
  set removed(int value) => RealmObjectBase.set(this, 'removed', value);

  @override
  RealmResults<CaseModel> get linkedCaseModel {
    if (!isManaged) {
      throw RealmError('Using backlinks is only possible for managed objects.');
    }
    return RealmObjectBase.get<CaseModel>(this, 'linkedCaseModel')
        as RealmResults<CaseModel>;
  }

  @override
  set linkedCaseModel(covariant RealmResults<CaseModel> value) =>
      throw RealmUnsupportedSetError();

  @override
  Stream<RealmObjectChanges<TimelineNoteModel>> get changes =>
      RealmObjectBase.getChanges<TimelineNoteModel>(this);

  @override
  Stream<RealmObjectChanges<TimelineNoteModel>> changesFor(
          [List<String>? keyPaths]) =>
      RealmObjectBase.getChangesFor<TimelineNoteModel>(this, keyPaths);

  @override
  TimelineNoteModel freeze() =>
      RealmObjectBase.freezeObject<TimelineNoteModel>(this);

  EJsonValue toEJson() {
    return <String, dynamic>{
      'timelineNoteID': timelineNoteID.toEJson(),
      'authorID': authorID.toEJson(),
      'caseID': caseID.toEJson(),
      'note': note.toEJson(),
      'createdAt': createdAt.toEJson(),
      'timestamp': timestamp.toEJson(),
      'removed': removed.toEJson(),
    };
  }

  static EJsonValue _toEJson(TimelineNoteModel value) => value.toEJson();
  static TimelineNoteModel _fromEJson(EJsonValue ejson) {
    if (ejson is! Map<String, dynamic>) return raiseInvalidEJson(ejson);
    return switch (ejson) {
      {
        'timelineNoteID': EJsonValue timelineNoteID,
      } =>
        TimelineNoteModel(
          fromEJson(timelineNoteID),
          authorID: fromEJson(ejson['authorID'], defaultValue: 'unknown'),
          caseID: fromEJson(ejson['caseID'], defaultValue: 'unknown'),
          note: fromEJson(ejson['note']),
          createdAt: fromEJson(ejson['createdAt'], defaultValue: 0),
          timestamp: fromEJson(ejson['timestamp'], defaultValue: 0),
          removed: fromEJson(ejson['removed'], defaultValue: 0),
        ),
      _ => raiseInvalidEJson(ejson),
    };
  }

  static final schema = () {
    RealmObjectBase.registerFactory(TimelineNoteModel._);
    register(_toEJson, _fromEJson);
    return const SchemaObject(
        ObjectType.realmObject, TimelineNoteModel, 'TimelineNoteModel', [
      SchemaProperty('timelineNoteID', RealmPropertyType.string,
          primaryKey: true),
      SchemaProperty('authorID', RealmPropertyType.string),
      SchemaProperty('caseID', RealmPropertyType.string),
      SchemaProperty('note', RealmPropertyType.string,
          optional: true, indexType: RealmIndexType.fullText),
      SchemaProperty('createdAt', RealmPropertyType.int,
          indexType: RealmIndexType.regular),
      SchemaProperty('timestamp', RealmPropertyType.int),
      SchemaProperty('removed', RealmPropertyType.int),
      SchemaProperty('linkedCaseModel', RealmPropertyType.linkingObjects,
          linkOriginProperty: 'notes',
          collectionType: RealmCollectionType.list,
          linkTarget: 'CaseModel'),
    ]);
  }();

  @override
  SchemaObject get objectSchema => RealmObjectBase.getSchema(this) ?? schema;
}
