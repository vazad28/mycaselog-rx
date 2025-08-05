import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/providers/providers.dart';

part '../../generated/auth_flow/provider/auth_flow_provider.g.dart';

/// ////////////////////////////////////////////////////////////////////
/// Sign in state  sealed class
/// ////////////////////////////////////////////////////////////////////
sealed class AuthFlowState {
  const AuthFlowState();
}

class AuthFlowStateInitial extends AuthFlowState {
  const AuthFlowStateInitial();
}

class AuthFlowStateOnboarding extends AuthFlowState {
  const AuthFlowStateOnboarding();
}

class AuthFlowStateEmailSignIn extends AuthFlowState {
  const AuthFlowStateEmailSignIn();
}

class AuthFlowStateSocialSignIn extends AuthFlowState {
  const AuthFlowStateSocialSignIn();
}

class AuthFlowStateVerifyEmail extends AuthFlowState {
  const AuthFlowStateVerifyEmail();
}

/// ////////////////////////////////////////////////////////////////////
/// Main Provider
/// ////////////////////////////////////////////////////////////////////
@riverpod
class AuthFlowNotifier extends _$AuthFlowNotifier {
  @override
  AuthFlowState build() {
    final authStatus = ref.watch(authStateProvider);

    if (authStatus == AuthStatus.unboarded) {
      return const AuthFlowStateOnboarding();
    } else if (authStatus == AuthStatus.unauthenticated) {
      return const AuthFlowStateSocialSignIn();
    } else {
      return const AuthFlowStateInitial();
    }
  }

  // Methods to update the state.
  void setInitial() {
    state = const AuthFlowStateInitial();
  }

  void setOnboarding() {
    state = const AuthFlowStateOnboarding();
  }

  void setEmailSignIn() {
    state = const AuthFlowStateEmailSignIn();
  }

  void setVerifyEmail() {
    state = const AuthFlowStateVerifyEmail();
  }

  void setSocialSignIn() {
    state = const AuthFlowStateSocialSignIn();
  }
}
