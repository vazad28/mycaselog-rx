part of 'providers.dart';

@riverpod
DataConfig dataConfig(Ref ref) {
  final authUser = ref.watch(authUserProvider);
  final appDir = ref.watch(appDirPathProvider);
  return DataConfig(authUser, appDir); // null if anonymous
}

/// Provides a Realm instance based on the current DataConfig and allows updating.
@riverpod
class RealmNotifier extends _$RealmNotifier {
  @override
  Realm build() {
    final dataConfigInstance = ref.watch(dataConfigProvider);
    final config = dataConfigInstance.getRealmConfig();
    final realmInstance = Realm(config);

    ref.onDispose(realmInstance.close);

    return realmInstance;
  }

  void updateRealm(Realm newRealm) => state = newRealm;
}

/// firestore instance provider
@riverpod
FirebaseFirestore firestore(Ref ref) {
  // Firestore instance for accessing the database
  return FirebaseFirestore.instance;
}
