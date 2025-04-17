part of 'auth_service.dart';

sealed class AuthFailure implements Exception {
  const AuthFailure(this.message);

  final String? message;
}

/// define Signin exceptions to catch in frontend UI
/// if user pressed cancel while signing in
class SignInCancelled extends AuthFailure {
  SignInCancelled([super.message]);
}

class SignInFailure extends AuthFailure {
  SignInFailure([super.message]);
}
