part of './signin_provider.dart';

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

/// ////////////////////////////////////////////////////////////////////
/// Sign in state  sealed class
/// ////////////////////////////////////////////////////////////////////
sealed class SignInState {
  const SignInState();
}

class SignInStateInitial extends SignInState {
  const SignInStateInitial();
}

class SignInStateLoading extends SignInState {
  const SignInStateLoading();
}

class SignInStateSuccess extends SignInState {
  const SignInStateSuccess();
}

class SignInStateCancelled extends SignInState {
  const SignInStateCancelled();
}

class SignInStateFailure extends SignInState {
  const SignInStateFailure(this.error);
  final Exception error;
}

/// SignIn State extension
extension SignInStateExtension on SignInState {
  bool get isInitial => this is SignInStateInitial;
  bool get isLoading => this is SignInStateLoading;
  bool get isSuccess => this is SignInStateSuccess;
  bool get isFailure => this is SignInStateFailure;
  bool get isCancelled => this is SignInStateCancelled;

  Exception? get failure => switch (this) {
        SignInStateFailure(:final error) => error,
        _ => null,
      };
}

/// Mapper for signin state
extension SignInStateMaybeMap on SignInState {
  R maybeMap<R>({
    required R Function() orElse,
    R Function()? initial,
    R Function()? loading,
    R Function()? success,
    R Function()? cancelled,
    R Function(Exception error)? failure,
  }) {
    return switch (this) {
      SignInStateInitial() when initial != null => initial(),
      SignInStateLoading() when loading != null => loading(),
      SignInStateSuccess() when success != null => success(),
      SignInStateCancelled() when cancelled != null => cancelled(),
      SignInStateFailure(error: final e) when failure != null => failure(e),
      _ => orElse(),
    };
  }
}
