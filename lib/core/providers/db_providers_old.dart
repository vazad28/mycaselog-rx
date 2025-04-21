// part of 'providers.dart';

// /// Configures data storage paths for Realm and Firestore based on user ID.
// /// Configures data storage paths for Realm and Firestore based on user ID.
// class DataConfig {
//   DataConfig(this.user, this.appDir);

//   final AuthUser? user;
//   final String? appDir;

//   void _migrationCallback(Migration migration, int oldSchemaVersion) {
//     // Check if the migration is needed
//     if (oldSchemaVersion < 2) {
//       // Add the new property
//       // migration.newRealm.(
//       //   NoteModel.className,
//       //   'noteText',
//       //   RealmPropertyType.string, // or RealmPropertyType.stringNullable
//       //   nullable: true, // to make it nullable
//       // );
//     }
//   }

//   /// Returns a Future&ltConfiguration&rt for the current user.
//   Configuration getRealmConfig() {
//     if (appDir == null) {
//       throw StateError('Application directory not initialized.');
//     }

//     final realmPath = '${appDir!}/realm_${user?.id ?? 'anonymous'}.realm';

//     if (user?.isAnonymous ?? true) {
//       return Configuration.local([], path: realmPath);
//     }

//     final schemas = <SchemaObject>[
//       AssistantModel.schema,
//       CaseModel.schema,
//       MediaModel.schema,
//       NoteModel.schema,
//       PatientModel.schema,
//       SettingsModel.schema,
//       //SharedTemplateModel.schema,
//       SupportDataModel.schema,
//       SurgeryLocationModel.schema,
//       TemplateFieldModel.schema,
//       TemplateModel.schema,
//       TimelineNoteModel.schema,
//       UserModel.schema,
//     ];

//     return Configuration.local(
//       schemas,
//       path: realmPath,
//       migrationCallback: _migrationCallback,
//       schemaVersion: 1,
//       shouldDeleteIfMigrationNeeded: true,
//     );
//   }

//   /// Checks if sync should be allowed.
//   bool get isSyncAllowed => !(user?.isAnonymous ?? true);
// }

// @riverpod
// DataConfig dataConfig(Ref ref) {
//   final authUser = ref.watch(authUserProvider);
//   final appDir = ref.watch(appDirPathProvider);
//   return DataConfig(authUser, appDir); // null if anonymous
// }

// /// Provides a Realm instance based on the current DataConfig and allows updating.
// @riverpod
// class RealmNotifier extends _$RealmNotifier {
//   @override
//   Realm build() {
//     final dataConfigInstance = ref.watch(dataConfigProvider);
//     final config = dataConfigInstance.getRealmConfig();
//     final realmInstance = Realm(config);

//     ref.onDispose(realmInstance.close);

//     return realmInstance;
//   }

//   void updateRealm(Realm newRealm) => state = newRealm;
// }

// /// firestore instance provider
// @riverpod
// FirebaseFirestore firestore(Ref ref) {
//   return FirebaseFirestore.instance;
// }

// /// Provides the AppInitializer for managing app startup and user changes.
// @Riverpod(keepAlive: true) // AppInitializer likely needs to persist
// class AppInitializer extends _$AppInitializer {
//   @override
//   Future<void> build() async {} // Required build method

//   Future<void> initializeApp() async {
//     final authUser = ref.read(authUserProvider);
//     final appDir = ref.watch(appDirPathProvider);

//     final dataConfig = DataConfig(authUser, appDir);
//     final realmConfig = dataConfig.getRealmConfig();
//     final realm = Realm(realmConfig);

//     ref.read(realmNotifierProvider.notifier).updateRealm(realm);
//   }

//   Future<void> onUserChange(AuthUser? newUser) async {
//     final currentRealm = ref.read(realmNotifierProvider);

//     if (!currentRealm.isClosed) {
//       currentRealm.close();
//     }
//     final appDir = ref.watch(appDirPathProvider);
//     final dataConfig = DataConfig(newUser, appDir);
//     final realmConfig = dataConfig.getRealmConfig();

//     final newRealm = Realm(realmConfig);
//     ref.read(realmNotifierProvider.notifier).updateRealm(newRealm);
//   }
// }
