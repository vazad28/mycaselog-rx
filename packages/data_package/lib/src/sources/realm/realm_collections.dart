import 'package:realm/realm.dart';

import '../sources.dart';

class RealmCollections {
  RealmCollections({
    required this.realm,
    required this.userID,
  });

  final Realm realm;
  final String userID;

  /// a getter of realm instance if needed
  Realm get realmInstance => realm;

  RealmSyncMetadata<T> createMetadata<T extends RealmObject>() {
    return RealmSyncMetadata<T>(realm: realm, userID: userID);
  }

  /// Cases Realm Collection
  CasesRealmCollection? _cases;
  CasesRealmCollection get cases =>
      _cases ??= CasesRealmCollection(realm, userID);

  /// Templates Realm Collection
  TemplatesRealmCollection? _templates;
  TemplatesRealmCollection get templates =>
      _templates ??= TemplatesRealmCollection(realm, userID);

  /// Media Realm Collection
  MediaRealmCollection? _media;
  MediaRealmCollection get media =>
      _media ??= MediaRealmCollection(realm, userID);

  /// Notes Realm Collection
  NotesRealmCollection? _notes;
  NotesRealmCollection get notes =>
      _notes ??= NotesRealmCollection(realm, userID);

  /// Settings Realm Collection
  SettingsRealmCollection? _settings;
  SettingsRealmCollection get settings =>
      _settings ??= SettingsRealmCollection(realm, userID);

  /// Users Realm Collection
  UsersRealmCollection? _users;
  UsersRealmCollection get users =>
      _users ??= UsersRealmCollection(realm, userID);
}
