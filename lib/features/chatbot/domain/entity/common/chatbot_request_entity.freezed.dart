// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chatbot_request_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ChatBotRequestEntity {

 String get message;
/// Create a copy of ChatBotRequestEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatBotRequestEntityCopyWith<ChatBotRequestEntity> get copyWith => _$ChatBotRequestEntityCopyWithImpl<ChatBotRequestEntity>(this as ChatBotRequestEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatBotRequestEntity&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ChatBotRequestEntity(message: $message)';
}


}

/// @nodoc
abstract mixin class $ChatBotRequestEntityCopyWith<$Res>  {
  factory $ChatBotRequestEntityCopyWith(ChatBotRequestEntity value, $Res Function(ChatBotRequestEntity) _then) = _$ChatBotRequestEntityCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ChatBotRequestEntityCopyWithImpl<$Res>
    implements $ChatBotRequestEntityCopyWith<$Res> {
  _$ChatBotRequestEntityCopyWithImpl(this._self, this._then);

  final ChatBotRequestEntity _self;
  final $Res Function(ChatBotRequestEntity) _then;

/// Create a copy of ChatBotRequestEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = null,}) {
  return _then(_self.copyWith(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ChatBotRequestEntity].
extension ChatBotRequestEntityPatterns on ChatBotRequestEntity {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChatBotRequestEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChatBotRequestEntity() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChatBotRequestEntity value)  $default,){
final _that = this;
switch (_that) {
case _ChatBotRequestEntity():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChatBotRequestEntity value)?  $default,){
final _that = this;
switch (_that) {
case _ChatBotRequestEntity() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChatBotRequestEntity() when $default != null:
return $default(_that.message);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String message)  $default,) {final _that = this;
switch (_that) {
case _ChatBotRequestEntity():
return $default(_that.message);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String message)?  $default,) {final _that = this;
switch (_that) {
case _ChatBotRequestEntity() when $default != null:
return $default(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _ChatBotRequestEntity implements ChatBotRequestEntity {
  const _ChatBotRequestEntity({required this.message});
  

@override final  String message;

/// Create a copy of ChatBotRequestEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatBotRequestEntityCopyWith<_ChatBotRequestEntity> get copyWith => __$ChatBotRequestEntityCopyWithImpl<_ChatBotRequestEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatBotRequestEntity&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ChatBotRequestEntity(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ChatBotRequestEntityCopyWith<$Res> implements $ChatBotRequestEntityCopyWith<$Res> {
  factory _$ChatBotRequestEntityCopyWith(_ChatBotRequestEntity value, $Res Function(_ChatBotRequestEntity) _then) = __$ChatBotRequestEntityCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$ChatBotRequestEntityCopyWithImpl<$Res>
    implements _$ChatBotRequestEntityCopyWith<$Res> {
  __$ChatBotRequestEntityCopyWithImpl(this._self, this._then);

  final _ChatBotRequestEntity _self;
  final $Res Function(_ChatBotRequestEntity) _then;

/// Create a copy of ChatBotRequestEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_ChatBotRequestEntity(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
