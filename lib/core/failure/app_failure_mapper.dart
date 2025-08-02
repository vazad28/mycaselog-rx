part of 'app_failure.dart';

// extension ExceptionFailure on Exception {
//   void showFailureSnackBar({StackTrace? stackTrace, String? message}) {
//     return toAppFailure(stackTrace).showFailureSnackBar(customMessage: message);
//   }

//   void log({StackTrace? stackTrace}) {
//     return toAppFailure(stackTrace).log();
//   }

//   void showFailureDialog({StackTrace? stackTrace}) {
//     return toAppFailure(stackTrace).showFailureDialog();
//   }

//   AppFailure toAppFailure({StackTrace?  stackTrace}) {
//     if (this is AppFailure) return this as AppFailure;

//     return switch (this) {
//       final AuthFailure authFailure => authFailure.toAppFailure(stackTrace),
//       final FirestoreFailure firestoreFailure =>
//         firestoreFailure.toAppFailure(stackTrace),
//       _ => AppFailure(
//           message: toString(),
//           stackTrace:
//               stackTrace ?? (this is Error ? (this as Error).stackTrace : null),
//         ),
//     };
//   }
// }

extension ExceptionFailure on Exception {
  AppFailure toAppFailure({StackTrace? stackTrace}) {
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
