// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'state_of_form.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StateOfForm<T> {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is StateOfForm<T>);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'StateOfForm<$T>()';
  }
}

/// @nodoc
class $StateOfFormCopyWith<T, $Res> {
  $StateOfFormCopyWith(StateOfForm<T> _, $Res Function(StateOfForm<T>) __);
}

/// @nodoc

class _Failure<T> extends StateOfForm<T> {
  const _Failure(this.e) : super._();

  final Exception e;

  /// Create a copy of StateOfForm
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$FailureCopyWith<T, _Failure<T>> get copyWith =>
      __$FailureCopyWithImpl<T, _Failure<T>>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Failure<T> &&
            (identical(other.e, e) || other.e == e));
  }

  @override
  int get hashCode => Object.hash(runtimeType, e);

  @override
  String toString() {
    return 'StateOfForm<$T>.failure(e: $e)';
  }
}

/// @nodoc
abstract mixin class _$FailureCopyWith<T, $Res>
    implements $StateOfFormCopyWith<T, $Res> {
  factory _$FailureCopyWith(
          _Failure<T> value, $Res Function(_Failure<T>) _then) =
      __$FailureCopyWithImpl;
  @useResult
  $Res call({Exception e});
}

/// @nodoc
class __$FailureCopyWithImpl<T, $Res> implements _$FailureCopyWith<T, $Res> {
  __$FailureCopyWithImpl(this._self, this._then);

  final _Failure<T> _self;
  final $Res Function(_Failure<T>) _then;

  /// Create a copy of StateOfForm
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? e = null,
  }) {
    return _then(_Failure<T>(
      null == e
          ? _self.e
          : e // ignore: cast_nullable_to_non_nullable
              as Exception,
    ));
  }
}

/// @nodoc

class _Init<T> extends StateOfForm<T> {
  const _Init() : super._();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _Init<T>);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'StateOfForm<$T>.init()';
  }
}

/// @nodoc
class _$InitCopyWith<T, $Res> implements $StateOfFormCopyWith<T, $Res> {
  _$InitCopyWith(_Init<T> _, $Res Function(_Init<T>) __);
}

/// @nodoc
class __$InitCopyWithImpl<T, $Res> implements _$InitCopyWith<T, $Res> {
  __$InitCopyWithImpl(this._self, this._then);

  final _Init<T> _self;
  final $Res Function(_Init<T>) _then;
}

/// @nodoc

class _Initialized<T> extends StateOfForm<T> {
  const _Initialized() : super._();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _Initialized<T>);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'StateOfForm<$T>.initialized()';
  }
}

/// @nodoc
class _$InitializedCopyWith<T, $Res> implements $StateOfFormCopyWith<T, $Res> {
  _$InitializedCopyWith(_Initialized<T> _, $Res Function(_Initialized<T>) __);
}

/// @nodoc
class __$InitializedCopyWithImpl<T, $Res>
    implements _$InitializedCopyWith<T, $Res> {
  __$InitializedCopyWithImpl(this._self, this._then);

  final _Initialized<T> _self;
  final $Res Function(_Initialized<T>) _then;
}

/// @nodoc

class _ValidationError<T> extends StateOfForm<T> {
  const _ValidationError() : super._();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _ValidationError<T>);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'StateOfForm<$T>.validationError()';
  }
}

/// @nodoc
class _$ValidationErrorCopyWith<T, $Res>
    implements $StateOfFormCopyWith<T, $Res> {
  _$ValidationErrorCopyWith(
      _ValidationError<T> _, $Res Function(_ValidationError<T>) __);
}

/// @nodoc
class __$ValidationErrorCopyWithImpl<T, $Res>
    implements _$ValidationErrorCopyWith<T, $Res> {
  __$ValidationErrorCopyWithImpl(this._self, this._then);

  final _ValidationError<T> _self;
  final $Res Function(_ValidationError<T>) _then;
}

/// @nodoc

class _Submitting<T> extends StateOfForm<T> {
  const _Submitting([this.message]) : super._();

  final String? message;

  /// Create a copy of StateOfForm
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SubmittingCopyWith<T, _Submitting<T>> get copyWith =>
      __$SubmittingCopyWithImpl<T, _Submitting<T>>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Submitting<T> &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'StateOfForm<$T>.submitting(message: $message)';
  }
}

/// @nodoc
abstract mixin class _$SubmittingCopyWith<T, $Res>
    implements $StateOfFormCopyWith<T, $Res> {
  factory _$SubmittingCopyWith(
          _Submitting<T> value, $Res Function(_Submitting<T>) _then) =
      __$SubmittingCopyWithImpl;
  @useResult
  $Res call({String? message});
}

/// @nodoc
class __$SubmittingCopyWithImpl<T, $Res>
    implements _$SubmittingCopyWith<T, $Res> {
  __$SubmittingCopyWithImpl(this._self, this._then);

  final _Submitting<T> _self;
  final $Res Function(_Submitting<T>) _then;

  /// Create a copy of StateOfForm
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = freezed,
  }) {
    return _then(_Submitting<T>(
      freezed == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _Success<T> extends StateOfForm<T> {
  const _Success(this.data) : super._();

  final T data;

  /// Create a copy of StateOfForm
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SuccessCopyWith<T, _Success<T>> get copyWith =>
      __$SuccessCopyWithImpl<T, _Success<T>>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Success<T> &&
            const DeepCollectionEquality().equals(other.data, data));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(data));

  @override
  String toString() {
    return 'StateOfForm<$T>.success(data: $data)';
  }
}

/// @nodoc
abstract mixin class _$SuccessCopyWith<T, $Res>
    implements $StateOfFormCopyWith<T, $Res> {
  factory _$SuccessCopyWith(
          _Success<T> value, $Res Function(_Success<T>) _then) =
      __$SuccessCopyWithImpl;
  @useResult
  $Res call({T data});
}

/// @nodoc
class __$SuccessCopyWithImpl<T, $Res> implements _$SuccessCopyWith<T, $Res> {
  __$SuccessCopyWithImpl(this._self, this._then);

  final _Success<T> _self;
  final $Res Function(_Success<T>) _then;

  /// Create a copy of StateOfForm
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? data = freezed,
  }) {
    return _then(_Success<T>(
      freezed == data
          ? _self.data
          : data // ignore: cast_nullable_to_non_nullable
              as T,
    ));
  }
}

// dart format on
