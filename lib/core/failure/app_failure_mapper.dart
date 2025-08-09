part of './app_failures.dart';

extension ExceptionToFailureX on Exception {
  AppFailure toAppFailure({StackTrace? stackTrace, String? code}) {
    if (this is AppFailure) return this as AppFailure;
    return AppFailure(
      message: toString(),
      stackTrace:
          stackTrace ?? (this is Error ? (this as Error).stackTrace : null),
      code: code,
    );
  }
}

extension FirestoreFailureMapperX on FirestoreFailure {
  AppFailure toAppFailure({StackTrace? stackTrace, String? code}) {
    if (this is AppFailure) return this as AppFailure; // Don't wrap again
    return AppFailure(
      message: switch (this) {
        NetworkFailure() =>
          'You appear to be offline. Please check your internet'.hardcoded,
        PermissionDeniedFailure() =>
          'You do not have permission to do that'.hardcoded,
        UnauthenticatedFailure() =>
          'Your session expired. Please sign in again'.hardcoded,
        InvalidRequestFailure() => 'The data sent was invalid'.hardcoded,
        InvalidStateFailure() => 'App is in an unexpected state'.hardcoded,
        ConflictFailure() => 'Data conflict occurred. Please retry'.hardcoded,
        RateLimitFailure() => 'Too many requests. Please try later'.hardcoded,
        UnknownFirestoreFailure(:final message) => message,
      },
      stackTrace: stackTrace,
      code: code,
    );
  }
}

extension AuthFailureMapperX on AuthFailure {
  AppFailure toAppFailure({StackTrace? stackTrace, String? code}) {
    if (this is AppFailure) return this as AppFailure; // Don't wrap again

    return AppFailure(
      message: switch (this) {
        SignInCancelled() => message ?? 'Sign in was cancelled'.hardcoded,
        SignInFailure() => message ?? 'Sign in failed'.hardcoded,
        UnknwownSignInFailure() => message ?? 'Unknown sign in error'.hardcoded,
        MissingAuthTokenFailure() => message ?? 'Missing auth token'.hardcoded,
      },
      code: code,
      stackTrace: stackTrace,
    );
  }
}
