// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'error_log.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
class ErrorLog extends _ErrorLog
    with RealmEntity, RealmObjectBase, RealmObject {
  static var _defaultsSet = false;

  ErrorLog(
    String id, {
    String? code,
    String? message,
    String? stackTrace,
    int? timestamp,
    bool synced = false,
  }) {
    if (!_defaultsSet) {
      _defaultsSet = RealmObjectBase.setDefaults<ErrorLog>({
        'synced': false,
      });
    }
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'code', code);
    RealmObjectBase.set(this, 'message', message);
    RealmObjectBase.set(this, 'stackTrace', stackTrace);
    RealmObjectBase.set(this, 'timestamp', timestamp);
    RealmObjectBase.set(this, 'synced', synced);
  }

  ErrorLog._();

  @override
  String get id => RealmObjectBase.get<String>(this, 'id') as String;
  @override
  set id(String value) => RealmObjectBase.set(this, 'id', value);

  @override
  String? get code => RealmObjectBase.get<String>(this, 'code') as String?;
  @override
  set code(String? value) => RealmObjectBase.set(this, 'code', value);

  @override
  String? get message =>
      RealmObjectBase.get<String>(this, 'message') as String?;
  @override
  set message(String? value) => RealmObjectBase.set(this, 'message', value);

  @override
  String? get stackTrace =>
      RealmObjectBase.get<String>(this, 'stackTrace') as String?;
  @override
  set stackTrace(String? value) =>
      RealmObjectBase.set(this, 'stackTrace', value);

  @override
  int? get timestamp => RealmObjectBase.get<int>(this, 'timestamp') as int?;
  @override
  set timestamp(int? value) => RealmObjectBase.set(this, 'timestamp', value);

  @override
  bool get synced => RealmObjectBase.get<bool>(this, 'synced') as bool;
  @override
  set synced(bool value) => RealmObjectBase.set(this, 'synced', value);

  @override
  Stream<RealmObjectChanges<ErrorLog>> get changes =>
      RealmObjectBase.getChanges<ErrorLog>(this);

  @override
  Stream<RealmObjectChanges<ErrorLog>> changesFor([List<String>? keyPaths]) =>
      RealmObjectBase.getChangesFor<ErrorLog>(this, keyPaths);

  @override
  ErrorLog freeze() => RealmObjectBase.freezeObject<ErrorLog>(this);

  EJsonValue toEJson() {
    return <String, dynamic>{
      'id': id.toEJson(),
      'code': code.toEJson(),
      'message': message.toEJson(),
      'stackTrace': stackTrace.toEJson(),
      'timestamp': timestamp.toEJson(),
      'synced': synced.toEJson(),
    };
  }

  static EJsonValue _toEJson(ErrorLog value) => value.toEJson();
  static ErrorLog _fromEJson(EJsonValue ejson) {
    if (ejson is! Map<String, dynamic>) return raiseInvalidEJson(ejson);
    return switch (ejson) {
      {
        'id': EJsonValue id,
      } =>
        ErrorLog(
          fromEJson(id),
          code: fromEJson(ejson['code']),
          message: fromEJson(ejson['message']),
          stackTrace: fromEJson(ejson['stackTrace']),
          timestamp: fromEJson(ejson['timestamp']),
          synced: fromEJson(ejson['synced'], defaultValue: false),
        ),
      _ => raiseInvalidEJson(ejson),
    };
  }

  static final schema = () {
    RealmObjectBase.registerFactory(ErrorLog._);
    register(_toEJson, _fromEJson);
    return const SchemaObject(ObjectType.realmObject, ErrorLog, 'ErrorLog', [
      SchemaProperty('id', RealmPropertyType.string, primaryKey: true),
      SchemaProperty('code', RealmPropertyType.string, optional: true),
      SchemaProperty('message', RealmPropertyType.string, optional: true),
      SchemaProperty('stackTrace', RealmPropertyType.string, optional: true),
      SchemaProperty('timestamp', RealmPropertyType.int, optional: true),
      SchemaProperty('synced', RealmPropertyType.bool),
    ]);
  }();

  @override
  SchemaObject get objectSchema => RealmObjectBase.getSchema(this) ?? schema;
}
