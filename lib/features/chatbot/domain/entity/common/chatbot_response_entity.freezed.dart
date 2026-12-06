// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chatbot_response_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ChatBotResponseEntity {

 GenericInfoEntity get genericInfoEntity;
/// Create a copy of ChatBotResponseEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatBotResponseEntityCopyWith<ChatBotResponseEntity> get copyWith => _$ChatBotResponseEntityCopyWithImpl<ChatBotResponseEntity>(this as ChatBotResponseEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatBotResponseEntity&&(identical(other.genericInfoEntity, genericInfoEntity) || other.genericInfoEntity == genericInfoEntity));
}


@override
int get hashCode => Object.hash(runtimeType,genericInfoEntity);

@override
String toString() {
  return 'ChatBotResponseEntity(genericInfoEntity: $genericInfoEntity)';
}


}

/// @nodoc
abstract mixin class $ChatBotResponseEntityCopyWith<$Res>  {
  factory $ChatBotResponseEntityCopyWith(ChatBotResponseEntity value, $Res Function(ChatBotResponseEntity) _then) = _$ChatBotResponseEntityCopyWithImpl;
@useResult
$Res call({
 GenericInfoEntity genericInfoEntity
});


$GenericInfoEntityCopyWith<$Res> get genericInfoEntity;

}
/// @nodoc
class _$ChatBotResponseEntityCopyWithImpl<$Res>
    implements $ChatBotResponseEntityCopyWith<$Res> {
  _$ChatBotResponseEntityCopyWithImpl(this._self, this._then);

  final ChatBotResponseEntity _self;
  final $Res Function(ChatBotResponseEntity) _then;

/// Create a copy of ChatBotResponseEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? genericInfoEntity = null,}) {
  return _then(_self.copyWith(
genericInfoEntity: null == genericInfoEntity ? _self.genericInfoEntity : genericInfoEntity // ignore: cast_nullable_to_non_nullable
as GenericInfoEntity,
  ));
}
/// Create a copy of ChatBotResponseEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GenericInfoEntityCopyWith<$Res> get genericInfoEntity {
  
  return $GenericInfoEntityCopyWith<$Res>(_self.genericInfoEntity, (value) {
    return _then(_self.copyWith(genericInfoEntity: value));
  });
}
}


/// Adds pattern-matching-related methods to [ChatBotResponseEntity].
extension ChatBotResponseEntityPatterns on ChatBotResponseEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _ChatBotResponseEntityfromGenericInfoEntity value)?  fromGenericInfoEntity,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChatBotResponseEntityfromGenericInfoEntity() when fromGenericInfoEntity != null:
return fromGenericInfoEntity(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _ChatBotResponseEntityfromGenericInfoEntity value)  fromGenericInfoEntity,}){
final _that = this;
switch (_that) {
case _ChatBotResponseEntityfromGenericInfoEntity():
return fromGenericInfoEntity(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _ChatBotResponseEntityfromGenericInfoEntity value)?  fromGenericInfoEntity,}){
final _that = this;
switch (_that) {
case _ChatBotResponseEntityfromGenericInfoEntity() when fromGenericInfoEntity != null:
return fromGenericInfoEntity(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( GenericInfoEntity genericInfoEntity)?  fromGenericInfoEntity,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChatBotResponseEntityfromGenericInfoEntity() when fromGenericInfoEntity != null:
return fromGenericInfoEntity(_that.genericInfoEntity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( GenericInfoEntity genericInfoEntity)  fromGenericInfoEntity,}) {final _that = this;
switch (_that) {
case _ChatBotResponseEntityfromGenericInfoEntity():
return fromGenericInfoEntity(_that.genericInfoEntity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( GenericInfoEntity genericInfoEntity)?  fromGenericInfoEntity,}) {final _that = this;
switch (_that) {
case _ChatBotResponseEntityfromGenericInfoEntity() when fromGenericInfoEntity != null:
return fromGenericInfoEntity(_that.genericInfoEntity);case _:
  return null;

}
}

}

/// @nodoc


class _ChatBotResponseEntityfromGenericInfoEntity extends ChatBotResponseEntity {
  const _ChatBotResponseEntityfromGenericInfoEntity({required this.genericInfoEntity}): super._();
  

@override final  GenericInfoEntity genericInfoEntity;

/// Create a copy of ChatBotResponseEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatBotResponseEntityfromGenericInfoEntityCopyWith<_ChatBotResponseEntityfromGenericInfoEntity> get copyWith => __$ChatBotResponseEntityfromGenericInfoEntityCopyWithImpl<_ChatBotResponseEntityfromGenericInfoEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatBotResponseEntityfromGenericInfoEntity&&(identical(other.genericInfoEntity, genericInfoEntity) || other.genericInfoEntity == genericInfoEntity));
}


@override
int get hashCode => Object.hash(runtimeType,genericInfoEntity);

@override
String toString() {
  return 'ChatBotResponseEntity.fromGenericInfoEntity(genericInfoEntity: $genericInfoEntity)';
}


}

/// @nodoc
abstract mixin class _$ChatBotResponseEntityfromGenericInfoEntityCopyWith<$Res> implements $ChatBotResponseEntityCopyWith<$Res> {
  factory _$ChatBotResponseEntityfromGenericInfoEntityCopyWith(_ChatBotResponseEntityfromGenericInfoEntity value, $Res Function(_ChatBotResponseEntityfromGenericInfoEntity) _then) = __$ChatBotResponseEntityfromGenericInfoEntityCopyWithImpl;
@override @useResult
$Res call({
 GenericInfoEntity genericInfoEntity
});


@override $GenericInfoEntityCopyWith<$Res> get genericInfoEntity;

}
/// @nodoc
class __$ChatBotResponseEntityfromGenericInfoEntityCopyWithImpl<$Res>
    implements _$ChatBotResponseEntityfromGenericInfoEntityCopyWith<$Res> {
  __$ChatBotResponseEntityfromGenericInfoEntityCopyWithImpl(this._self, this._then);

  final _ChatBotResponseEntityfromGenericInfoEntity _self;
  final $Res Function(_ChatBotResponseEntityfromGenericInfoEntity) _then;

/// Create a copy of ChatBotResponseEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? genericInfoEntity = null,}) {
  return _then(_ChatBotResponseEntityfromGenericInfoEntity(
genericInfoEntity: null == genericInfoEntity ? _self.genericInfoEntity : genericInfoEntity // ignore: cast_nullable_to_non_nullable
as GenericInfoEntity,
  ));
}

/// Create a copy of ChatBotResponseEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GenericInfoEntityCopyWith<$Res> get genericInfoEntity {
  
  return $GenericInfoEntityCopyWith<$Res>(_self.genericInfoEntity, (value) {
    return _then(_self.copyWith(genericInfoEntity: value));
  });
}
}

// dart format on
