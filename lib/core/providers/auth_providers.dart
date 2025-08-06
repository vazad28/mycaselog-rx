part of 'providers.dart';

/// Firebase Auth Instance for use all through the app
@Riverpod(keepAlive: true)
FirebaseAuth firebaseAuthInstance(Ref ref) {
  return throw UnimplementedError();
}

@riverpod
AuthService authService(Ref ref) => AuthService(
      firebaseAuth: ref.watch(firebaseAuthInstanceProvider),
    );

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

enum AuthStatus { authenticated, unverified, unauthenticated, unboarded }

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

    return _getAuthStatus(_authUser);
  }

  // Example: expose current user
  // bool get isUserOnBoarded =>
  //     ref.watch(sharedPrefsProvider).getBool(SharedPrefsKeys.hasOnboarded) ??
  //     false;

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

  void _userChanged(AuthUser user) {
    state = _getAuthStatus(user);
  }

  AuthStatus _getAuthStatus(AuthUser user) {
    final isUserOnBoarded =
        ref.watch(sharedPrefsProvider).getBool(SharedPrefsKeys.hasOnboarded) ??
            false;

    if (user.isAnonymous) {
      return isUserOnBoarded
          ? AuthStatus.unauthenticated
          : AuthStatus.unboarded;
    }

    if (!user.isEmailVerified) return AuthStatus.unverified;

    return AuthStatus.authenticated;
  }
}

// @Riverpod(keepAlive: true)
// class AuthStateListener extends _$AuthStateListener
//     with ChangeNotifier, LoggerMixin {
//   @override
//   void build() {
//     // Listen to authFlow and react when it changes
//     ref.listen<AuthStatus>(authStateProvider, (previous, next) {
//       // do something on change
//       logger.info('AuthStatus changed $next');
//       notifyListeners();
//     });
//   }
// }
