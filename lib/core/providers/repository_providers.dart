part of './providers.dart';

/// ////////////////////////////////////////////////////////////////////
/// Registries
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

@riverpod
CasesRepository casesRepository(Ref ref) {
  final authUser = ref.watch(authUserProvider);
  final realmCollections = ref.watch(realmCollectionsProvider);
  final firestoreCollections = ref.watch(firestoreCollectionsProvider);

  return CasesRepository(
    authUser: authUser,
    realmCollections: realmCollections,
    firestoreCollections: firestoreCollections,
  );
}
