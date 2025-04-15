part of 'providers.dart';

/// Firebase Auth Instance for use all through the app
@Riverpod(keepAlive: true)
FirebaseAuth firebaseAuthInstance(Ref ref) {
  return throw UnimplementedError();
}

@riverpod
AuthService authService(Ref ref) => AuthService();

@riverpod
Stream<AuthUser> authState(Ref ref) {
  final authService = ref.watch(authServiceProvider);
  return authService.authStateChanges;
}

enum AuthFlowState { authenticated, unauthenticated, unboarded }

@Riverpod(keepAlive: true)
class AuthFlow extends _$AuthFlow with ExceptionHandlingMixin {
  late final AuthService _authService;
  late final AuthUser _authUser;
  late StreamSubscription<AuthUser> _userSubscription;

  @override
  AuthFlowState build() {
    _authService = ref.read(authServiceProvider);
    _authUser = AuthUser.anonymous;
    _userSubscription = _authService.authStateChanges.listen(_userChanged);

    ref.onDispose(() {
      _userSubscription.cancel();
    });

    return _getAuthState(_authUser);
  }

  void _userChanged(AuthUser user) {
    state = _getAuthState(user);
  }

  AuthFlowState _getAuthState(AuthUser user) {
    return user.isAnonymous && !isUserOnBoarded
        ? AuthFlowState.unboarded
        : user.isAnonymous || !user.isEmailVerified
        ? AuthFlowState.unauthenticated
        : AuthFlowState.authenticated;
  }

  // Example: expose current user
  AuthUser? get user => ref.watch(authStateProvider).value;

  // Example: expose current user
  bool get isUserOnBoarded =>
      ref.watch(sharedPrefsProvider).getBool(SharedPrefsKeys.hasOnboarded) ??
      false;

  void onOnboardingCompleted() {
    if (state == AuthFlowState.unboarded) {
      ref
          .watch(sharedPrefsProvider)
          .setBool(SharedPrefsKeys.hasOnboarded, true);

      _authUser == AuthUser.anonymous
          ? state = AuthFlowState.unauthenticated
          : state = AuthFlowState.authenticated;
    }
  }

  Future<void> onLogoutRequested() async {
    // We are disabling notifications when a user logs out because
    // the user should not receive any notifications when logged out.
    // unawaited(_notificationsRepository.toggleNotifications(enable: false));
    //unawaited(_authService.signOut());
    //final router = ref.read(mycaselogRouterProvider);
    try {
      await _authService.signOut();

      // only navigate after logout succeeded
      //await router.replace(const SigninRoute());
    } on Exception catch (e, st) {
      e.logException(st);
    }

    //ref.invalidate(mycaselogRouterProvider);
  }
}

@Riverpod(keepAlive: true)
class AuthStateListener extends _$AuthStateListener with ChangeNotifier {
  @override
  void build() {
    // Listen to authState and react when it changes
    ref.listen<AuthFlowState>(authFlowProvider, (previous, next) {
      // do something on change
      logger.i('AuthFlowState changed $next');
      notifyListeners();
    });
  }

  // Example: expose current user
  AuthUser? get user => ref.watch(authStateProvider).value;
}
