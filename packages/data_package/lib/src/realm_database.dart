import 'dart:async';

import 'package:auth_package/auth_package.dart';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:realm/realm.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'domain/disposable.dart';
import 'models/models.dart';

class RealmDatabase extends Disposable {
  final Realm realm;
  final AuthUser user;
  final SharedPreferences sharedPrefs;

  // Define the initial schema version
  static const initialSchemaVersion = 1;

  // ignore: sort_constructors_first
  RealmDatabase._(this.realm, this.user, this.sharedPrefs);

  static Future<RealmDatabase> init(AuthUser user) async {
    final appDirPath = (await getApplicationDocumentsDirectory()).path;
    final realmPath = '$appDirPath/realm_${user.id}.realm';

    final sharedPrefs = await SharedPreferences.getInstance();
    final realm = await _createRealm(user, realmPath);
    return RealmDatabase._(realm, user, sharedPrefs);
  }

  // ignore: unused_element
  static void _migrationCallback(Migration migration, int oldSchemaVersion) {
    // Check if the migration is needed
    if (oldSchemaVersion < 2) {
      // Add the new property
      // migration.newRealm.(
      //   NoteModel.className,
      //   'noteText',
      //   RealmPropertyType.string, // or RealmPropertyType.stringNullable
      //   nullable: true, // to make it nullable
      // );
    }
  }

  static Future<Realm> _createRealm(AuthUser user, String realmPath) async {
    print(realmPath);
    Configuration.defaultRealmName = '${user.id}.realm';

    /// on sign out we want  to return empty realm
    /// to  prevent collections recreated and starting listeners
    if (user.isAnonymous) return Realm(Configuration.local([]));

    final config = Configuration.local(
      [
        AssistantModel.schema,
        CaseModel.schema,
        MediaModel.schema,
        NoteModel.schema,
        PatientModel.schema,
        SettingsModel.schema,
        //SharedTemplateModel.schema,
        SupportDataModel.schema,
        SurgeryLocationModel.schema,
        TemplateFieldModel.schema,
        TemplateModel.schema,
        TimelineNoteModel.schema,
        UserModel.schema,
      ],
      path: realmPath,
      shouldDeleteIfMigrationNeeded: false, //kDebugMode,
      schemaVersion: 2, // added NoteText property in version 2
      //migrationCallback: _migrationCallback,
    );

    return Realm(config);
  }

  @override
  Future<void> dispose() {
    return Future<void>.sync(realm.close);
  }
}
