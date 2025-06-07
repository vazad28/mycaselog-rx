import 'package:freezed_annotation/freezed_annotation.dart';

part 'state_of.freezed.dart';

@freezed
sealed class StateOf<T> with _$StateOf<T> {
  const StateOf._();

  const factory StateOf.init() = _Init<T>;

  const factory StateOf.initialized([T? data]) = _Initialized<T>;

  const factory StateOf.loading([String? message]) = _Loading<T>;

  const factory StateOf.success(T data) = _Success<T>;

  const factory StateOf.failure(Exception e) = _Failure<T>;

  const factory StateOf.cancelled() = _Cancelled<T>;

  /// Get type of state
  bool get isInit => this is _Init<T>;

  bool get isLoading => this is _Loading<T>;

  bool get isSuccess => this is _Success<T>;

  bool get isFailure => this is _Failure<T>;

  bool get isInitialized => this is _Initialized<T>;

  bool get isCancelled => this is _Cancelled<T>;

  /// get state data
  Exception get failure => switch (this) {
        _Failure(e: final error) => error,
        _ => throw Exception('State is not a failure state.'),
      };

  T? get data => switch (this) {
        _Success(data: final value) => value,
        _Initialized(data: final value) => value,
        _ => null,
      };
}

// THE EXTENSION YOU ASKED FOR!
extension StateOfX<T> on StateOf<T> {
  /// Provides a convenient way to handle all possible states with callbacks.
  /// This is essentially a more functional way to express a switch.
  R map<R>({
    required R Function() init,
    required R Function(T? data) initialized,
    required R Function(String? message) loading,
    required R Function(T data) success,
    required R Function(Exception e) failure,
    required R Function() cancelled,
  }) {
    return switch (this) {
      _Init() => init(),
      _Initialized(data: final data) => initialized(data),
      _Loading(message: final message) => loading(message),
      _Success(data: final data) => success(data),
      _Failure(e: final error) => failure(error),
      _Cancelled() => cancelled(),
    };
  }

  /// A simplified mapping for when you only care about specific states
  /// and want to provide default handling for the rest.
  R maybeMap<R>({
    required R Function() orElse, // Mandatory for unhandled cases,
    R Function()? init,
    R Function(T? data)? initialized,
    R Function(String? message)? loading,
    R Function(T data)? success,
    R Function(Exception e)? failure,
    R Function()? cancelled,
  }) {
    return switch (this) {
      _Init() when init != null => init(),
      _Initialized(data: final data) when initialized != null =>
        initialized(data),
      _Loading(message: final message) when loading != null => loading(message),
      _Success(data: final data) when success != null => success(data),
      _Failure(e: final error) when failure != null => failure(error),
      _Cancelled() when cancelled != null => cancelled(),
      _ => orElse(),
    };
  }
}
