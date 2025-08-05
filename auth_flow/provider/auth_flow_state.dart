part of 'auth_flow_provider.dart';

/// ////////////////////////////////////////////////////////////////////
/// Event and Mixins
/// ////////////////////////////////////////////////////////////////////
sealed class AuthFlowEvent {
  const AuthFlowEvent();
}

class AuthFlowAppleSubmitted extends AuthFlowEvent {
  const AuthFlowAppleSubmitted();
}

class AuthFlowGoogleSubmitted extends AuthFlowEvent {
  const AuthFlowGoogleSubmitted();
}

class AuthFlowFacebookSubmitted extends AuthFlowEvent {
  const AuthFlowFacebookSubmitted();
}

class AuthFlowWithEmailSubmitted extends AuthFlowEvent {
  const AuthFlowWithEmailSubmitted();
}

/// ////////////////////////////////////////////////////////////////////
/// Sign in state  sealed class
/// ////////////////////////////////////////////////////////////////////
sealed class AuthFlowState {
  const AuthFlowState();
}

class AuthFlowStateInitial extends AuthFlowState {
  const AuthFlowStateInitial();
}

class AuthFlowStateLoading extends AuthFlowState {
  const AuthFlowStateLoading();
}

class AuthFlowStateSuccess extends AuthFlowState {
  const AuthFlowStateSuccess();
}

class AuthFlowStateCancelled extends AuthFlowState {
  const AuthFlowStateCancelled();
}

class AuthFlowStateFailure extends AuthFlowState {
  const AuthFlowStateFailure(this.error);
  final Exception error;
}

/// AuthFlow State extension
extension AuthFlowStateExtension on AuthFlowState {
  bool get isInitial => this is AuthFlowStateInitial;
  bool get isLoading => this is AuthFlowStateLoading;
  bool get isSuccess => this is AuthFlowStateSuccess;
  bool get isFailure => this is AuthFlowStateFailure;
  bool get isCancelled => this is AuthFlowStateCancelled;

  Exception? get failure => switch (this) {
        AuthFlowStateFailure(:final error) => error,
        _ => null,
      };
}

/// Mapper for signin state
extension AuthFlowStateMaybeMap on AuthFlowState {
  R maybeMap<R>({
    required R Function() orElse,
    R Function()? initial,
    R Function()? loading,
    R Function()? success,
    R Function()? cancelled,
    R Function(Exception error)? failure,
  }) {
    return switch (this) {
      AuthFlowStateInitial() when initial != null => initial(),
      AuthFlowStateLoading() when loading != null => loading(),
      AuthFlowStateSuccess() when success != null => success(),
      AuthFlowStateCancelled() when cancelled != null => cancelled(),
      AuthFlowStateFailure(error: final e) when failure != null => failure(e),
      _ => orElse(),
    };
  }
}
