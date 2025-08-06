part of 'app_failure_extension.dart';

extension ExceptionFailure on Exception {
  AppFailure toAppFailure([StackTrace? stackTrace]) {
    if (this is AppFailure) return this as AppFailure; // Don't wrap again
    return AppFailure(
      message: toString(),
      stackTrace:
          stackTrace ?? (this is Error ? (this as Error).stackTrace : null),
    );
  }
}

extension FirestoreFailureMapper on FirestoreFailure {
  AppFailure toAppFailure({StackTrace? stackTrace}) {
    if (this is AppFailure) return this as AppFailure; // Don't wrap again
    return AppFailure(
      message: switch (this) {
        NetworkFailure() =>
          'You appear to be offline. Please check your internet.',
        PermissionDeniedFailure() => 'You don’t have permission to do that.',
        UnauthenticatedFailure() =>
          'Your session expired. Please sign in again.',
        InvalidRequestFailure() => 'The data sent was invalid.',
        InvalidStateFailure() => 'App is in an unexpected state.',
        ConflictFailure() => 'Data conflict occurred. Please retry.',
        RateLimitFailure() => 'Too many requests. Please try later.',
        UnknownFirestoreFailure(:final message) => message,
      },
      stackTrace: stackTrace,
    );
  }
}

extension AuthFailureMapper on AuthFailure {
  AppFailure toAppFailure({StackTrace? stackTrace}) {
    if (this is AppFailure) return this as AppFailure; // Don't wrap again

    return AppFailure(
      message: switch (this) {
        SignInCancelled() => message ?? 'Sign in was cancelled',
        SignInFailure() => message ?? 'Sign in failed',
      },
      stackTrace: stackTrace,
    );
  }
}
