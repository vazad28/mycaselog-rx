part of './providers.dart';

/// ////////////////////////////////////////////////////////////////////
/// Data Sources
/// ////////////////////////////////////////////////////////////////////

@riverpod
RealmCollections realmCollections(Ref ref) {
  final authUser = ref.watch(authUserProvider);
  final realm = ref.watch(realmNotifierProvider);
  return RealmCollections(realm: realm, userID: authUser.id);
}

@riverpod
FirestoreCollections firestoreCollections(Ref ref) {
  final authUser = ref.watch(authUserProvider);
  final firestore = ref.watch(firestoreProvider);
  return FirestoreCollections(firestore: firestore, userID: authUser.id);
}

@riverpod
DataSource dataSource(Ref ref) {
  final authUser = ref.watch(authUserProvider);
  final realmCollections = ref.watch(realmCollectionsProvider);
  final firestoreCollections = ref.watch(firestoreCollectionsProvider);

  return DataSource(
    userID: authUser.id,
    firestoreCollections: firestoreCollections,
    realmCollections: realmCollections,
  );
}

/// ////////////////////////////////////////////////////////////////////
/// Registries and Repository
/// ////////////////////////////////////////////////////////////////////

class RepositoryRegistry {
  RepositoryRegistry(this.dataSource)
      : casesRepository = CasesRepository(dataSource: dataSource),
        mediaRepository = MediaRepository(dataSource: dataSource),
        templatesRepository = TemplatesRepository(dataSource: dataSource),
        notesRepository = NotesRepository(dataSource: dataSource),
        userRepository = UserRepository(dataSource: dataSource),
        settingsRepository = SettingsRepository(dataSource: dataSource);

  final DataSource dataSource;

  final CasesRepository casesRepository;
  final MediaRepository mediaRepository;
  final TemplatesRepository templatesRepository;
  final NotesRepository notesRepository;
  final UserRepository userRepository;
  final SettingsRepository settingsRepository;
}

@riverpod
RepositoryRegistry repository(Ref ref) {
  final dataSource = ref.watch(dataSourceProvider);
  return RepositoryRegistry(dataSource);
}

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
