part of 'providers.dart';

@Riverpod(keepAlive: true)
Future<RealmDatabase> realmDatabase(Ref ref) async {
  final userFuture = ref.watch(authUserStreamProvider.future);

  final user = await userFuture;

  if (user.isAnonymous) ref.invalidateSelf();

  final realmDb = await RealmDatabase.init(user);

  ref.onDispose(realmDb.dispose);

  return realmDb;
}

@Riverpod(keepAlive: true)
Collections db(Ref ref) {
  final realmDatabase = ref.watch(realmDatabaseProvider).requireValue;
  logger.i('creating collections provider');
  return Collections(realmDatabase: realmDatabase);
}

@riverpod
Future<void> appStartUp(Ref ref) async {
  /// Load realm database
  await ref.watch(realmDatabaseProvider.future);

  /// load setting provider
  //await ref.watch(settingsNotifierProvider.notifier).init();
}
