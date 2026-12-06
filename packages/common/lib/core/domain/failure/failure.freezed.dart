// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$Failure {
  String? get message => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? message) parsing,
    required TResult Function(String? message) serverFailed,
    required TResult Function(String? message) serverTimeout,
    required TResult Function(String? message) noInternet,
    required TResult Function(String? message) unHandled,
    required TResult Function(String? message) otpNotSent,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? message)? parsing,
    TResult? Function(String? message)? serverFailed,
    TResult? Function(String? message)? serverTimeout,
    TResult? Function(String? message)? noInternet,
    TResult? Function(String? message)? unHandled,
    TResult? Function(String? message)? otpNotSent,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? message)? parsing,
    TResult Function(String? message)? serverFailed,
    TResult Function(String? message)? serverTimeout,
    TResult Function(String? message)? noInternet,
    TResult Function(String? message)? unHandled,
    TResult Function(String? message)? otpNotSent,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Parsing value) parsing,
    required TResult Function(_ServerFailed value) serverFailed,
    required TResult Function(_ServerTimeout value) serverTimeout,
    required TResult Function(_NoInternet value) noInternet,
    required TResult Function(_UnHandled value) unHandled,
    required TResult Function(_OtpNotSent value) otpNotSent,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Parsing value)? parsing,
    TResult? Function(_ServerFailed value)? serverFailed,
    TResult? Function(_ServerTimeout value)? serverTimeout,
    TResult? Function(_NoInternet value)? noInternet,
    TResult? Function(_UnHandled value)? unHandled,
    TResult? Function(_OtpNotSent value)? otpNotSent,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Parsing value)? parsing,
    TResult Function(_ServerFailed value)? serverFailed,
    TResult Function(_ServerTimeout value)? serverTimeout,
    TResult Function(_NoInternet value)? noInternet,
    TResult Function(_UnHandled value)? unHandled,
    TResult Function(_OtpNotSent value)? otpNotSent,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FailureCopyWith<Failure> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FailureCopyWith<$Res> {
  factory $FailureCopyWith(Failure value, $Res Function(Failure) then) =
      _$FailureCopyWithImpl<$Res, Failure>;
  @useResult
  $Res call({String? message});
}

/// @nodoc
class _$FailureCopyWithImpl<$Res, $Val extends Failure>
    implements $FailureCopyWith<$Res> {
  _$FailureCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
  }) {
    return _then(_value.copyWith(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ParsingImplCopyWith<$Res> implements $FailureCopyWith<$Res> {
  factory _$$ParsingImplCopyWith(
          _$ParsingImpl value, $Res Function(_$ParsingImpl) then) =
      __$$ParsingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? message});
}

/// @nodoc
class __$$ParsingImplCopyWithImpl<$Res>
    extends _$FailureCopyWithImpl<$Res, _$ParsingImpl>
    implements _$$ParsingImplCopyWith<$Res> {
  __$$ParsingImplCopyWithImpl(
      _$ParsingImpl _value, $Res Function(_$ParsingImpl) _then)
      : super(_value, _then);

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
  }) {
    return _then(_$ParsingImpl(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$ParsingImpl extends _Parsing {
  const _$ParsingImpl({this.message}) : super._();

  @override
  final String? message;

  @override
  String toString() {
    return 'Failure.parsing(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ParsingImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ParsingImplCopyWith<_$ParsingImpl> get copyWith =>
      __$$ParsingImplCopyWithImpl<_$ParsingImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? message) parsing,
    required TResult Function(String? message) serverFailed,
    required TResult Function(String? message) serverTimeout,
    required TResult Function(String? message) noInternet,
    required TResult Function(String? message) unHandled,
    required TResult Function(String? message) otpNotSent,
  }) {
    return parsing(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? message)? parsing,
    TResult? Function(String? message)? serverFailed,
    TResult? Function(String? message)? serverTimeout,
    TResult? Function(String? message)? noInternet,
    TResult? Function(String? message)? unHandled,
    TResult? Function(String? message)? otpNotSent,
  }) {
    return parsing?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? message)? parsing,
    TResult Function(String? message)? serverFailed,
    TResult Function(String? message)? serverTimeout,
    TResult Function(String? message)? noInternet,
    TResult Function(String? message)? unHandled,
    TResult Function(String? message)? otpNotSent,
    required TResult orElse(),
  }) {
    if (parsing != null) {
      return parsing(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Parsing value) parsing,
    required TResult Function(_ServerFailed value) serverFailed,
    required TResult Function(_ServerTimeout value) serverTimeout,
    required TResult Function(_NoInternet value) noInternet,
    required TResult Function(_UnHandled value) unHandled,
    required TResult Function(_OtpNotSent value) otpNotSent,
  }) {
    return parsing(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Parsing value)? parsing,
    TResult? Function(_ServerFailed value)? serverFailed,
    TResult? Function(_ServerTimeout value)? serverTimeout,
    TResult? Function(_NoInternet value)? noInternet,
    TResult? Function(_UnHandled value)? unHandled,
    TResult? Function(_OtpNotSent value)? otpNotSent,
  }) {
    return parsing?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Parsing value)? parsing,
    TResult Function(_ServerFailed value)? serverFailed,
    TResult Function(_ServerTimeout value)? serverTimeout,
    TResult Function(_NoInternet value)? noInternet,
    TResult Function(_UnHandled value)? unHandled,
    TResult Function(_OtpNotSent value)? otpNotSent,
    required TResult orElse(),
  }) {
    if (parsing != null) {
      return parsing(this);
    }
    return orElse();
  }
}

abstract class _Parsing extends Failure {
  const factory _Parsing({final String? message}) = _$ParsingImpl;
  const _Parsing._() : super._();

  @override
  String? get message;

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ParsingImplCopyWith<_$ParsingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ServerFailedImplCopyWith<$Res>
    implements $FailureCopyWith<$Res> {
  factory _$$ServerFailedImplCopyWith(
          _$ServerFailedImpl value, $Res Function(_$ServerFailedImpl) then) =
      __$$ServerFailedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? message});
}

/// @nodoc
class __$$ServerFailedImplCopyWithImpl<$Res>
    extends _$FailureCopyWithImpl<$Res, _$ServerFailedImpl>
    implements _$$ServerFailedImplCopyWith<$Res> {
  __$$ServerFailedImplCopyWithImpl(
      _$ServerFailedImpl _value, $Res Function(_$ServerFailedImpl) _then)
      : super(_value, _then);

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
  }) {
    return _then(_$ServerFailedImpl(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$ServerFailedImpl extends _ServerFailed {
  const _$ServerFailedImpl({this.message}) : super._();

  @override
  final String? message;

  @override
  String toString() {
    return 'Failure.serverFailed(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ServerFailedImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ServerFailedImplCopyWith<_$ServerFailedImpl> get copyWith =>
      __$$ServerFailedImplCopyWithImpl<_$ServerFailedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? message) parsing,
    required TResult Function(String? message) serverFailed,
    required TResult Function(String? message) serverTimeout,
    required TResult Function(String? message) noInternet,
    required TResult Function(String? message) unHandled,
    required TResult Function(String? message) otpNotSent,
  }) {
    return serverFailed(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? message)? parsing,
    TResult? Function(String? message)? serverFailed,
    TResult? Function(String? message)? serverTimeout,
    TResult? Function(String? message)? noInternet,
    TResult? Function(String? message)? unHandled,
    TResult? Function(String? message)? otpNotSent,
  }) {
    return serverFailed?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? message)? parsing,
    TResult Function(String? message)? serverFailed,
    TResult Function(String? message)? serverTimeout,
    TResult Function(String? message)? noInternet,
    TResult Function(String? message)? unHandled,
    TResult Function(String? message)? otpNotSent,
    required TResult orElse(),
  }) {
    if (serverFailed != null) {
      return serverFailed(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Parsing value) parsing,
    required TResult Function(_ServerFailed value) serverFailed,
    required TResult Function(_ServerTimeout value) serverTimeout,
    required TResult Function(_NoInternet value) noInternet,
    required TResult Function(_UnHandled value) unHandled,
    required TResult Function(_OtpNotSent value) otpNotSent,
  }) {
    return serverFailed(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Parsing value)? parsing,
    TResult? Function(_ServerFailed value)? serverFailed,
    TResult? Function(_ServerTimeout value)? serverTimeout,
    TResult? Function(_NoInternet value)? noInternet,
    TResult? Function(_UnHandled value)? unHandled,
    TResult? Function(_OtpNotSent value)? otpNotSent,
  }) {
    return serverFailed?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Parsing value)? parsing,
    TResult Function(_ServerFailed value)? serverFailed,
    TResult Function(_ServerTimeout value)? serverTimeout,
    TResult Function(_NoInternet value)? noInternet,
    TResult Function(_UnHandled value)? unHandled,
    TResult Function(_OtpNotSent value)? otpNotSent,
    required TResult orElse(),
  }) {
    if (serverFailed != null) {
      return serverFailed(this);
    }
    return orElse();
  }
}

abstract class _ServerFailed extends Failure {
  const factory _ServerFailed({final String? message}) = _$ServerFailedImpl;
  const _ServerFailed._() : super._();

  @override
  String? get message;

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ServerFailedImplCopyWith<_$ServerFailedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ServerTimeoutImplCopyWith<$Res>
    implements $FailureCopyWith<$Res> {
  factory _$$ServerTimeoutImplCopyWith(
          _$ServerTimeoutImpl value, $Res Function(_$ServerTimeoutImpl) then) =
      __$$ServerTimeoutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? message});
}

/// @nodoc
class __$$ServerTimeoutImplCopyWithImpl<$Res>
    extends _$FailureCopyWithImpl<$Res, _$ServerTimeoutImpl>
    implements _$$ServerTimeoutImplCopyWith<$Res> {
  __$$ServerTimeoutImplCopyWithImpl(
      _$ServerTimeoutImpl _value, $Res Function(_$ServerTimeoutImpl) _then)
      : super(_value, _then);

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
  }) {
    return _then(_$ServerTimeoutImpl(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$ServerTimeoutImpl extends _ServerTimeout {
  const _$ServerTimeoutImpl({this.message}) : super._();

  @override
  final String? message;

  @override
  String toString() {
    return 'Failure.serverTimeout(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ServerTimeoutImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ServerTimeoutImplCopyWith<_$ServerTimeoutImpl> get copyWith =>
      __$$ServerTimeoutImplCopyWithImpl<_$ServerTimeoutImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? message) parsing,
    required TResult Function(String? message) serverFailed,
    required TResult Function(String? message) serverTimeout,
    required TResult Function(String? message) noInternet,
    required TResult Function(String? message) unHandled,
    required TResult Function(String? message) otpNotSent,
  }) {
    return serverTimeout(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? message)? parsing,
    TResult? Function(String? message)? serverFailed,
    TResult? Function(String? message)? serverTimeout,
    TResult? Function(String? message)? noInternet,
    TResult? Function(String? message)? unHandled,
    TResult? Function(String? message)? otpNotSent,
  }) {
    return serverTimeout?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? message)? parsing,
    TResult Function(String? message)? serverFailed,
    TResult Function(String? message)? serverTimeout,
    TResult Function(String? message)? noInternet,
    TResult Function(String? message)? unHandled,
    TResult Function(String? message)? otpNotSent,
    required TResult orElse(),
  }) {
    if (serverTimeout != null) {
      return serverTimeout(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Parsing value) parsing,
    required TResult Function(_ServerFailed value) serverFailed,
    required TResult Function(_ServerTimeout value) serverTimeout,
    required TResult Function(_NoInternet value) noInternet,
    required TResult Function(_UnHandled value) unHandled,
    required TResult Function(_OtpNotSent value) otpNotSent,
  }) {
    return serverTimeout(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Parsing value)? parsing,
    TResult? Function(_ServerFailed value)? serverFailed,
    TResult? Function(_ServerTimeout value)? serverTimeout,
    TResult? Function(_NoInternet value)? noInternet,
    TResult? Function(_UnHandled value)? unHandled,
    TResult? Function(_OtpNotSent value)? otpNotSent,
  }) {
    return serverTimeout?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Parsing value)? parsing,
    TResult Function(_ServerFailed value)? serverFailed,
    TResult Function(_ServerTimeout value)? serverTimeout,
    TResult Function(_NoInternet value)? noInternet,
    TResult Function(_UnHandled value)? unHandled,
    TResult Function(_OtpNotSent value)? otpNotSent,
    required TResult orElse(),
  }) {
    if (serverTimeout != null) {
      return serverTimeout(this);
    }
    return orElse();
  }
}

abstract class _ServerTimeout extends Failure {
  const factory _ServerTimeout({final String? message}) = _$ServerTimeoutImpl;
  const _ServerTimeout._() : super._();

  @override
  String? get message;

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ServerTimeoutImplCopyWith<_$ServerTimeoutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$NoInternetImplCopyWith<$Res>
    implements $FailureCopyWith<$Res> {
  factory _$$NoInternetImplCopyWith(
          _$NoInternetImpl value, $Res Function(_$NoInternetImpl) then) =
      __$$NoInternetImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? message});
}

/// @nodoc
class __$$NoInternetImplCopyWithImpl<$Res>
    extends _$FailureCopyWithImpl<$Res, _$NoInternetImpl>
    implements _$$NoInternetImplCopyWith<$Res> {
  __$$NoInternetImplCopyWithImpl(
      _$NoInternetImpl _value, $Res Function(_$NoInternetImpl) _then)
      : super(_value, _then);

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
  }) {
    return _then(_$NoInternetImpl(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$NoInternetImpl extends _NoInternet {
  const _$NoInternetImpl({this.message}) : super._();

  @override
  final String? message;

  @override
  String toString() {
    return 'Failure.noInternet(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NoInternetImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NoInternetImplCopyWith<_$NoInternetImpl> get copyWith =>
      __$$NoInternetImplCopyWithImpl<_$NoInternetImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? message) parsing,
    required TResult Function(String? message) serverFailed,
    required TResult Function(String? message) serverTimeout,
    required TResult Function(String? message) noInternet,
    required TResult Function(String? message) unHandled,
    required TResult Function(String? message) otpNotSent,
  }) {
    return noInternet(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? message)? parsing,
    TResult? Function(String? message)? serverFailed,
    TResult? Function(String? message)? serverTimeout,
    TResult? Function(String? message)? noInternet,
    TResult? Function(String? message)? unHandled,
    TResult? Function(String? message)? otpNotSent,
  }) {
    return noInternet?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? message)? parsing,
    TResult Function(String? message)? serverFailed,
    TResult Function(String? message)? serverTimeout,
    TResult Function(String? message)? noInternet,
    TResult Function(String? message)? unHandled,
    TResult Function(String? message)? otpNotSent,
    required TResult orElse(),
  }) {
    if (noInternet != null) {
      return noInternet(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Parsing value) parsing,
    required TResult Function(_ServerFailed value) serverFailed,
    required TResult Function(_ServerTimeout value) serverTimeout,
    required TResult Function(_NoInternet value) noInternet,
    required TResult Function(_UnHandled value) unHandled,
    required TResult Function(_OtpNotSent value) otpNotSent,
  }) {
    return noInternet(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Parsing value)? parsing,
    TResult? Function(_ServerFailed value)? serverFailed,
    TResult? Function(_ServerTimeout value)? serverTimeout,
    TResult? Function(_NoInternet value)? noInternet,
    TResult? Function(_UnHandled value)? unHandled,
    TResult? Function(_OtpNotSent value)? otpNotSent,
  }) {
    return noInternet?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Parsing value)? parsing,
    TResult Function(_ServerFailed value)? serverFailed,
    TResult Function(_ServerTimeout value)? serverTimeout,
    TResult Function(_NoInternet value)? noInternet,
    TResult Function(_UnHandled value)? unHandled,
    TResult Function(_OtpNotSent value)? otpNotSent,
    required TResult orElse(),
  }) {
    if (noInternet != null) {
      return noInternet(this);
    }
    return orElse();
  }
}

abstract class _NoInternet extends Failure {
  const factory _NoInternet({final String? message}) = _$NoInternetImpl;
  const _NoInternet._() : super._();

  @override
  String? get message;

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NoInternetImplCopyWith<_$NoInternetImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UnHandledImplCopyWith<$Res>
    implements $FailureCopyWith<$Res> {
  factory _$$UnHandledImplCopyWith(
          _$UnHandledImpl value, $Res Function(_$UnHandledImpl) then) =
      __$$UnHandledImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? message});
}

/// @nodoc
class __$$UnHandledImplCopyWithImpl<$Res>
    extends _$FailureCopyWithImpl<$Res, _$UnHandledImpl>
    implements _$$UnHandledImplCopyWith<$Res> {
  __$$UnHandledImplCopyWithImpl(
      _$UnHandledImpl _value, $Res Function(_$UnHandledImpl) _then)
      : super(_value, _then);

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
  }) {
    return _then(_$UnHandledImpl(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$UnHandledImpl extends _UnHandled {
  const _$UnHandledImpl({this.message}) : super._();

  @override
  final String? message;

  @override
  String toString() {
    return 'Failure.unHandled(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UnHandledImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UnHandledImplCopyWith<_$UnHandledImpl> get copyWith =>
      __$$UnHandledImplCopyWithImpl<_$UnHandledImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? message) parsing,
    required TResult Function(String? message) serverFailed,
    required TResult Function(String? message) serverTimeout,
    required TResult Function(String? message) noInternet,
    required TResult Function(String? message) unHandled,
    required TResult Function(String? message) otpNotSent,
  }) {
    return unHandled(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? message)? parsing,
    TResult? Function(String? message)? serverFailed,
    TResult? Function(String? message)? serverTimeout,
    TResult? Function(String? message)? noInternet,
    TResult? Function(String? message)? unHandled,
    TResult? Function(String? message)? otpNotSent,
  }) {
    return unHandled?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? message)? parsing,
    TResult Function(String? message)? serverFailed,
    TResult Function(String? message)? serverTimeout,
    TResult Function(String? message)? noInternet,
    TResult Function(String? message)? unHandled,
    TResult Function(String? message)? otpNotSent,
    required TResult orElse(),
  }) {
    if (unHandled != null) {
      return unHandled(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Parsing value) parsing,
    required TResult Function(_ServerFailed value) serverFailed,
    required TResult Function(_ServerTimeout value) serverTimeout,
    required TResult Function(_NoInternet value) noInternet,
    required TResult Function(_UnHandled value) unHandled,
    required TResult Function(_OtpNotSent value) otpNotSent,
  }) {
    return unHandled(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Parsing value)? parsing,
    TResult? Function(_ServerFailed value)? serverFailed,
    TResult? Function(_ServerTimeout value)? serverTimeout,
    TResult? Function(_NoInternet value)? noInternet,
    TResult? Function(_UnHandled value)? unHandled,
    TResult? Function(_OtpNotSent value)? otpNotSent,
  }) {
    return unHandled?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Parsing value)? parsing,
    TResult Function(_ServerFailed value)? serverFailed,
    TResult Function(_ServerTimeout value)? serverTimeout,
    TResult Function(_NoInternet value)? noInternet,
    TResult Function(_UnHandled value)? unHandled,
    TResult Function(_OtpNotSent value)? otpNotSent,
    required TResult orElse(),
  }) {
    if (unHandled != null) {
      return unHandled(this);
    }
    return orElse();
  }
}

abstract class _UnHandled extends Failure {
  const factory _UnHandled({final String? message}) = _$UnHandledImpl;
  const _UnHandled._() : super._();

  @override
  String? get message;

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UnHandledImplCopyWith<_$UnHandledImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$OtpNotSentImplCopyWith<$Res>
    implements $FailureCopyWith<$Res> {
  factory _$$OtpNotSentImplCopyWith(
          _$OtpNotSentImpl value, $Res Function(_$OtpNotSentImpl) then) =
      __$$OtpNotSentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? message});
}

/// @nodoc
class __$$OtpNotSentImplCopyWithImpl<$Res>
    extends _$FailureCopyWithImpl<$Res, _$OtpNotSentImpl>
    implements _$$OtpNotSentImplCopyWith<$Res> {
  __$$OtpNotSentImplCopyWithImpl(
      _$OtpNotSentImpl _value, $Res Function(_$OtpNotSentImpl) _then)
      : super(_value, _then);

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
  }) {
    return _then(_$OtpNotSentImpl(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$OtpNotSentImpl extends _OtpNotSent {
  const _$OtpNotSentImpl({this.message}) : super._();

  @override
  final String? message;

  @override
  String toString() {
    return 'Failure.otpNotSent(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OtpNotSentImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OtpNotSentImplCopyWith<_$OtpNotSentImpl> get copyWith =>
      __$$OtpNotSentImplCopyWithImpl<_$OtpNotSentImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? message) parsing,
    required TResult Function(String? message) serverFailed,
    required TResult Function(String? message) serverTimeout,
    required TResult Function(String? message) noInternet,
    required TResult Function(String? message) unHandled,
    required TResult Function(String? message) otpNotSent,
  }) {
    return otpNotSent(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? message)? parsing,
    TResult? Function(String? message)? serverFailed,
    TResult? Function(String? message)? serverTimeout,
    TResult? Function(String? message)? noInternet,
    TResult? Function(String? message)? unHandled,
    TResult? Function(String? message)? otpNotSent,
  }) {
    return otpNotSent?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? message)? parsing,
    TResult Function(String? message)? serverFailed,
    TResult Function(String? message)? serverTimeout,
    TResult Function(String? message)? noInternet,
    TResult Function(String? message)? unHandled,
    TResult Function(String? message)? otpNotSent,
    required TResult orElse(),
  }) {
    if (otpNotSent != null) {
      return otpNotSent(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Parsing value) parsing,
    required TResult Function(_ServerFailed value) serverFailed,
    required TResult Function(_ServerTimeout value) serverTimeout,
    required TResult Function(_NoInternet value) noInternet,
    required TResult Function(_UnHandled value) unHandled,
    required TResult Function(_OtpNotSent value) otpNotSent,
  }) {
    return otpNotSent(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Parsing value)? parsing,
    TResult? Function(_ServerFailed value)? serverFailed,
    TResult? Function(_ServerTimeout value)? serverTimeout,
    TResult? Function(_NoInternet value)? noInternet,
    TResult? Function(_UnHandled value)? unHandled,
    TResult? Function(_OtpNotSent value)? otpNotSent,
  }) {
    return otpNotSent?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Parsing value)? parsing,
    TResult Function(_ServerFailed value)? serverFailed,
    TResult Function(_ServerTimeout value)? serverTimeout,
    TResult Function(_NoInternet value)? noInternet,
    TResult Function(_UnHandled value)? unHandled,
    TResult Function(_OtpNotSent value)? otpNotSent,
    required TResult orElse(),
  }) {
    if (otpNotSent != null) {
      return otpNotSent(this);
    }
    return orElse();
  }
}

abstract class _OtpNotSent extends Failure {
  const factory _OtpNotSent({final String? message}) = _$OtpNotSentImpl;
  const _OtpNotSent._() : super._();

  @override
  String? get message;

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OtpNotSentImplCopyWith<_$OtpNotSentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
