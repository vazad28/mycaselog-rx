part of 'providers.dart';

/// Firebase Auth Instance for use all through the app
@Riverpod(keepAlive: true)
FirebaseAuth firebaseAuthInstance(Ref ref) {
  return throw UnimplementedError();
}

@riverpod
AuthService authService(Ref ref) => AuthService();

@riverpod
Stream<AuthUser> authUserStream(Ref ref) {
  final authService = ref.watch(authServiceProvider);
  return authService.authStateChanges;
}

@riverpod
AuthUser authUser(Ref ref) {
  final asyncValue = ref.watch(authUserStreamProvider);

  return asyncValue.maybeWhen(
    data: (value) => value,
    orElse: () => AuthUser.anonymous,
  );
}

enum AuthStatus { authenticated, unauthenticated, unboarded }

@Riverpod(keepAlive: true)
class AuthState extends _$AuthState {
  late final AuthService _authService;
  late final AuthUser _authUser;
  late StreamSubscription<AuthUser> _userSubscription;

  @override
  AuthStatus build() {
    _authService = ref.read(authServiceProvider);
    _authUser = AuthUser.anonymous;
    _userSubscription = _authService.authStateChanges.listen(_userChanged);

    ref.onDispose(() {
      _userSubscription.cancel();
    });

    return _getAuthState(_authUser);
  }

  // Example: expose current user
  bool get isUserOnBoarded =>
      ref.watch(sharedPrefsProvider).getBool(SharedPrefsKeys.hasOnboarded) ??
      false;

  void onOnboardingCompleted() {
    if (state == AuthStatus.unboarded) {
      ref
          .watch(sharedPrefsProvider)
          .setBool(SharedPrefsKeys.hasOnboarded, true);

      _authUser == AuthUser.anonymous
          ? state = AuthStatus.unauthenticated
          : state = AuthStatus.authenticated;
    }
  }

  Future<void> onLogoutRequested() async {
    try {
      await _authService.signOut();
    } on AuthFailure catch (e, st) {
      e.toAppFailure(stackTrace: st).log();
    }
  }

  void _userChanged(AuthUser user) {
    state = _getAuthState(user);
  }

  AuthStatus _getAuthState(AuthUser user) {
    //print(user.id);
    return user.isAnonymous && !isUserOnBoarded
        ? AuthStatus.unboarded
        : user.isAnonymous || !user.isEmailVerified
            ? AuthStatus.unauthenticated
            : AuthStatus.authenticated;
  }
}

@Riverpod(keepAlive: true)
class AuthStateListener extends _$AuthStateListener with ChangeNotifier {
  @override
  void build() {
    // Listen to authFlow and react when it changes
    ref.listen<AuthStatus>(authStateProvider, (previous, next) {
      // do something on change
      logger.i('AuthStatus changed $next');
      notifyListeners();
    });
  }
}
