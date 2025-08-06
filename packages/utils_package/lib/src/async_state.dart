import 'app_failure.dart';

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
  @override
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

class AsyncStateCancelled<T> extends AsyncState<T> {
  const AsyncStateCancelled();
}

class AsyncStateFailure<T> extends AsyncState<T> {
  const AsyncStateFailure(this.error);
  final AppFailure error;
}

extension AsyncStateMaybeX<T> on AsyncState<T> {
  R maybeMap<R>({
    required R Function() orElse,
    R Function()? init,
    R Function(T? data)? initialized,
    R Function(String? message)? loading,
    R Function(T data)? success,
    R Function()? cancelled,
    R Function(Exception e)? failure,
  }) {
    return switch (this) {
      AsyncStateInit<T>() when init != null => init(),
      AsyncStateInitialized<T>(data: final d) when initialized != null =>
        initialized(d),
      AsyncStateLoading<T>(message: final m) when loading != null => loading(m),
      AsyncStateSuccess<T>(data: final d) when success != null => success(d),
      AsyncStateSuccess<T>() when cancelled != null => cancelled(),
      AsyncStateFailure<T>(error: final e) when failure != null => failure(e),
      _ => orElse(),
    };
  }
}
