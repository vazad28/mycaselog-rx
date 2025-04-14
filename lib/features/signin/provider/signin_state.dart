/// ////////////////////////////////////////////////////////////////////
/// Signin State Sealed Class
/// ////////////////////////////////////////////////////////////////////
// sealed class SigninEvent {
//   const SigninEvent();
// }

// final class SigninGoogleSubmitted extends SigninEvent {
//   const SigninGoogleSubmitted();
// }

// final class SigninFacebookSubmitted extends SigninEvent {
//   const SigninFacebookSubmitted();
// }

// final class SigninTwitterSubmitted extends SigninEvent {
//   const SigninTwitterSubmitted();
// }

/// ////////////////////////////////////////////////////////////////////
/// SigninState Sealed Class
/// ////////////////////////////////////////////////////////////////////
sealed class SigninState {
  const SigninState();
}

final class SigninStateInitial extends SigninState {
  const SigninStateInitial();
}

final class SigninStateLoading extends SigninState {
  const SigninStateLoading();
}

final class SigninStateSuccess extends SigninState {
  const SigninStateSuccess();
}

final class SigninStateCancelled extends SigninState {
  const SigninStateCancelled();
}

final class SigninStateFailure extends SigninState {
  const SigninStateFailure(this.e);
  final Exception e;
}

extension SigninStateExtension on SigninState {
  bool get isInitial => this is SigninStateInitial;
  bool get isLoading => this is SigninStateLoading;
  bool get isSuccess => this is SigninStateSuccess;
  bool get isFailure => this is SigninStateFailure;
  bool get isCancelled => this is SigninStateCancelled;
}
