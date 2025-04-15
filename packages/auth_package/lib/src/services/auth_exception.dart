part of 'auth_service.dart';

abstract class AuthException implements Exception {
  const AuthException([this.message, this.error]);

  final Object? error;
  final String? message;

  @override
  String toString() {
    if (message != null && message!.isNotEmpty) {
      return '$runtimeType: $message${error != null ? ' (Error: $error)' : ''}';
    } else if (error != null) {
      return '$runtimeType (Error: $error)';
    } else {
      return '$runtimeType';
    }
  }
}

/// define Signin exceptions to catch in frontend UI
/// if user pressed cancel while signing in
class SignInCancelled extends AuthException {
  SignInCancelled([super.message, super.error]);
}

class SignInFailure extends AuthException {
  SignInFailure([super.message, super.error]);
}
