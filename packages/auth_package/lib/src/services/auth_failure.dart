part of 'auth_service.dart';

sealed class AuthFailure implements Exception {
  const AuthFailure({
    this.message,
    this.code,
    this.stackTrace,
  });

  final String? message;
  final String? code;
  final StackTrace? stackTrace;

  @override
  String toString() => '[${code ?? 'code'}]: ${message ?? 'no message'}';
}

class SignInCancelled extends AuthFailure {
  const SignInCancelled({super.message, super.code, super.stackTrace});
}

class SignInFailure extends AuthFailure {
  const SignInFailure({super.message, super.code, super.stackTrace});
}

class UnknwownSignInFailure extends AuthFailure {
  const UnknwownSignInFailure({super.message, super.code, super.stackTrace});
}

class MissingAuthTokenFailure extends AuthFailure {
  const MissingAuthTokenFailure({super.message, super.code, super.stackTrace});
}
