// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_synonym.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
class SearchSynonym extends _SearchSynonym
    with RealmEntity, RealmObjectBase, RealmObject {
  SearchSynonym(
    String primaryTerm, {
    Iterable<String> synonymTerms = const [],
  }) {
    RealmObjectBase.set(this, 'primaryTerm', primaryTerm);
    RealmObjectBase.set<RealmList<String>>(
        this, 'synonymTerms', RealmList<String>(synonymTerms));
  }

  SearchSynonym._();

  @override
  String get primaryTerm =>
      RealmObjectBase.get<String>(this, 'primaryTerm') as String;
  @override
  set primaryTerm(String value) =>
      RealmObjectBase.set(this, 'primaryTerm', value);

  @override
  RealmList<String> get synonymTerms =>
      RealmObjectBase.get<String>(this, 'synonymTerms') as RealmList<String>;
  @override
  set synonymTerms(covariant RealmList<String> value) =>
      throw RealmUnsupportedSetError();

  @override
  Stream<RealmObjectChanges<SearchSynonym>> get changes =>
      RealmObjectBase.getChanges<SearchSynonym>(this);

  @override
  Stream<RealmObjectChanges<SearchSynonym>> changesFor(
          [List<String>? keyPaths]) =>
      RealmObjectBase.getChangesFor<SearchSynonym>(this, keyPaths);

  @override
  SearchSynonym freeze() => RealmObjectBase.freezeObject<SearchSynonym>(this);

  EJsonValue toEJson() {
    return <String, dynamic>{
      'primaryTerm': primaryTerm.toEJson(),
      'synonymTerms': synonymTerms.toEJson(),
    };
  }

  static EJsonValue _toEJson(SearchSynonym value) => value.toEJson();
  static SearchSynonym _fromEJson(EJsonValue ejson) {
    if (ejson is! Map<String, dynamic>) return raiseInvalidEJson(ejson);
    return switch (ejson) {
      {
        'primaryTerm': EJsonValue primaryTerm,
      } =>
        SearchSynonym(
          fromEJson(primaryTerm),
          synonymTerms: fromEJson(ejson['synonymTerms']),
        ),
      _ => raiseInvalidEJson(ejson),
    };
  }

  static final schema = () {
    RealmObjectBase.registerFactory(SearchSynonym._);
    register(_toEJson, _fromEJson);
    return const SchemaObject(
        ObjectType.realmObject, SearchSynonym, 'SearchSynonym', [
      SchemaProperty('primaryTerm', RealmPropertyType.string, primaryKey: true),
      SchemaProperty('synonymTerms', RealmPropertyType.string,
          collectionType: RealmCollectionType.list),
    ]);
  }();

  @override
  SchemaObject get objectSchema => RealmObjectBase.getSchema(this) ?? schema;
}
