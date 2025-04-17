part of 'app_failure.dart';

extension ExceptionFailure on Exception {
  void showFailureSnackBar({BuildContext? context, StackTrace? stackTrace}) {
    return toAppFailure(stackTrace).showFailureSnackBar(context: context);
  }

  void log({StackTrace? stackTrace}) {
    return toAppFailure(stackTrace).log();
  }

  void showFailureDialog({BuildContext? context, StackTrace? stackTrace}) {
    return toAppFailure(stackTrace).showFailureDialog(context: context);
  }

  AppFailure toAppFailure([StackTrace? stackTrace]) {
    // ✅ Return as-is if already an AppFailure
    if (this is AppFailure) return this as AppFailure;

    return switch (this) {
      final AuthFailure authFailure => authFailure.toAppFailure(stackTrace),
      final FirestoreFailure firestoreFailure => firestoreFailure.toAppFailure(
        stackTrace,
      ),
      _ => AppFailure(
        message: toString(),
        code: runtimeType.toString(),
        stackTrace:
            stackTrace ?? (this is Error ? (this as Error).stackTrace : null),
      ),
    };
  }
}

extension FirestoreFailureMapper on FirestoreFailure {
  AppFailure toAppFailure([StackTrace? stackTrace]) {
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
      code: runtimeType.toString(),
      stackTrace: stackTrace,
    );
  }
}

extension AuthFailureMapper on AuthFailure {
  AppFailure toAppFailure([StackTrace? stackTrace]) {
    return AppFailure(
      message: switch (this) {
        SignInCancelled() => message ?? 'Sign in was cancelled',
        SignInFailure() => message ?? 'Sign in failed',
      },
      code: runtimeType.toString(),
      stackTrace: stackTrace,
    );
  }
}
