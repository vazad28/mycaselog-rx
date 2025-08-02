sealed class Result<T> {
  const Result();
  bool get isSuccess => this is Success<T>;
  bool get isFailure => this is FailureResult<T>;

  R when<R>({
    required R Function(T value) success,
    required R Function(Exception e) failure,
  }) {
    return switch (this) {
      Success(:final value) => success(value),
      FailureResult(:final e) => failure(e),
    };
  }
}

class Success<T> extends Result<T> {
  const Success(this.value);
  final T value;
}

class FailureResult<T> extends Result<T> {
  const FailureResult(this.e);
  final Exception e;
}

// Future<Result<T>> tryResult<T>(
//   Future<T> Function() op, {
//   String? fallbackMessage,
// }) async {
//   try {
//     final result = await op();
//     return Success(result);
//   } catch (e, st) {
//     return FailureResult(e is Exception ? e : Exception(
//       'An error occurred: ${e.toString()}',
//       stackTrace: st,
//     ));
//   }
// }
