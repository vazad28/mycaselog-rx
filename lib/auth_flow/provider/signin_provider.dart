import 'dart:async';

import 'package:auth_package/auth_package.dart';
import 'package:logger_client/logger_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:utils_package/utils_package.dart';

import '../../core/failure/app_failures.dart';
import '../../core/providers/providers.dart';

part '../../generated/auth_flow/provider/signin_provider.g.dart';

/// For asyncState Type
class SignIn {}

@riverpod
class SignInNotifier extends _$SignInNotifier with LoggerMixin {
  @override
  AsyncState<SignIn> build() {
    return const AsyncStateInit<SignIn>();
  }

  // The new, reusable function that handles the auth flow.
  Future<void> _handleSignIn(Future<void> Function() authMethod) async {
    state = const AsyncStateLoading<SignIn>();
    try {
      await authMethod();
    } on SignInCancelled {
      state = const AsyncStateCancelled<SignIn>();
    } on SignInFailure catch (err) {
      state = AsyncStateFailure<SignIn>(err.toAppFailure());
    } on Exception catch (e) {
      state = AsyncStateFailure<SignIn>(e.toAppFailure());
      logger.severe(e.toString());
    }
  }

  // The refactored functions, now calling the new helper.
  Future<void> onSignInAppleSubmitted() async {
    await _handleSignIn(
      () => ref.read(authServiceProvider).signInWithApple(),
    );
  }

  Future<void> onSignInGoogleSubmitted() async {
    await _handleSignIn(
      () => ref.watch(authServiceProvider).signInWithGoogle(),
    );
  }

  Future<void> onSignInWithEmailSubmitted({
    required String email,
    required String password,
  }) async {
    await _handleSignIn(
      () => ref.watch(authServiceProvider).signInWithEmailPassword(
            email: email,
            password: password,
          ),
    );
  }

  Future<void> onSignUpWithEmailSubmitted({
    required String email,
    required String password,
  }) async {
    await _handleSignIn(
      () => ref.watch(authServiceProvider).signUpWithEmailPassword(
            email: email,
            password: password,
          ),
    );
  }

  Future<void> onForgotPasswordSubmitted(String email) async {
    await _handleSignIn(
      () => ref.watch(authServiceProvider).forgotPassword(
            email: email,
          ),
    );
  }

  Future<void> onVerifyEmailSubmitted() async {
    await _handleSignIn(
      () => ref.watch(authServiceProvider).verifyEmail(),
    );
  }

  Future<void> onSignInFacebookSubmitted() {
    throw UnimplementedError();
  }
}

enum EmailVerificationStatus {
  initial,
  sending,
  sent,
  error,
  verified,
}

@riverpod
class EmailVerificationController extends _$EmailVerificationController {
  Timer? _timer;

  @override
  EmailVerificationStatus build() {
    ref.onDispose(() {
      _timer?.cancel();
    });

    return EmailVerificationStatus.initial;
  }

  int _cooldownSeconds = 0;
  int get cooldown => _cooldownSeconds;

  void _startCooldown() {
    _cooldownSeconds = 60;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _cooldownSeconds--;
      if (_cooldownSeconds <= 0) {
        timer.cancel();
      }
      // trigger UI update
      // ignore: no_self_assignments
      state = state;
    });
  }

  Future<void> sendVerificationEmail() async {
    final user = ref.read(firebaseAuthInstanceProvider).currentUser;

    if (user != null && !user.emailVerified) {
      state = EmailVerificationStatus.sending;
      try {
        await ref
            .watch(signInNotifierProvider.notifier)
            .onVerifyEmailSubmitted();
        state = EmailVerificationStatus.sent;
        _startCooldown();
      } on Exception {
        state = EmailVerificationStatus.error;
      }
    }
  }

  Future<void> refreshVerificationStatus() async {
    final user = ref.read(firebaseAuthInstanceProvider).currentUser;

    await user?.reload();
    if (user != null && user.emailVerified) {
      state = EmailVerificationStatus.verified;
    }
  }
}
