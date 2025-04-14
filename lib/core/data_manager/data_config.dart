import 'package:auth_package/auth_package.dart';
import 'package:data_package/data_package.dart';
import 'package:realm/realm.dart';

/// Configures data storage paths for Realm and Firestore based on user ID.
/// Configures data storage paths for Realm and Firestore based on user ID.
class DataConfig {
  DataConfig(this.user, this.appDir);

  final AuthUser? user;
  final String? appDir;

  /// Returns a Future&ltConfiguration&rt for the current user.
  Configuration getRealmConfig() {
    if (appDir == null) {
      throw StateError('Application directory not initialized.');
    }

    final realmPath = '${appDir!}/realm_${user?.id ?? 'anonymous'}.realm';

    if (user?.isAnonymous ?? true) {
      return Configuration.local([], path: realmPath);
    }

    final schemas = <SchemaObject>[
      AssistantModel.schema,
      CaseModel.schema,
      MediaModel.schema,
      NoteModel.schema,
      PatientModel.schema,
      SettingsModel.schema,
      SharedTemplateModel.schema,
      SupportDataModel.schema,
      SurgeryLocationModel.schema,
      TemplateFieldModel.schema,
      TemplateModel.schema,
      TimelineNoteModel.schema,
      UserModel.schema,
    ];

    return Configuration.local(schemas, path: realmPath);
  }

  /// Returns the Firestore base path for user data.
  String? getFirestoreDataPath() {
    if (user == null) return null; // No path for anonymous
    return '/data/${user!.id}';
  }

  /// Returns the Firestore path for user metadata.
  String? getFirestoreUserPath() {
    if (user == null) return null; // No path for anonymous
    return '/users/${user!.id}';
  }

  /// Checks if sync should be allowed.
  bool get isSyncAllowed => !(user?.isAnonymous ?? true);
}
