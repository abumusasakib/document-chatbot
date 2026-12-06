// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'generic_info_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GenericInfoEntity {

 String get recipientId; String get genericText; List<SearchResultEntity> get citations; MarkdownStreamController? get streamController;
/// Create a copy of GenericInfoEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GenericInfoEntityCopyWith<GenericInfoEntity> get copyWith => _$GenericInfoEntityCopyWithImpl<GenericInfoEntity>(this as GenericInfoEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GenericInfoEntity&&(identical(other.recipientId, recipientId) || other.recipientId == recipientId)&&(identical(other.genericText, genericText) || other.genericText == genericText)&&const DeepCollectionEquality().equals(other.citations, citations)&&(identical(other.streamController, streamController) || other.streamController == streamController));
}


@override
int get hashCode => Object.hash(runtimeType,recipientId,genericText,const DeepCollectionEquality().hash(citations),streamController);

@override
String toString() {
  return 'GenericInfoEntity(recipientId: $recipientId, genericText: $genericText, citations: $citations, streamController: $streamController)';
}


}

/// @nodoc
abstract mixin class $GenericInfoEntityCopyWith<$Res>  {
  factory $GenericInfoEntityCopyWith(GenericInfoEntity value, $Res Function(GenericInfoEntity) _then) = _$GenericInfoEntityCopyWithImpl;
@useResult
$Res call({
 String recipientId, String genericText, List<SearchResultEntity> citations, MarkdownStreamController? streamController
});




}
/// @nodoc
class _$GenericInfoEntityCopyWithImpl<$Res>
    implements $GenericInfoEntityCopyWith<$Res> {
  _$GenericInfoEntityCopyWithImpl(this._self, this._then);

  final GenericInfoEntity _self;
  final $Res Function(GenericInfoEntity) _then;

/// Create a copy of GenericInfoEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? recipientId = null,Object? genericText = null,Object? citations = null,Object? streamController = freezed,}) {
  return _then(_self.copyWith(
recipientId: null == recipientId ? _self.recipientId : recipientId // ignore: cast_nullable_to_non_nullable
as String,genericText: null == genericText ? _self.genericText : genericText // ignore: cast_nullable_to_non_nullable
as String,citations: null == citations ? _self.citations : citations // ignore: cast_nullable_to_non_nullable
as List<SearchResultEntity>,streamController: freezed == streamController ? _self.streamController : streamController // ignore: cast_nullable_to_non_nullable
as MarkdownStreamController?,
  ));
}

}


/// Adds pattern-matching-related methods to [GenericInfoEntity].
extension GenericInfoEntityPatterns on GenericInfoEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GenericInfoEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GenericInfoEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GenericInfoEntity value)  $default,){
final _that = this;
switch (_that) {
case _GenericInfoEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GenericInfoEntity value)?  $default,){
final _that = this;
switch (_that) {
case _GenericInfoEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String recipientId,  String genericText,  List<SearchResultEntity> citations,  MarkdownStreamController? streamController)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GenericInfoEntity() when $default != null:
return $default(_that.recipientId,_that.genericText,_that.citations,_that.streamController);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String recipientId,  String genericText,  List<SearchResultEntity> citations,  MarkdownStreamController? streamController)  $default,) {final _that = this;
switch (_that) {
case _GenericInfoEntity():
return $default(_that.recipientId,_that.genericText,_that.citations,_that.streamController);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String recipientId,  String genericText,  List<SearchResultEntity> citations,  MarkdownStreamController? streamController)?  $default,) {final _that = this;
switch (_that) {
case _GenericInfoEntity() when $default != null:
return $default(_that.recipientId,_that.genericText,_that.citations,_that.streamController);case _:
  return null;

}
}

}

/// @nodoc


class _GenericInfoEntity implements GenericInfoEntity {
  const _GenericInfoEntity({required this.recipientId, required this.genericText, final  List<SearchResultEntity> citations = const <SearchResultEntity>[], this.streamController}): _citations = citations;
  

@override final  String recipientId;
@override final  String genericText;
 final  List<SearchResultEntity> _citations;
@override@JsonKey() List<SearchResultEntity> get citations {
  if (_citations is EqualUnmodifiableListView) return _citations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_citations);
}

@override final  MarkdownStreamController? streamController;

/// Create a copy of GenericInfoEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GenericInfoEntityCopyWith<_GenericInfoEntity> get copyWith => __$GenericInfoEntityCopyWithImpl<_GenericInfoEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GenericInfoEntity&&(identical(other.recipientId, recipientId) || other.recipientId == recipientId)&&(identical(other.genericText, genericText) || other.genericText == genericText)&&const DeepCollectionEquality().equals(other._citations, _citations)&&(identical(other.streamController, streamController) || other.streamController == streamController));
}


@override
int get hashCode => Object.hash(runtimeType,recipientId,genericText,const DeepCollectionEquality().hash(_citations),streamController);

@override
String toString() {
  return 'GenericInfoEntity(recipientId: $recipientId, genericText: $genericText, citations: $citations, streamController: $streamController)';
}


}

/// @nodoc
abstract mixin class _$GenericInfoEntityCopyWith<$Res> implements $GenericInfoEntityCopyWith<$Res> {
  factory _$GenericInfoEntityCopyWith(_GenericInfoEntity value, $Res Function(_GenericInfoEntity) _then) = __$GenericInfoEntityCopyWithImpl;
@override @useResult
$Res call({
 String recipientId, String genericText, List<SearchResultEntity> citations, MarkdownStreamController? streamController
});




}
/// @nodoc
class __$GenericInfoEntityCopyWithImpl<$Res>
    implements _$GenericInfoEntityCopyWith<$Res> {
  __$GenericInfoEntityCopyWithImpl(this._self, this._then);

  final _GenericInfoEntity _self;
  final $Res Function(_GenericInfoEntity) _then;

/// Create a copy of GenericInfoEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? recipientId = null,Object? genericText = null,Object? citations = null,Object? streamController = freezed,}) {
  return _then(_GenericInfoEntity(
recipientId: null == recipientId ? _self.recipientId : recipientId // ignore: cast_nullable_to_non_nullable
as String,genericText: null == genericText ? _self.genericText : genericText // ignore: cast_nullable_to_non_nullable
as String,citations: null == citations ? _self._citations : citations // ignore: cast_nullable_to_non_nullable
as List<SearchResultEntity>,streamController: freezed == streamController ? _self.streamController : streamController // ignore: cast_nullable_to_non_nullable
as MarkdownStreamController?,
  ));
}


}

// dart format on
