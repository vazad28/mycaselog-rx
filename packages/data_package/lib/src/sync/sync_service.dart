import 'dart:async'; // For StreamSubscription

import 'package:auth_package/auth_package.dart';
import 'package:realm/realm.dart';

class SyncService {
  final Realm realm;
  final Stream<AuthUser?> authStateStream;
  StreamSubscription<AuthUser?>? _authSubscription; // To manage the listener

  SyncService(this.realm, this.authStateStream) {
    _listenToAuthState();
  }

  void _listenToAuthState() {
    _authSubscription = authStateStream.listen((user) {
      if (user != null) {
        syncCases();
      }
    });
  }

  Future<void> syncCases() async {
    print('Syncing cases...');
    // Sync logic here
  }

  // Cleanup subscription when SyncService is disposed
  void dispose() {
    _authSubscription?.cancel();
  }
}
