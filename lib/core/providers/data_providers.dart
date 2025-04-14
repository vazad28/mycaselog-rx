part of 'providers.dart';

@riverpod
DataConfig dataConfig(Ref ref) {
  final authState = ref.watch(authStateProvider);
  final appDir = ref.watch(appDirPathProvider);
  return DataConfig(authState.value, appDir); // null if anonymous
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

  void updateRealm(Realm newRealm) {
    state = newRealm;
  }
}
