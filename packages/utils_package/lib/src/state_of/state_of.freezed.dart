// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'state_of.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StateOf<T> {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is StateOf<T>);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'StateOf<$T>()';
  }
}

/// @nodoc
class $StateOfCopyWith<T, $Res> {
  $StateOfCopyWith(StateOf<T> _, $Res Function(StateOf<T>) __);
}

/// @nodoc

class _Init<T> extends StateOf<T> {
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
    return 'StateOf<$T>.init()';
  }
}

/// @nodoc
class _$InitCopyWith<T, $Res> implements $StateOfCopyWith<T, $Res> {
  _$InitCopyWith(_Init<T> _, $Res Function(_Init<T>) __);
}

/// @nodoc
class __$InitCopyWithImpl<T, $Res> implements _$InitCopyWith<T, $Res> {
  __$InitCopyWithImpl(this._self, this._then);

  final _Init<T> _self;
  final $Res Function(_Init<T>) _then;
}

/// @nodoc

class _Initialized<T> extends StateOf<T> {
  const _Initialized([this.data]) : super._();

  final T? data;

  /// Create a copy of StateOf
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$InitializedCopyWith<T, _Initialized<T>> get copyWith =>
      __$InitializedCopyWithImpl<T, _Initialized<T>>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Initialized<T> &&
            const DeepCollectionEquality().equals(other.data, data));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(data));

  @override
  String toString() {
    return 'StateOf<$T>.initialized(data: $data)';
  }
}

/// @nodoc
abstract mixin class _$InitializedCopyWith<T, $Res>
    implements $StateOfCopyWith<T, $Res> {
  factory _$InitializedCopyWith(
          _Initialized<T> value, $Res Function(_Initialized<T>) _then) =
      __$InitializedCopyWithImpl;
  @useResult
  $Res call({T? data});
}

/// @nodoc
class __$InitializedCopyWithImpl<T, $Res>
    implements _$InitializedCopyWith<T, $Res> {
  __$InitializedCopyWithImpl(this._self, this._then);

  final _Initialized<T> _self;
  final $Res Function(_Initialized<T>) _then;

  /// Create a copy of StateOf
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? data = freezed,
  }) {
    return _then(_Initialized<T>(
      freezed == data
          ? _self.data
          : data // ignore: cast_nullable_to_non_nullable
              as T?,
    ));
  }
}

/// @nodoc

class _Loading<T> extends StateOf<T> {
  const _Loading([this.message]) : super._();

  final String? message;

  /// Create a copy of StateOf
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$LoadingCopyWith<T, _Loading<T>> get copyWith =>
      __$LoadingCopyWithImpl<T, _Loading<T>>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Loading<T> &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'StateOf<$T>.loading(message: $message)';
  }
}

/// @nodoc
abstract mixin class _$LoadingCopyWith<T, $Res>
    implements $StateOfCopyWith<T, $Res> {
  factory _$LoadingCopyWith(
          _Loading<T> value, $Res Function(_Loading<T>) _then) =
      __$LoadingCopyWithImpl;
  @useResult
  $Res call({String? message});
}

/// @nodoc
class __$LoadingCopyWithImpl<T, $Res> implements _$LoadingCopyWith<T, $Res> {
  __$LoadingCopyWithImpl(this._self, this._then);

  final _Loading<T> _self;
  final $Res Function(_Loading<T>) _then;

  /// Create a copy of StateOf
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = freezed,
  }) {
    return _then(_Loading<T>(
      freezed == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _Success<T> extends StateOf<T> {
  const _Success(this.data) : super._();

  final T data;

  /// Create a copy of StateOf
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
    return 'StateOf<$T>.success(data: $data)';
  }
}

/// @nodoc
abstract mixin class _$SuccessCopyWith<T, $Res>
    implements $StateOfCopyWith<T, $Res> {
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

  /// Create a copy of StateOf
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

/// @nodoc

class _Failure<T> extends StateOf<T> {
  const _Failure(this.e) : super._();

  final Exception e;

  /// Create a copy of StateOf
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
    return 'StateOf<$T>.failure(e: $e)';
  }
}

/// @nodoc
abstract mixin class _$FailureCopyWith<T, $Res>
    implements $StateOfCopyWith<T, $Res> {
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

  /// Create a copy of StateOf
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

class _Cancelled<T> extends StateOf<T> {
  const _Cancelled() : super._();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _Cancelled<T>);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'StateOf<$T>.cancelled()';
  }
}

/// @nodoc
class _$CancelledCopyWith<T, $Res> implements $StateOfCopyWith<T, $Res> {
  _$CancelledCopyWith(_Cancelled<T> _, $Res Function(_Cancelled<T>) __);
}

/// @nodoc
class __$CancelledCopyWithImpl<T, $Res>
    implements _$CancelledCopyWith<T, $Res> {
  __$CancelledCopyWithImpl(this._self, this._then);

  final _Cancelled<T> _self;
  final $Res Function(_Cancelled<T>) _then;
}

// dart format on
