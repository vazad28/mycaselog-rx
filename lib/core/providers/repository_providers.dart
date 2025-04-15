part of './providers.dart';

@riverpod
CasesRepository casesRepository(Ref ref) {
  final realm = ref.watch(realmNotifierProvider);
  final authUser = ref.watch(authUserProvider); // this gives AuthUser
  return CasesRepository(realm, authUser);
}
