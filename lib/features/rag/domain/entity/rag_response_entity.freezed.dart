// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'rag_response_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RagResponseEntity {

 String get answer; List<SearchResultEntity> get citations;
/// Create a copy of RagResponseEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RagResponseEntityCopyWith<RagResponseEntity> get copyWith => _$RagResponseEntityCopyWithImpl<RagResponseEntity>(this as RagResponseEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RagResponseEntity&&(identical(other.answer, answer) || other.answer == answer)&&const DeepCollectionEquality().equals(other.citations, citations));
}


@override
int get hashCode => Object.hash(runtimeType,answer,const DeepCollectionEquality().hash(citations));

@override
String toString() {
  return 'RagResponseEntity(answer: $answer, citations: $citations)';
}


}

/// @nodoc
abstract mixin class $RagResponseEntityCopyWith<$Res>  {
  factory $RagResponseEntityCopyWith(RagResponseEntity value, $Res Function(RagResponseEntity) _then) = _$RagResponseEntityCopyWithImpl;
@useResult
$Res call({
 String answer, List<SearchResultEntity> citations
});




}
/// @nodoc
class _$RagResponseEntityCopyWithImpl<$Res>
    implements $RagResponseEntityCopyWith<$Res> {
  _$RagResponseEntityCopyWithImpl(this._self, this._then);

  final RagResponseEntity _self;
  final $Res Function(RagResponseEntity) _then;

/// Create a copy of RagResponseEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? answer = null,Object? citations = null,}) {
  return _then(_self.copyWith(
answer: null == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as String,citations: null == citations ? _self.citations : citations // ignore: cast_nullable_to_non_nullable
as List<SearchResultEntity>,
  ));
}

}


/// Adds pattern-matching-related methods to [RagResponseEntity].
extension RagResponseEntityPatterns on RagResponseEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RagResponseEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RagResponseEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RagResponseEntity value)  $default,){
final _that = this;
switch (_that) {
case _RagResponseEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RagResponseEntity value)?  $default,){
final _that = this;
switch (_that) {
case _RagResponseEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String answer,  List<SearchResultEntity> citations)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RagResponseEntity() when $default != null:
return $default(_that.answer,_that.citations);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String answer,  List<SearchResultEntity> citations)  $default,) {final _that = this;
switch (_that) {
case _RagResponseEntity():
return $default(_that.answer,_that.citations);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String answer,  List<SearchResultEntity> citations)?  $default,) {final _that = this;
switch (_that) {
case _RagResponseEntity() when $default != null:
return $default(_that.answer,_that.citations);case _:
  return null;

}
}

}

/// @nodoc


class _RagResponseEntity implements RagResponseEntity {
  const _RagResponseEntity({required this.answer, required final  List<SearchResultEntity> citations}): _citations = citations;
  

@override final  String answer;
 final  List<SearchResultEntity> _citations;
@override List<SearchResultEntity> get citations {
  if (_citations is EqualUnmodifiableListView) return _citations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_citations);
}


/// Create a copy of RagResponseEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RagResponseEntityCopyWith<_RagResponseEntity> get copyWith => __$RagResponseEntityCopyWithImpl<_RagResponseEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RagResponseEntity&&(identical(other.answer, answer) || other.answer == answer)&&const DeepCollectionEquality().equals(other._citations, _citations));
}


@override
int get hashCode => Object.hash(runtimeType,answer,const DeepCollectionEquality().hash(_citations));

@override
String toString() {
  return 'RagResponseEntity(answer: $answer, citations: $citations)';
}


}

/// @nodoc
abstract mixin class _$RagResponseEntityCopyWith<$Res> implements $RagResponseEntityCopyWith<$Res> {
  factory _$RagResponseEntityCopyWith(_RagResponseEntity value, $Res Function(_RagResponseEntity) _then) = __$RagResponseEntityCopyWithImpl;
@override @useResult
$Res call({
 String answer, List<SearchResultEntity> citations
});




}
/// @nodoc
class __$RagResponseEntityCopyWithImpl<$Res>
    implements _$RagResponseEntityCopyWith<$Res> {
  __$RagResponseEntityCopyWithImpl(this._self, this._then);

  final _RagResponseEntity _self;
  final $Res Function(_RagResponseEntity) _then;

/// Create a copy of RagResponseEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? answer = null,Object? citations = null,}) {
  return _then(_RagResponseEntity(
answer: null == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as String,citations: null == citations ? _self._citations : citations // ignore: cast_nullable_to_non_nullable
as List<SearchResultEntity>,
  ));
}


}

/// @nodoc
mixin _$SearchResultEntity {

 DocumentChunkEntity get chunk; double get score;
/// Create a copy of SearchResultEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchResultEntityCopyWith<SearchResultEntity> get copyWith => _$SearchResultEntityCopyWithImpl<SearchResultEntity>(this as SearchResultEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchResultEntity&&(identical(other.chunk, chunk) || other.chunk == chunk)&&(identical(other.score, score) || other.score == score));
}


@override
int get hashCode => Object.hash(runtimeType,chunk,score);

@override
String toString() {
  return 'SearchResultEntity(chunk: $chunk, score: $score)';
}


}

/// @nodoc
abstract mixin class $SearchResultEntityCopyWith<$Res>  {
  factory $SearchResultEntityCopyWith(SearchResultEntity value, $Res Function(SearchResultEntity) _then) = _$SearchResultEntityCopyWithImpl;
@useResult
$Res call({
 DocumentChunkEntity chunk, double score
});


$DocumentChunkEntityCopyWith<$Res> get chunk;

}
/// @nodoc
class _$SearchResultEntityCopyWithImpl<$Res>
    implements $SearchResultEntityCopyWith<$Res> {
  _$SearchResultEntityCopyWithImpl(this._self, this._then);

  final SearchResultEntity _self;
  final $Res Function(SearchResultEntity) _then;

/// Create a copy of SearchResultEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? chunk = null,Object? score = null,}) {
  return _then(_self.copyWith(
chunk: null == chunk ? _self.chunk : chunk // ignore: cast_nullable_to_non_nullable
as DocumentChunkEntity,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double,
  ));
}
/// Create a copy of SearchResultEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DocumentChunkEntityCopyWith<$Res> get chunk {
  
  return $DocumentChunkEntityCopyWith<$Res>(_self.chunk, (value) {
    return _then(_self.copyWith(chunk: value));
  });
}
}


/// Adds pattern-matching-related methods to [SearchResultEntity].
extension SearchResultEntityPatterns on SearchResultEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SearchResultEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SearchResultEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SearchResultEntity value)  $default,){
final _that = this;
switch (_that) {
case _SearchResultEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SearchResultEntity value)?  $default,){
final _that = this;
switch (_that) {
case _SearchResultEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DocumentChunkEntity chunk,  double score)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SearchResultEntity() when $default != null:
return $default(_that.chunk,_that.score);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DocumentChunkEntity chunk,  double score)  $default,) {final _that = this;
switch (_that) {
case _SearchResultEntity():
return $default(_that.chunk,_that.score);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DocumentChunkEntity chunk,  double score)?  $default,) {final _that = this;
switch (_that) {
case _SearchResultEntity() when $default != null:
return $default(_that.chunk,_that.score);case _:
  return null;

}
}

}

/// @nodoc


class _SearchResultEntity implements SearchResultEntity {
  const _SearchResultEntity({required this.chunk, required this.score});
  

@override final  DocumentChunkEntity chunk;
@override final  double score;

/// Create a copy of SearchResultEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchResultEntityCopyWith<_SearchResultEntity> get copyWith => __$SearchResultEntityCopyWithImpl<_SearchResultEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchResultEntity&&(identical(other.chunk, chunk) || other.chunk == chunk)&&(identical(other.score, score) || other.score == score));
}


@override
int get hashCode => Object.hash(runtimeType,chunk,score);

@override
String toString() {
  return 'SearchResultEntity(chunk: $chunk, score: $score)';
}


}

/// @nodoc
abstract mixin class _$SearchResultEntityCopyWith<$Res> implements $SearchResultEntityCopyWith<$Res> {
  factory _$SearchResultEntityCopyWith(_SearchResultEntity value, $Res Function(_SearchResultEntity) _then) = __$SearchResultEntityCopyWithImpl;
@override @useResult
$Res call({
 DocumentChunkEntity chunk, double score
});


@override $DocumentChunkEntityCopyWith<$Res> get chunk;

}
/// @nodoc
class __$SearchResultEntityCopyWithImpl<$Res>
    implements _$SearchResultEntityCopyWith<$Res> {
  __$SearchResultEntityCopyWithImpl(this._self, this._then);

  final _SearchResultEntity _self;
  final $Res Function(_SearchResultEntity) _then;

/// Create a copy of SearchResultEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? chunk = null,Object? score = null,}) {
  return _then(_SearchResultEntity(
chunk: null == chunk ? _self.chunk : chunk // ignore: cast_nullable_to_non_nullable
as DocumentChunkEntity,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

/// Create a copy of SearchResultEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DocumentChunkEntityCopyWith<$Res> get chunk {
  
  return $DocumentChunkEntityCopyWith<$Res>(_self.chunk, (value) {
    return _then(_self.copyWith(chunk: value));
  });
}
}

// dart format on
