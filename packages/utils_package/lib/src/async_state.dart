sealed class AsyncState<T> {
  const AsyncState();

  bool get isInit => this is AsyncStateInit<T>;
  bool get isLoading => this is AsyncStateLoading<T>;
  bool get isSuccess => this is AsyncStateSuccess<T>;
  bool get isFailure => this is AsyncStateFailure<T>;
  bool get isCancelled => this is AsyncStateCancelled<T>;

  T? get data => switch (this) {
        AsyncStateSuccess(data: final d) => d,
        AsyncStateInitialized(data: final d) => d,
        _ => null,
      };

  Exception get failure => switch (this) {
        AsyncStateFailure(error: final e) => e,
        _ => throw Exception('Not a failure'),
      };
}

class AsyncStateInit<T> extends AsyncState<T> {
  const AsyncStateInit();
}

class AsyncStateInitialized<T> extends AsyncState<T> {
  const AsyncStateInitialized([this.data]);
  final T? data;
}

class AsyncStateLoading<T> extends AsyncState<T> {
  const AsyncStateLoading([this.message]);
  final String? message;
}

class AsyncStateSuccess<T> extends AsyncState<T> {
  const AsyncStateSuccess(this.data);
  @override
  final T data;
}

class AsyncStateFailure<T> extends AsyncState<T> {
  const AsyncStateFailure(this.error);
  final Exception error;
}

class AsyncStateCancelled<T> extends AsyncState<T> {
  const AsyncStateCancelled();
}
