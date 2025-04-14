part of 'providers.dart';

/// app dir path
@Riverpod(keepAlive: true)
String appDirPath(Ref ref) {
  throw UnimplementedError();
}

/// Provides the application's documents directory path.
@riverpod
Future<Directory> appDir(Ref ref) async {
  return getApplicationDocumentsDirectory();
}

@riverpod
SyncService syncService(Ref ref) {
  final realm = ref.watch(realmNotifierProvider);
  final authService = ref.watch(authServiceProvider);
  return SyncService(realm, authService.authStateChanges);
}
