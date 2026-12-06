// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audio_to_text_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AudioToTextResponseModel {

 String get textResponse; double get processingTimes; String get similarity; String get timestamp;
/// Create a copy of AudioToTextResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioToTextResponseModelCopyWith<AudioToTextResponseModel> get copyWith => _$AudioToTextResponseModelCopyWithImpl<AudioToTextResponseModel>(this as AudioToTextResponseModel, _$identity);

  /// Serializes this AudioToTextResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioToTextResponseModel&&(identical(other.textResponse, textResponse) || other.textResponse == textResponse)&&(identical(other.processingTimes, processingTimes) || other.processingTimes == processingTimes)&&(identical(other.similarity, similarity) || other.similarity == similarity)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,textResponse,processingTimes,similarity,timestamp);

@override
String toString() {
  return 'AudioToTextResponseModel(textResponse: $textResponse, processingTimes: $processingTimes, similarity: $similarity, timestamp: $timestamp)';
}


}

/// @nodoc
abstract mixin class $AudioToTextResponseModelCopyWith<$Res>  {
  factory $AudioToTextResponseModelCopyWith(AudioToTextResponseModel value, $Res Function(AudioToTextResponseModel) _then) = _$AudioToTextResponseModelCopyWithImpl;
@useResult
$Res call({
 String textResponse, double processingTimes, String similarity, String timestamp
});




}
/// @nodoc
class _$AudioToTextResponseModelCopyWithImpl<$Res>
    implements $AudioToTextResponseModelCopyWith<$Res> {
  _$AudioToTextResponseModelCopyWithImpl(this._self, this._then);

  final AudioToTextResponseModel _self;
  final $Res Function(AudioToTextResponseModel) _then;

/// Create a copy of AudioToTextResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? textResponse = null,Object? processingTimes = null,Object? similarity = null,Object? timestamp = null,}) {
  return _then(_self.copyWith(
textResponse: null == textResponse ? _self.textResponse : textResponse // ignore: cast_nullable_to_non_nullable
as String,processingTimes: null == processingTimes ? _self.processingTimes : processingTimes // ignore: cast_nullable_to_non_nullable
as double,similarity: null == similarity ? _self.similarity : similarity // ignore: cast_nullable_to_non_nullable
as String,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioToTextResponseModel].
extension AudioToTextResponseModelPatterns on AudioToTextResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioToTextResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioToTextResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioToTextResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _AudioToTextResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioToTextResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _AudioToTextResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String textResponse,  double processingTimes,  String similarity,  String timestamp)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioToTextResponseModel() when $default != null:
return $default(_that.textResponse,_that.processingTimes,_that.similarity,_that.timestamp);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String textResponse,  double processingTimes,  String similarity,  String timestamp)  $default,) {final _that = this;
switch (_that) {
case _AudioToTextResponseModel():
return $default(_that.textResponse,_that.processingTimes,_that.similarity,_that.timestamp);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String textResponse,  double processingTimes,  String similarity,  String timestamp)?  $default,) {final _that = this;
switch (_that) {
case _AudioToTextResponseModel() when $default != null:
return $default(_that.textResponse,_that.processingTimes,_that.similarity,_that.timestamp);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioToTextResponseModel implements AudioToTextResponseModel {
  const _AudioToTextResponseModel({required this.textResponse, required this.processingTimes, required this.similarity, this.timestamp = ''});
  factory _AudioToTextResponseModel.fromJson(Map<String, dynamic> json) => _$AudioToTextResponseModelFromJson(json);

@override final  String textResponse;
@override final  double processingTimes;
@override final  String similarity;
@override@JsonKey() final  String timestamp;

/// Create a copy of AudioToTextResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioToTextResponseModelCopyWith<_AudioToTextResponseModel> get copyWith => __$AudioToTextResponseModelCopyWithImpl<_AudioToTextResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioToTextResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioToTextResponseModel&&(identical(other.textResponse, textResponse) || other.textResponse == textResponse)&&(identical(other.processingTimes, processingTimes) || other.processingTimes == processingTimes)&&(identical(other.similarity, similarity) || other.similarity == similarity)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,textResponse,processingTimes,similarity,timestamp);

@override
String toString() {
  return 'AudioToTextResponseModel(textResponse: $textResponse, processingTimes: $processingTimes, similarity: $similarity, timestamp: $timestamp)';
}


}

/// @nodoc
abstract mixin class _$AudioToTextResponseModelCopyWith<$Res> implements $AudioToTextResponseModelCopyWith<$Res> {
  factory _$AudioToTextResponseModelCopyWith(_AudioToTextResponseModel value, $Res Function(_AudioToTextResponseModel) _then) = __$AudioToTextResponseModelCopyWithImpl;
@override @useResult
$Res call({
 String textResponse, double processingTimes, String similarity, String timestamp
});




}
/// @nodoc
class __$AudioToTextResponseModelCopyWithImpl<$Res>
    implements _$AudioToTextResponseModelCopyWith<$Res> {
  __$AudioToTextResponseModelCopyWithImpl(this._self, this._then);

  final _AudioToTextResponseModel _self;
  final $Res Function(_AudioToTextResponseModel) _then;

/// Create a copy of AudioToTextResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? textResponse = null,Object? processingTimes = null,Object? similarity = null,Object? timestamp = null,}) {
  return _then(_AudioToTextResponseModel(
textResponse: null == textResponse ? _self.textResponse : textResponse // ignore: cast_nullable_to_non_nullable
as String,processingTimes: null == processingTimes ? _self.processingTimes : processingTimes // ignore: cast_nullable_to_non_nullable
as double,similarity: null == similarity ? _self.similarity : similarity // ignore: cast_nullable_to_non_nullable
as String,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
