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
