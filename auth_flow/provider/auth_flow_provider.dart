import 'package:auth_package/auth_package.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logger_client/logger_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/providers/providers.dart';

part '../../generated/auth_flow/provider/auth_flow_provider.g.dart';
part 'auth_flow_state.dart';
part 'auth_flow_mixin.dart';

/// ////////////////////////////////////////////////////////////////////
/// Main Provider
/// ////////////////////////////////////////////////////////////////////

@riverpod
class AuthFlow extends _$AuthFlow with LoggerMixin {
  @override
  AuthFlowState build() {
    return const AuthFlowStateInitial();
  }

  /// Map events to state
  Future<void> on(AuthFlowEvent event) {
    return switch (event) {
      AuthFlowAppleSubmitted() => _onAuthFlowAppleSubmitted(),
      AuthFlowGoogleSubmitted() => _onAuthFlowGoogleSubmitted(),
      AuthFlowFacebookSubmitted() => _onAuthFlowFacebookSubmitted(),
      AuthFlowWithEmailSubmitted() => _onAuthFlowWithEmailSubmitted(),
    };
  }

  Future<void> _onAuthFlowAppleSubmitted() async {
    state = const AuthFlowStateLoading();
    try {
      await ref.read(authServiceProvider).signInWithApple();
    } on SignInCancelled {
      state = const AuthFlowStateCancelled();
    } on SignInFailure catch (err) {
      state = AuthFlowStateFailure(err);
    } on Exception catch (e) {
      state = AuthFlowStateFailure(e);
      logger.severe(e.toString());
    }
  }

  Future<void> _onAuthFlowGoogleSubmitted() async {
    state = const AuthFlowStateLoading();
    try {
      await ref.watch(authServiceProvider).signInWithGoogle();
    } on SignInCancelled {
      state = const AuthFlowStateCancelled();
    } on SignInFailure catch (err) {
      state = AuthFlowStateFailure(err);
    } on Exception catch (e) {
      state = AuthFlowStateFailure(e);
      logger.severe(e.toString());
    }
  }

  Future<void> _onAuthFlowFacebookSubmitted() {
    throw UnimplementedError();
  }

  Future<void> _onAuthFlowWithEmailSubmitted() {
    throw UnimplementedError();
  }
}
