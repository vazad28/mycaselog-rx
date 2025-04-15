part of './providers.dart';

/// Provides the AppInitializer for managing app startup and user changes.
@Riverpod(keepAlive: true) // AppInitializer likely needs to persist
class AppInitializer extends _$AppInitializer {
  @override
  Future<void> build() async {} // Required build method

  Future<void> initializeApp() async {
    final authUser = ref.read(authUserProvider);
    final appDir = ref.watch(appDirPathProvider);

    final dataConfig = DataConfig(authUser, appDir);
    final realmConfig = dataConfig.getRealmConfig();
    final realm = Realm(realmConfig);

    ref.read(realmNotifierProvider.notifier).updateRealm(realm);

    // if (dataConfig.isSyncAllowed) {
    //   unawaited(ref.read(syncServiceProvider).syncCases());
    // }
  }

  Future<void> onUserChange(AuthUser? newUser) async {
    final currentRealm = ref.read(realmNotifierProvider);

    if (!currentRealm.isClosed) {
      currentRealm.close();
    }
    final appDir = ref.watch(appDirPathProvider);
    final dataConfig = DataConfig(newUser, appDir);
    final realmConfig = dataConfig.getRealmConfig();

    final newRealm = Realm(realmConfig);
    ref.read(realmNotifierProvider.notifier).updateRealm(newRealm);

    // if (dataConfig.isSyncAllowed) {
    //   final syncService = ref.read(syncServiceProvider);

    //   unawaited(syncService.syncCases());
    // }
  }
}
