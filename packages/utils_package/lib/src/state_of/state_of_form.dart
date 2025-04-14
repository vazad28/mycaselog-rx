import 'package:freezed_annotation/freezed_annotation.dart';

part 'state_of_form.freezed.dart';

@freezed
sealed class StateOfForm<T> with _$StateOfForm<T> {
  const StateOfForm._();

  const factory StateOfForm.failure(Exception e) = _Failure<T>;
  const factory StateOfForm.init() = _Init<T>;
  const factory StateOfForm.initialized() = _Initialized<T>;
  const factory StateOfForm.validationError() = _ValidationError<T>;
  const factory StateOfForm.submitting([String? message]) = _Submitting<T>;
  const factory StateOfForm.success(T data) = _Success<T>;

  bool get isFailure => this is _Failure<T>;
  bool get isInit => this is _Init<T>;
  bool get isInitialized => this is _Initialized<T>;
  bool get isSubmitting => this is _Submitting<T>;
  bool get isSuccess => this is _Success<T>;
  bool get isValidationError => this is _ValidationError<T>;

  Exception get failure => switch (this) {
        _Failure(e: final error) => error,
        _ => throw Exception('State is not a failure state.'),
      };

  T? get success => switch (this) {
        _Success(data: final data) => data,
        _ => throw Exception('State is not a success state.'),
      };
}
