import 'package:auth_package/auth_package.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logger_client/logger_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:utils_package/utils_package.dart';

import '../../core/providers/providers.dart';
import 'auth_form_group_provider.dart';

part '../../generated/auth_flow/provider/signin_provider.g.dart';

class SignIn {}

/// ////////////////////////////////////////////////////////////////////
/// Event and Mixins
/// ////////////////////////////////////////////////////////////////////
sealed class SignInEvent {
  const SignInEvent();
}

class SignInAppleSubmitted extends SignInEvent {
  const SignInAppleSubmitted();
}

class SignInGoogleSubmitted extends SignInEvent {
  const SignInGoogleSubmitted();
}

class SignInFacebookSubmitted extends SignInEvent {
  const SignInFacebookSubmitted();
}

class SignInWithEmailSubmitted extends SignInEvent {
  const SignInWithEmailSubmitted();
}

class ForgotPasswordSubmitted extends SignInEvent {
  const ForgotPasswordSubmitted();
}

class VerifyEmailSubmitted extends SignInEvent {
  const VerifyEmailSubmitted();
}

/// Mixin
mixin SignInMixin {
  AsyncState<SignIn> signInState(WidgetRef ref) =>
      ref.watch(signInNotifierProvider);

  void signInWithApple(WidgetRef ref) => ref
      .watch(signInNotifierProvider.notifier)
      .on(const SignInAppleSubmitted());

  void signInWithGoogle(WidgetRef ref) => ref
      .watch(signInNotifierProvider.notifier)
      .on(const SignInGoogleSubmitted());

  void signInWithFacebook(WidgetRef ref) => ref
      .watch(signInNotifierProvider.notifier)
      .on(const SignInFacebookSubmitted());

  void signInWithEmailPassword(WidgetRef ref) => ref
      .watch(signInNotifierProvider.notifier)
      .on(const SignInWithEmailSubmitted());

  void forgotPassword(WidgetRef ref) => ref
      .watch(signInNotifierProvider.notifier)
      .on(const ForgotPasswordSubmitted());

  void verifyEmail(WidgetRef ref) => ref
      .watch(signInNotifierProvider.notifier)
      .on(const VerifyEmailSubmitted());
}

@riverpod
class SignInNotifier extends _$SignInNotifier with LoggerMixin {
  @override
  AsyncState<SignIn> build() {
    return const AsyncStateInit<SignIn>();
  }

  /// Map events to state
  Future<void> on(SignInEvent event) {
    return switch (event) {
      SignInAppleSubmitted() => _onSignInAppleSubmitted(),
      SignInGoogleSubmitted() => _onSignInGoogleSubmitted(),
      SignInFacebookSubmitted() => _onSignInFacebookSubmitted(),
      SignInWithEmailSubmitted() => _onSignInWithEmailSubmitted(),
      ForgotPasswordSubmitted() => _onForgotPasswordSubmitted(),
      VerifyEmailSubmitted() => _onVerifyEmailSubmitted(),
    };
  }

  // The new, reusable function that handles the auth flow.
  Future<void> _handleSignIn(Future<void> Function() authMethod) async {
    state = const AsyncStateLoading<SignIn>();
    try {
      await authMethod();
    } on SignInCancelled {
      state = const AsyncStateCancelled<SignIn>();
    } on SignInFailure catch (err) {
      state = AsyncStateFailure<SignIn>(err);
    } on Exception catch (e) {
      state = AsyncStateFailure<SignIn>(e);
      logger.severe(e.toString());
    }
  }

// The refactored functions, now calling the new helper.
  Future<void> _onSignInAppleSubmitted() async {
    await _handleSignIn(
      () => ref.read(authServiceProvider).signInWithApple(),
    );
  }

  Future<void> _onSignInGoogleSubmitted() async {
    await _handleSignIn(
      () => ref.watch(authServiceProvider).signInWithGoogle(),
    );
  }

  Future<void> _onSignInWithEmailSubmitted() async {
    final formValues = ref.read(authFormGroupProvider).value;
    await _handleSignIn(
      () => ref.watch(authServiceProvider).signInWithEmailPassword(
            email: formValues[AuthFormProps.email.name].toString(),
            password: formValues[AuthFormProps.password.name].toString(),
          ),
    );
  }

  Future<void> _onForgotPasswordSubmitted() async {
    final formValues = ref.read(authFormGroupProvider).value;
    await _handleSignIn(
      () => ref.watch(authServiceProvider).forgotPassword(
            email: formValues[AuthFormProps.email.name].toString(),
          ),
    );
  }

  Future<void> _onVerifyEmailSubmitted() async {
    await _handleSignIn(
      () => ref.watch(authServiceProvider).verifyEmail(),
    );
  }

  Future<void> _onSignInFacebookSubmitted() {
    throw UnimplementedError();
  }
}
