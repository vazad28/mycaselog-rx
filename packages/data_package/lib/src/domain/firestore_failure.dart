import 'package:cloud_firestore/cloud_firestore.dart';

sealed class FirestoreFailure implements Exception {
  const FirestoreFailure();
}

class NetworkFailure extends FirestoreFailure {
  const NetworkFailure();
}

class PermissionDeniedFailure extends FirestoreFailure {
  const PermissionDeniedFailure();
}

class UnauthenticatedFailure extends FirestoreFailure {
  const UnauthenticatedFailure();
}

class InvalidRequestFailure extends FirestoreFailure {
  const InvalidRequestFailure();
}

class InvalidStateFailure extends FirestoreFailure {
  const InvalidStateFailure();
}

class ConflictFailure extends FirestoreFailure {
  const ConflictFailure();
}

class RateLimitFailure extends FirestoreFailure {
  const RateLimitFailure();
}

class UnknownFirestoreFailure extends FirestoreFailure {
  const UnknownFirestoreFailure(this.message);
  final String message;
}

/// Helper function to throw the correct failure
Never throwMappedFirestoreFailure(FirebaseException e) {
  switch (e.code) {
    case 'unavailable':
    case 'deadline-exceeded':
      throw const NetworkFailure();
    case 'permission-denied':
      throw const PermissionDeniedFailure();
    case 'unauthenticated':
      throw const UnauthenticatedFailure();
    case 'invalid-argument':
      throw const InvalidRequestFailure();
    case 'failed-precondition':
      throw const InvalidStateFailure();
    case 'already-exists':
      throw const ConflictFailure();
    case 'aborted':
      throw const ConflictFailure();
    case 'resource-exhausted':
      throw const RateLimitFailure();
    default:
      throw UnknownFirestoreFailure(e.message ?? 'Unknown Firestore error');
  }
}
