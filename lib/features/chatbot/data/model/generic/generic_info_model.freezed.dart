// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'generic_info_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GenericInfoModel {

 String get recipientId; String get genericText;
/// Create a copy of GenericInfoModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GenericInfoModelCopyWith<GenericInfoModel> get copyWith => _$GenericInfoModelCopyWithImpl<GenericInfoModel>(this as GenericInfoModel, _$identity);

  /// Serializes this GenericInfoModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GenericInfoModel&&(identical(other.recipientId, recipientId) || other.recipientId == recipientId)&&(identical(other.genericText, genericText) || other.genericText == genericText));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,recipientId,genericText);

@override
String toString() {
  return 'GenericInfoModel(recipientId: $recipientId, genericText: $genericText)';
}


}

/// @nodoc
abstract mixin class $GenericInfoModelCopyWith<$Res>  {
  factory $GenericInfoModelCopyWith(GenericInfoModel value, $Res Function(GenericInfoModel) _then) = _$GenericInfoModelCopyWithImpl;
@useResult
$Res call({
 String recipientId, String genericText
});




}
/// @nodoc
class _$GenericInfoModelCopyWithImpl<$Res>
    implements $GenericInfoModelCopyWith<$Res> {
  _$GenericInfoModelCopyWithImpl(this._self, this._then);

  final GenericInfoModel _self;
  final $Res Function(GenericInfoModel) _then;

/// Create a copy of GenericInfoModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? recipientId = null,Object? genericText = null,}) {
  return _then(_self.copyWith(
recipientId: null == recipientId ? _self.recipientId : recipientId // ignore: cast_nullable_to_non_nullable
as String,genericText: null == genericText ? _self.genericText : genericText // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [GenericInfoModel].
extension GenericInfoModelPatterns on GenericInfoModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GenericInfoModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GenericInfoModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GenericInfoModel value)  $default,){
final _that = this;
switch (_that) {
case _GenericInfoModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GenericInfoModel value)?  $default,){
final _that = this;
switch (_that) {
case _GenericInfoModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String recipientId,  String genericText)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GenericInfoModel() when $default != null:
return $default(_that.recipientId,_that.genericText);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String recipientId,  String genericText)  $default,) {final _that = this;
switch (_that) {
case _GenericInfoModel():
return $default(_that.recipientId,_that.genericText);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String recipientId,  String genericText)?  $default,) {final _that = this;
switch (_that) {
case _GenericInfoModel() when $default != null:
return $default(_that.recipientId,_that.genericText);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GenericInfoModel implements GenericInfoModel {
  const _GenericInfoModel({required this.recipientId, required this.genericText});
  factory _GenericInfoModel.fromJson(Map<String, dynamic> json) => _$GenericInfoModelFromJson(json);

@override final  String recipientId;
@override final  String genericText;

/// Create a copy of GenericInfoModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GenericInfoModelCopyWith<_GenericInfoModel> get copyWith => __$GenericInfoModelCopyWithImpl<_GenericInfoModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GenericInfoModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GenericInfoModel&&(identical(other.recipientId, recipientId) || other.recipientId == recipientId)&&(identical(other.genericText, genericText) || other.genericText == genericText));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,recipientId,genericText);

@override
String toString() {
  return 'GenericInfoModel(recipientId: $recipientId, genericText: $genericText)';
}


}

/// @nodoc
abstract mixin class _$GenericInfoModelCopyWith<$Res> implements $GenericInfoModelCopyWith<$Res> {
  factory _$GenericInfoModelCopyWith(_GenericInfoModel value, $Res Function(_GenericInfoModel) _then) = __$GenericInfoModelCopyWithImpl;
@override @useResult
$Res call({
 String recipientId, String genericText
});




}
/// @nodoc
class __$GenericInfoModelCopyWithImpl<$Res>
    implements _$GenericInfoModelCopyWith<$Res> {
  __$GenericInfoModelCopyWithImpl(this._self, this._then);

  final _GenericInfoModel _self;
  final $Res Function(_GenericInfoModel) _then;

/// Create a copy of GenericInfoModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? recipientId = null,Object? genericText = null,}) {
  return _then(_GenericInfoModel(
recipientId: null == recipientId ? _self.recipientId : recipientId // ignore: cast_nullable_to_non_nullable
as String,genericText: null == genericText ? _self.genericText : genericText // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
