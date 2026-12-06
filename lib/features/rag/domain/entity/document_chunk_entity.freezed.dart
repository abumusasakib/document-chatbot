// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'document_chunk_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DocumentChunkEntity {

 String get id; String get sourcePath; String get documentTitle; String get sectionHeader; String get content; int get chunkIndex; int get tokenEstimate; List<double>? get embedding;
/// Create a copy of DocumentChunkEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DocumentChunkEntityCopyWith<DocumentChunkEntity> get copyWith => _$DocumentChunkEntityCopyWithImpl<DocumentChunkEntity>(this as DocumentChunkEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DocumentChunkEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.sourcePath, sourcePath) || other.sourcePath == sourcePath)&&(identical(other.documentTitle, documentTitle) || other.documentTitle == documentTitle)&&(identical(other.sectionHeader, sectionHeader) || other.sectionHeader == sectionHeader)&&(identical(other.content, content) || other.content == content)&&(identical(other.chunkIndex, chunkIndex) || other.chunkIndex == chunkIndex)&&(identical(other.tokenEstimate, tokenEstimate) || other.tokenEstimate == tokenEstimate)&&const DeepCollectionEquality().equals(other.embedding, embedding));
}


@override
int get hashCode => Object.hash(runtimeType,id,sourcePath,documentTitle,sectionHeader,content,chunkIndex,tokenEstimate,const DeepCollectionEquality().hash(embedding));

@override
String toString() {
  return 'DocumentChunkEntity(id: $id, sourcePath: $sourcePath, documentTitle: $documentTitle, sectionHeader: $sectionHeader, content: $content, chunkIndex: $chunkIndex, tokenEstimate: $tokenEstimate, embedding: $embedding)';
}


}

/// @nodoc
abstract mixin class $DocumentChunkEntityCopyWith<$Res>  {
  factory $DocumentChunkEntityCopyWith(DocumentChunkEntity value, $Res Function(DocumentChunkEntity) _then) = _$DocumentChunkEntityCopyWithImpl;
@useResult
$Res call({
 String id, String sourcePath, String documentTitle, String sectionHeader, String content, int chunkIndex, int tokenEstimate, List<double>? embedding
});




}
/// @nodoc
class _$DocumentChunkEntityCopyWithImpl<$Res>
    implements $DocumentChunkEntityCopyWith<$Res> {
  _$DocumentChunkEntityCopyWithImpl(this._self, this._then);

  final DocumentChunkEntity _self;
  final $Res Function(DocumentChunkEntity) _then;

/// Create a copy of DocumentChunkEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? sourcePath = null,Object? documentTitle = null,Object? sectionHeader = null,Object? content = null,Object? chunkIndex = null,Object? tokenEstimate = null,Object? embedding = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,sourcePath: null == sourcePath ? _self.sourcePath : sourcePath // ignore: cast_nullable_to_non_nullable
as String,documentTitle: null == documentTitle ? _self.documentTitle : documentTitle // ignore: cast_nullable_to_non_nullable
as String,sectionHeader: null == sectionHeader ? _self.sectionHeader : sectionHeader // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,chunkIndex: null == chunkIndex ? _self.chunkIndex : chunkIndex // ignore: cast_nullable_to_non_nullable
as int,tokenEstimate: null == tokenEstimate ? _self.tokenEstimate : tokenEstimate // ignore: cast_nullable_to_non_nullable
as int,embedding: freezed == embedding ? _self.embedding : embedding // ignore: cast_nullable_to_non_nullable
as List<double>?,
  ));
}

}


/// Adds pattern-matching-related methods to [DocumentChunkEntity].
extension DocumentChunkEntityPatterns on DocumentChunkEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DocumentChunkEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DocumentChunkEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DocumentChunkEntity value)  $default,){
final _that = this;
switch (_that) {
case _DocumentChunkEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DocumentChunkEntity value)?  $default,){
final _that = this;
switch (_that) {
case _DocumentChunkEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String sourcePath,  String documentTitle,  String sectionHeader,  String content,  int chunkIndex,  int tokenEstimate,  List<double>? embedding)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DocumentChunkEntity() when $default != null:
return $default(_that.id,_that.sourcePath,_that.documentTitle,_that.sectionHeader,_that.content,_that.chunkIndex,_that.tokenEstimate,_that.embedding);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String sourcePath,  String documentTitle,  String sectionHeader,  String content,  int chunkIndex,  int tokenEstimate,  List<double>? embedding)  $default,) {final _that = this;
switch (_that) {
case _DocumentChunkEntity():
return $default(_that.id,_that.sourcePath,_that.documentTitle,_that.sectionHeader,_that.content,_that.chunkIndex,_that.tokenEstimate,_that.embedding);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String sourcePath,  String documentTitle,  String sectionHeader,  String content,  int chunkIndex,  int tokenEstimate,  List<double>? embedding)?  $default,) {final _that = this;
switch (_that) {
case _DocumentChunkEntity() when $default != null:
return $default(_that.id,_that.sourcePath,_that.documentTitle,_that.sectionHeader,_that.content,_that.chunkIndex,_that.tokenEstimate,_that.embedding);case _:
  return null;

}
}

}

/// @nodoc


class _DocumentChunkEntity implements DocumentChunkEntity {
  const _DocumentChunkEntity({required this.id, required this.sourcePath, required this.documentTitle, required this.sectionHeader, required this.content, required this.chunkIndex, required this.tokenEstimate, final  List<double>? embedding}): _embedding = embedding;
  

@override final  String id;
@override final  String sourcePath;
@override final  String documentTitle;
@override final  String sectionHeader;
@override final  String content;
@override final  int chunkIndex;
@override final  int tokenEstimate;
 final  List<double>? _embedding;
@override List<double>? get embedding {
  final value = _embedding;
  if (value == null) return null;
  if (_embedding is EqualUnmodifiableListView) return _embedding;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of DocumentChunkEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DocumentChunkEntityCopyWith<_DocumentChunkEntity> get copyWith => __$DocumentChunkEntityCopyWithImpl<_DocumentChunkEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DocumentChunkEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.sourcePath, sourcePath) || other.sourcePath == sourcePath)&&(identical(other.documentTitle, documentTitle) || other.documentTitle == documentTitle)&&(identical(other.sectionHeader, sectionHeader) || other.sectionHeader == sectionHeader)&&(identical(other.content, content) || other.content == content)&&(identical(other.chunkIndex, chunkIndex) || other.chunkIndex == chunkIndex)&&(identical(other.tokenEstimate, tokenEstimate) || other.tokenEstimate == tokenEstimate)&&const DeepCollectionEquality().equals(other._embedding, _embedding));
}


@override
int get hashCode => Object.hash(runtimeType,id,sourcePath,documentTitle,sectionHeader,content,chunkIndex,tokenEstimate,const DeepCollectionEquality().hash(_embedding));

@override
String toString() {
  return 'DocumentChunkEntity(id: $id, sourcePath: $sourcePath, documentTitle: $documentTitle, sectionHeader: $sectionHeader, content: $content, chunkIndex: $chunkIndex, tokenEstimate: $tokenEstimate, embedding: $embedding)';
}


}

/// @nodoc
abstract mixin class _$DocumentChunkEntityCopyWith<$Res> implements $DocumentChunkEntityCopyWith<$Res> {
  factory _$DocumentChunkEntityCopyWith(_DocumentChunkEntity value, $Res Function(_DocumentChunkEntity) _then) = __$DocumentChunkEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String sourcePath, String documentTitle, String sectionHeader, String content, int chunkIndex, int tokenEstimate, List<double>? embedding
});




}
/// @nodoc
class __$DocumentChunkEntityCopyWithImpl<$Res>
    implements _$DocumentChunkEntityCopyWith<$Res> {
  __$DocumentChunkEntityCopyWithImpl(this._self, this._then);

  final _DocumentChunkEntity _self;
  final $Res Function(_DocumentChunkEntity) _then;

/// Create a copy of DocumentChunkEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? sourcePath = null,Object? documentTitle = null,Object? sectionHeader = null,Object? content = null,Object? chunkIndex = null,Object? tokenEstimate = null,Object? embedding = freezed,}) {
  return _then(_DocumentChunkEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,sourcePath: null == sourcePath ? _self.sourcePath : sourcePath // ignore: cast_nullable_to_non_nullable
as String,documentTitle: null == documentTitle ? _self.documentTitle : documentTitle // ignore: cast_nullable_to_non_nullable
as String,sectionHeader: null == sectionHeader ? _self.sectionHeader : sectionHeader // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,chunkIndex: null == chunkIndex ? _self.chunkIndex : chunkIndex // ignore: cast_nullable_to_non_nullable
as int,tokenEstimate: null == tokenEstimate ? _self.tokenEstimate : tokenEstimate // ignore: cast_nullable_to_non_nullable
as int,embedding: freezed == embedding ? _self._embedding : embedding // ignore: cast_nullable_to_non_nullable
as List<double>?,
  ));
}


}

// dart format on
