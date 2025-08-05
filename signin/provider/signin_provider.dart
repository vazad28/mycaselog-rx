import 'package:auth_package/auth_package.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logger_client/logger_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/providers/providers.dart';

part '../../generated/signin/provider/signin_provider.g.dart';
part 'signin_state.dart';
part 'signin_mixin.dart';

/// ////////////////////////////////////////////////////////////////////
/// Main Provider
/// ////////////////////////////////////////////////////////////////////

@riverpod
class SignInNotifier extends _$SignInNotifier with LoggerMixin {
  @override
  SignInState build() {
    return const SignInStateInitial();
  }

  /// Map events to state
  Future<void> on(SignInEvent event) {
    return switch (event) {
      SignInAppleSubmitted() => _onSignInAppleSubmitted(),
      SignInGoogleSubmitted() => _onSignInGoogleSubmitted(),
      SignInFacebookSubmitted() => _onSignInFacebookSubmitted(),
      SignInWithEmailSubmitted() => _onSignInWithEmailSubmitted(),
    };
  }

  Future<void> _onSignInAppleSubmitted() async {
    state = const SignInStateLoading();
    try {
      await ref.read(authServiceProvider).signInWithApple();
    } on SignInCancelled {
      state = const SignInStateCancelled();
    } on SignInFailure catch (err) {
      state = SignInStateFailure(err);
    } on Exception catch (e) {
      state = SignInStateFailure(e);
      logger.severe(e.toString());
    }
  }

  Future<void> _onSignInGoogleSubmitted() async {
    state = const SignInStateLoading();
    try {
      await ref.watch(authServiceProvider).signInWithGoogle();
    } on SignInCancelled {
      state = const SignInStateCancelled();
    } on SignInFailure catch (err) {
      state = SignInStateFailure(err);
    } on Exception catch (e) {
      state = SignInStateFailure(e);
      logger.severe(e.toString());
    }
  }

  Future<void> _onSignInFacebookSubmitted() {
    throw UnimplementedError();
  }

  Future<void> _onSignInWithEmailSubmitted() {
    throw UnimplementedError();
  }
}
