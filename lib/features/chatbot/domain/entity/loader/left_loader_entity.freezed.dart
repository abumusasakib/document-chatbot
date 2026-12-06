// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'left_loader_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LeftLoaderEntity {

 bool get isLoading;
/// Create a copy of LeftLoaderEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeftLoaderEntityCopyWith<LeftLoaderEntity> get copyWith => _$LeftLoaderEntityCopyWithImpl<LeftLoaderEntity>(this as LeftLoaderEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LeftLoaderEntity&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading);

@override
String toString() {
  return 'LeftLoaderEntity(isLoading: $isLoading)';
}


}

/// @nodoc
abstract mixin class $LeftLoaderEntityCopyWith<$Res>  {
  factory $LeftLoaderEntityCopyWith(LeftLoaderEntity value, $Res Function(LeftLoaderEntity) _then) = _$LeftLoaderEntityCopyWithImpl;
@useResult
$Res call({
 bool isLoading
});




}
/// @nodoc
class _$LeftLoaderEntityCopyWithImpl<$Res>
    implements $LeftLoaderEntityCopyWith<$Res> {
  _$LeftLoaderEntityCopyWithImpl(this._self, this._then);

  final LeftLoaderEntity _self;
  final $Res Function(LeftLoaderEntity) _then;

/// Create a copy of LeftLoaderEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [LeftLoaderEntity].
extension LeftLoaderEntityPatterns on LeftLoaderEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LeftLoaderEntity value)?  $default,{TResult Function( RightLoaderEntity value)?  right,TResult Function( LoaderEntity value)?  loader,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LeftLoaderEntity() when $default != null:
return $default(_that);case RightLoaderEntity() when right != null:
return right(_that);case LoaderEntity() when loader != null:
return loader(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LeftLoaderEntity value)  $default,{required TResult Function( RightLoaderEntity value)  right,required TResult Function( LoaderEntity value)  loader,}){
final _that = this;
switch (_that) {
case _LeftLoaderEntity():
return $default(_that);case RightLoaderEntity():
return right(_that);case LoaderEntity():
return loader(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LeftLoaderEntity value)?  $default,{TResult? Function( RightLoaderEntity value)?  right,TResult? Function( LoaderEntity value)?  loader,}){
final _that = this;
switch (_that) {
case _LeftLoaderEntity() when $default != null:
return $default(_that);case RightLoaderEntity() when right != null:
return right(_that);case LoaderEntity() when loader != null:
return loader(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading)?  $default,{TResult Function( bool isLoading)?  right,TResult Function( bool isLoading)?  loader,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LeftLoaderEntity() when $default != null:
return $default(_that.isLoading);case RightLoaderEntity() when right != null:
return right(_that.isLoading);case LoaderEntity() when loader != null:
return loader(_that.isLoading);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading)  $default,{required TResult Function( bool isLoading)  right,required TResult Function( bool isLoading)  loader,}) {final _that = this;
switch (_that) {
case _LeftLoaderEntity():
return $default(_that.isLoading);case RightLoaderEntity():
return right(_that.isLoading);case LoaderEntity():
return loader(_that.isLoading);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading)?  $default,{TResult? Function( bool isLoading)?  right,TResult? Function( bool isLoading)?  loader,}) {final _that = this;
switch (_that) {
case _LeftLoaderEntity() when $default != null:
return $default(_that.isLoading);case RightLoaderEntity() when right != null:
return right(_that.isLoading);case LoaderEntity() when loader != null:
return loader(_that.isLoading);case _:
  return null;

}
}

}

/// @nodoc


class _LeftLoaderEntity implements LeftLoaderEntity {
  const _LeftLoaderEntity({required this.isLoading});
  

@override final  bool isLoading;

/// Create a copy of LeftLoaderEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LeftLoaderEntityCopyWith<_LeftLoaderEntity> get copyWith => __$LeftLoaderEntityCopyWithImpl<_LeftLoaderEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LeftLoaderEntity&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading);

@override
String toString() {
  return 'LeftLoaderEntity(isLoading: $isLoading)';
}


}

/// @nodoc
abstract mixin class _$LeftLoaderEntityCopyWith<$Res> implements $LeftLoaderEntityCopyWith<$Res> {
  factory _$LeftLoaderEntityCopyWith(_LeftLoaderEntity value, $Res Function(_LeftLoaderEntity) _then) = __$LeftLoaderEntityCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading
});




}
/// @nodoc
class __$LeftLoaderEntityCopyWithImpl<$Res>
    implements _$LeftLoaderEntityCopyWith<$Res> {
  __$LeftLoaderEntityCopyWithImpl(this._self, this._then);

  final _LeftLoaderEntity _self;
  final $Res Function(_LeftLoaderEntity) _then;

/// Create a copy of LeftLoaderEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,}) {
  return _then(_LeftLoaderEntity(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class RightLoaderEntity implements LeftLoaderEntity {
  const RightLoaderEntity({required this.isLoading});
  

@override final  bool isLoading;

/// Create a copy of LeftLoaderEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RightLoaderEntityCopyWith<RightLoaderEntity> get copyWith => _$RightLoaderEntityCopyWithImpl<RightLoaderEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RightLoaderEntity&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading);

@override
String toString() {
  return 'LeftLoaderEntity.right(isLoading: $isLoading)';
}


}

/// @nodoc
abstract mixin class $RightLoaderEntityCopyWith<$Res> implements $LeftLoaderEntityCopyWith<$Res> {
  factory $RightLoaderEntityCopyWith(RightLoaderEntity value, $Res Function(RightLoaderEntity) _then) = _$RightLoaderEntityCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading
});




}
/// @nodoc
class _$RightLoaderEntityCopyWithImpl<$Res>
    implements $RightLoaderEntityCopyWith<$Res> {
  _$RightLoaderEntityCopyWithImpl(this._self, this._then);

  final RightLoaderEntity _self;
  final $Res Function(RightLoaderEntity) _then;

/// Create a copy of LeftLoaderEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,}) {
  return _then(RightLoaderEntity(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class LoaderEntity implements LeftLoaderEntity {
  const LoaderEntity({required this.isLoading});
  

@override final  bool isLoading;

/// Create a copy of LeftLoaderEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoaderEntityCopyWith<LoaderEntity> get copyWith => _$LoaderEntityCopyWithImpl<LoaderEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoaderEntity&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading);

@override
String toString() {
  return 'LeftLoaderEntity.loader(isLoading: $isLoading)';
}


}

/// @nodoc
abstract mixin class $LoaderEntityCopyWith<$Res> implements $LeftLoaderEntityCopyWith<$Res> {
  factory $LoaderEntityCopyWith(LoaderEntity value, $Res Function(LoaderEntity) _then) = _$LoaderEntityCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading
});




}
/// @nodoc
class _$LoaderEntityCopyWithImpl<$Res>
    implements $LoaderEntityCopyWith<$Res> {
  _$LoaderEntityCopyWithImpl(this._self, this._then);

  final LoaderEntity _self;
  final $Res Function(LoaderEntity) _then;

/// Create a copy of LeftLoaderEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,}) {
  return _then(LoaderEntity(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
