part of './providers.dart';

class DataSource {
  DataSource({
    required this.userID,
    required this.firestore,
    required this.realm,
  });

  String userID;
  Realm realm;
  FirebaseFirestore firestore;
}

@riverpod
DataSource dataSource(Ref ref) {
  final authUser = ref.watch(authUserProvider);
  final realm = ref.watch(realmNotifierProvider);
  final firestore = ref.watch(firestoreProvider);
  return DataSource(userID: authUser.id, firestore: firestore, realm: realm);
}

/// ////////////////////////////////////////////////////////////////////
/// Registries
/// ////////////////////////////////////////////////////////////////////

class RepositoryRegistry {
  RepositoryRegistry(this.dataSource)
      : casesRepository = CasesRepository(dataSource),
        mediaRepository = MediaRepository(dataSource); // example

  final DataSource dataSource;

  final CasesRepository casesRepository;
  final MediaRepository mediaRepository;
  // Add more repositories here
}

@riverpod
RepositoryRegistry repositoryProvider(RepositoryProviderRef ref) {
  final dataSource = ref.watch(dataSourceProvider);
  return RepositoryRegistry(dataSource);
}

// @riverpod
// RealmCollections realmCollections(Ref ref) {
//   final authUser = ref.watch(authUserProvider);
//   final realm = ref.watch(realmNotifierProvider);
//   return RealmCollections(realm: realm, userID: authUser.id);
// }

// @riverpod
// FirestoreCollections firestoreCollections(Ref ref) {
//   final authUser = ref.watch(authUserProvider);
//   final firestore = ref.watch(firestoreProvider);
//   return FirestoreCollections(firestore: firestore, userID: authUser.id);
// }

// @riverpod
// SyncService syncNotifier(Ref ref) {
//   return SyncService(
//     caseSyncManager: SyncManager<CaseModel>(),
//     noteSyncManager: SyncManager<NoteModel>(),
//   );
// }

/// ////////////////////////////////////////////////////////////////////
/// Repositories Providers
/// ////////////////////////////////////////////////////////////////////

// @riverpod
// CasesRepository casesRepository(Ref ref) {
//   final authUser = ref.watch(authUserProvider);
//   final realmCollections = ref.watch(realmCollectionsProvider);
//   final firestoreCollections = ref.watch(firestoreCollectionsProvider);

//   return CasesRepository(
//     authUser: authUser,
//     realmCollections: realmCollections,
//     firestoreCollections: firestoreCollections,
//   );
// }

// @riverpod
// TemplatesRepository templatesRepository(Ref ref) {
//   final authUser = ref.watch(authUserProvider);
//   final realmCollections = ref.watch(realmCollectionsProvider);
//   final firestoreCollections = ref.watch(firestoreCollectionsProvider);

//   return TemplatesRepository(
//     authUser: authUser,
//     realmCollections: realmCollections,
//     firestoreCollections: firestoreCollections,
//   );
// }

// @riverpod
// MediaRepository mediaRepository(Ref ref) {
//   final authUser = ref.watch(authUserProvider);
//   final realmCollections = ref.watch(realmCollectionsProvider);
//   final firestoreCollections = ref.watch(firestoreCollectionsProvider);

//   return MediaRepository(
//     authUser: authUser,
//     realmCollections: realmCollections,
//     firestoreCollections: firestoreCollections,
//   );
// }

// @riverpod
// NotesRepository notesRepository(Ref ref) {
//   final authUser = ref.watch(authUserProvider);
//   final realmCollections = ref.watch(realmCollectionsProvider);
//   final firestoreCollections = ref.watch(firestoreCollectionsProvider);

//   return NotesRepository(
//     authUser: authUser,
//     realmCollections: realmCollections,
//     firestoreCollections: firestoreCollections,
//   );
// }

// @riverpod
// SettingsRepository settingsRepository(Ref ref) {
//   final authUser = ref.watch(authUserProvider);
//   final realmCollections = ref.watch(realmCollectionsProvider);
//   final firestoreCollections = ref.watch(firestoreCollectionsProvider);

//   return SettingsRepository(
//     authUser: authUser,
//     realmCollections: realmCollections,
//     firestoreCollections: firestoreCollections,
//   );
// }

// @riverpod
// UserRepository userRepository(Ref ref) {
//   final authUser = ref.watch(authUserProvider);
//   final realmCollections = ref.watch(realmCollectionsProvider);
//   final firestoreCollections = ref.watch(firestoreCollectionsProvider);

//   return UserRepository(
//     authUser: authUser,
//     realmCollections: realmCollections,
//     firestoreCollections: firestoreCollections,
//   );
// }
