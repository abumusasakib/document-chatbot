// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audio_to_text_response_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AudioToTextResponseEntity {

 String get text; double get processingTime; String get similarity; String get timeStamp;
/// Create a copy of AudioToTextResponseEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioToTextResponseEntityCopyWith<AudioToTextResponseEntity> get copyWith => _$AudioToTextResponseEntityCopyWithImpl<AudioToTextResponseEntity>(this as AudioToTextResponseEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioToTextResponseEntity&&(identical(other.text, text) || other.text == text)&&(identical(other.processingTime, processingTime) || other.processingTime == processingTime)&&(identical(other.similarity, similarity) || other.similarity == similarity)&&(identical(other.timeStamp, timeStamp) || other.timeStamp == timeStamp));
}


@override
int get hashCode => Object.hash(runtimeType,text,processingTime,similarity,timeStamp);

@override
String toString() {
  return 'AudioToTextResponseEntity(text: $text, processingTime: $processingTime, similarity: $similarity, timeStamp: $timeStamp)';
}


}

/// @nodoc
abstract mixin class $AudioToTextResponseEntityCopyWith<$Res>  {
  factory $AudioToTextResponseEntityCopyWith(AudioToTextResponseEntity value, $Res Function(AudioToTextResponseEntity) _then) = _$AudioToTextResponseEntityCopyWithImpl;
@useResult
$Res call({
 String text, double processingTime, String similarity, String timeStamp
});




}
/// @nodoc
class _$AudioToTextResponseEntityCopyWithImpl<$Res>
    implements $AudioToTextResponseEntityCopyWith<$Res> {
  _$AudioToTextResponseEntityCopyWithImpl(this._self, this._then);

  final AudioToTextResponseEntity _self;
  final $Res Function(AudioToTextResponseEntity) _then;

/// Create a copy of AudioToTextResponseEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? text = null,Object? processingTime = null,Object? similarity = null,Object? timeStamp = null,}) {
  return _then(_self.copyWith(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,processingTime: null == processingTime ? _self.processingTime : processingTime // ignore: cast_nullable_to_non_nullable
as double,similarity: null == similarity ? _self.similarity : similarity // ignore: cast_nullable_to_non_nullable
as String,timeStamp: null == timeStamp ? _self.timeStamp : timeStamp // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioToTextResponseEntity].
extension AudioToTextResponseEntityPatterns on AudioToTextResponseEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioToTextResponseEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioToTextResponseEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioToTextResponseEntity value)  $default,){
final _that = this;
switch (_that) {
case _AudioToTextResponseEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioToTextResponseEntity value)?  $default,){
final _that = this;
switch (_that) {
case _AudioToTextResponseEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String text,  double processingTime,  String similarity,  String timeStamp)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioToTextResponseEntity() when $default != null:
return $default(_that.text,_that.processingTime,_that.similarity,_that.timeStamp);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String text,  double processingTime,  String similarity,  String timeStamp)  $default,) {final _that = this;
switch (_that) {
case _AudioToTextResponseEntity():
return $default(_that.text,_that.processingTime,_that.similarity,_that.timeStamp);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String text,  double processingTime,  String similarity,  String timeStamp)?  $default,) {final _that = this;
switch (_that) {
case _AudioToTextResponseEntity() when $default != null:
return $default(_that.text,_that.processingTime,_that.similarity,_that.timeStamp);case _:
  return null;

}
}

}

/// @nodoc


class _AudioToTextResponseEntity implements AudioToTextResponseEntity {
  const _AudioToTextResponseEntity({required this.text, required this.processingTime, required this.similarity, required this.timeStamp});
  

@override final  String text;
@override final  double processingTime;
@override final  String similarity;
@override final  String timeStamp;

/// Create a copy of AudioToTextResponseEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioToTextResponseEntityCopyWith<_AudioToTextResponseEntity> get copyWith => __$AudioToTextResponseEntityCopyWithImpl<_AudioToTextResponseEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioToTextResponseEntity&&(identical(other.text, text) || other.text == text)&&(identical(other.processingTime, processingTime) || other.processingTime == processingTime)&&(identical(other.similarity, similarity) || other.similarity == similarity)&&(identical(other.timeStamp, timeStamp) || other.timeStamp == timeStamp));
}


@override
int get hashCode => Object.hash(runtimeType,text,processingTime,similarity,timeStamp);

@override
String toString() {
  return 'AudioToTextResponseEntity(text: $text, processingTime: $processingTime, similarity: $similarity, timeStamp: $timeStamp)';
}


}

/// @nodoc
abstract mixin class _$AudioToTextResponseEntityCopyWith<$Res> implements $AudioToTextResponseEntityCopyWith<$Res> {
  factory _$AudioToTextResponseEntityCopyWith(_AudioToTextResponseEntity value, $Res Function(_AudioToTextResponseEntity) _then) = __$AudioToTextResponseEntityCopyWithImpl;
@override @useResult
$Res call({
 String text, double processingTime, String similarity, String timeStamp
});




}
/// @nodoc
class __$AudioToTextResponseEntityCopyWithImpl<$Res>
    implements _$AudioToTextResponseEntityCopyWith<$Res> {
  __$AudioToTextResponseEntityCopyWithImpl(this._self, this._then);

  final _AudioToTextResponseEntity _self;
  final $Res Function(_AudioToTextResponseEntity) _then;

/// Create a copy of AudioToTextResponseEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? text = null,Object? processingTime = null,Object? similarity = null,Object? timeStamp = null,}) {
  return _then(_AudioToTextResponseEntity(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,processingTime: null == processingTime ? _self.processingTime : processingTime // ignore: cast_nullable_to_non_nullable
as double,similarity: null == similarity ? _self.similarity : similarity // ignore: cast_nullable_to_non_nullable
as String,timeStamp: null == timeStamp ? _self.timeStamp : timeStamp // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
