// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_metadata_model.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
class SyncMetadataModel extends _SyncMetadataModel
    with RealmEntity, RealmObjectBase, RealmObject {
  SyncMetadataModel(
    String id,
    int lastSyncedTimestamp,
  ) {
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'lastSyncedTimestamp', lastSyncedTimestamp);
  }

  SyncMetadataModel._();

  @override
  String get id => RealmObjectBase.get<String>(this, 'id') as String;
  @override
  set id(String value) => RealmObjectBase.set(this, 'id', value);

  @override
  int get lastSyncedTimestamp =>
      RealmObjectBase.get<int>(this, 'lastSyncedTimestamp') as int;
  @override
  set lastSyncedTimestamp(int value) =>
      RealmObjectBase.set(this, 'lastSyncedTimestamp', value);

  @override
  Stream<RealmObjectChanges<SyncMetadataModel>> get changes =>
      RealmObjectBase.getChanges<SyncMetadataModel>(this);

  @override
  Stream<RealmObjectChanges<SyncMetadataModel>> changesFor(
          [List<String>? keyPaths]) =>
      RealmObjectBase.getChangesFor<SyncMetadataModel>(this, keyPaths);

  @override
  SyncMetadataModel freeze() =>
      RealmObjectBase.freezeObject<SyncMetadataModel>(this);

  EJsonValue toEJson() {
    return <String, dynamic>{
      'id': id.toEJson(),
      'lastSyncedTimestamp': lastSyncedTimestamp.toEJson(),
    };
  }

  static EJsonValue _toEJson(SyncMetadataModel value) => value.toEJson();
  static SyncMetadataModel _fromEJson(EJsonValue ejson) {
    if (ejson is! Map<String, dynamic>) return raiseInvalidEJson(ejson);
    return switch (ejson) {
      {
        'id': EJsonValue id,
        'lastSyncedTimestamp': EJsonValue lastSyncedTimestamp,
      } =>
        SyncMetadataModel(
          fromEJson(id),
          fromEJson(lastSyncedTimestamp),
        ),
      _ => raiseInvalidEJson(ejson),
    };
  }

  static final schema = () {
    RealmObjectBase.registerFactory(SyncMetadataModel._);
    register(_toEJson, _fromEJson);
    return const SchemaObject(
        ObjectType.realmObject, SyncMetadataModel, 'SyncMetadataModel', [
      SchemaProperty('id', RealmPropertyType.string, primaryKey: true),
      SchemaProperty('lastSyncedTimestamp', RealmPropertyType.int),
    ]);
  }();

  @override
  SchemaObject get objectSchema => RealmObjectBase.getSchema(this) ?? schema;
}
