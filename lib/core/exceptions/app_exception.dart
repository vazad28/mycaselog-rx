// lib/core/exceptions/app_exceptions.dart

class AppException implements Exception {
  const AppException({
    required this.message,
    required this.code,
    this.stackTrace,
  });

  final String message;
  final String code; // Unique identifier for the error type
  final StackTrace? stackTrace;

  @override
  String toString() => "$runtimeType [$code]: $message";
}

class NetworkException extends AppException {
  const NetworkException(
    String message, {
    super.code = 'network_error',
    super.stackTrace,
  }) : super(message: message);
}

class AuthException extends AppException {
  const AuthException(
    String message, {
    super.code = 'auth_error',
    super.stackTrace,
  }) : super(message: message);
}

class StorageException extends AppException {
  const StorageException(
    String message, {
    super.code = 'storage_error',
    super.stackTrace,
  }) : super(message: message);
}

class UnknownException extends AppException {
  final Object original;

  UnknownException(
    this.original, {
    super.code = 'unknown_error',
    super.stackTrace,
  }) : super(message: original.toString());
}
