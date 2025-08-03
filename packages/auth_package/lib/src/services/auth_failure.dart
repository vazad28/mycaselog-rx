part of 'auth_service.dart';

sealed class AuthFailure implements Exception {
  const AuthFailure(this.message, [this.stackTrace]);

  final String? message;
  final StackTrace? stackTrace;
}

/// define Signin exceptions to catch in frontend UI
/// if user pressed cancel while signing in
class SignInCancelled extends AuthFailure {
  SignInCancelled([super.message, super.stackTrace]);
}

class SignInFailure extends AuthFailure {
  SignInFailure([super.message, super.stackTrace]);
}
