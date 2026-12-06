// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'document_chunk_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DocumentChunkModel {

 String get id; String get sourcePath; String get documentTitle; String get sectionHeader; String get content; int get chunkIndex; int get tokenEstimate; List<double>? get embedding;
/// Create a copy of DocumentChunkModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DocumentChunkModelCopyWith<DocumentChunkModel> get copyWith => _$DocumentChunkModelCopyWithImpl<DocumentChunkModel>(this as DocumentChunkModel, _$identity);

  /// Serializes this DocumentChunkModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DocumentChunkModel&&(identical(other.id, id) || other.id == id)&&(identical(other.sourcePath, sourcePath) || other.sourcePath == sourcePath)&&(identical(other.documentTitle, documentTitle) || other.documentTitle == documentTitle)&&(identical(other.sectionHeader, sectionHeader) || other.sectionHeader == sectionHeader)&&(identical(other.content, content) || other.content == content)&&(identical(other.chunkIndex, chunkIndex) || other.chunkIndex == chunkIndex)&&(identical(other.tokenEstimate, tokenEstimate) || other.tokenEstimate == tokenEstimate)&&const DeepCollectionEquality().equals(other.embedding, embedding));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,sourcePath,documentTitle,sectionHeader,content,chunkIndex,tokenEstimate,const DeepCollectionEquality().hash(embedding));

@override
String toString() {
  return 'DocumentChunkModel(id: $id, sourcePath: $sourcePath, documentTitle: $documentTitle, sectionHeader: $sectionHeader, content: $content, chunkIndex: $chunkIndex, tokenEstimate: $tokenEstimate, embedding: $embedding)';
}


}

/// @nodoc
abstract mixin class $DocumentChunkModelCopyWith<$Res>  {
  factory $DocumentChunkModelCopyWith(DocumentChunkModel value, $Res Function(DocumentChunkModel) _then) = _$DocumentChunkModelCopyWithImpl;
@useResult
$Res call({
 String id, String sourcePath, String documentTitle, String sectionHeader, String content, int chunkIndex, int tokenEstimate, List<double>? embedding
});




}
/// @nodoc
class _$DocumentChunkModelCopyWithImpl<$Res>
    implements $DocumentChunkModelCopyWith<$Res> {
  _$DocumentChunkModelCopyWithImpl(this._self, this._then);

  final DocumentChunkModel _self;
  final $Res Function(DocumentChunkModel) _then;

/// Create a copy of DocumentChunkModel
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


/// Adds pattern-matching-related methods to [DocumentChunkModel].
extension DocumentChunkModelPatterns on DocumentChunkModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DocumentChunkModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DocumentChunkModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DocumentChunkModel value)  $default,){
final _that = this;
switch (_that) {
case _DocumentChunkModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DocumentChunkModel value)?  $default,){
final _that = this;
switch (_that) {
case _DocumentChunkModel() when $default != null:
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
case _DocumentChunkModel() when $default != null:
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
case _DocumentChunkModel():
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
case _DocumentChunkModel() when $default != null:
return $default(_that.id,_that.sourcePath,_that.documentTitle,_that.sectionHeader,_that.content,_that.chunkIndex,_that.tokenEstimate,_that.embedding);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DocumentChunkModel extends DocumentChunkModel {
  const _DocumentChunkModel({required this.id, this.sourcePath = '', this.documentTitle = '', this.sectionHeader = '', this.content = '', this.chunkIndex = 0, this.tokenEstimate = 0, final  List<double>? embedding}): _embedding = embedding,super._();
  factory _DocumentChunkModel.fromJson(Map<String, dynamic> json) => _$DocumentChunkModelFromJson(json);

@override final  String id;
@override@JsonKey() final  String sourcePath;
@override@JsonKey() final  String documentTitle;
@override@JsonKey() final  String sectionHeader;
@override@JsonKey() final  String content;
@override@JsonKey() final  int chunkIndex;
@override@JsonKey() final  int tokenEstimate;
 final  List<double>? _embedding;
@override List<double>? get embedding {
  final value = _embedding;
  if (value == null) return null;
  if (_embedding is EqualUnmodifiableListView) return _embedding;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of DocumentChunkModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DocumentChunkModelCopyWith<_DocumentChunkModel> get copyWith => __$DocumentChunkModelCopyWithImpl<_DocumentChunkModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DocumentChunkModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DocumentChunkModel&&(identical(other.id, id) || other.id == id)&&(identical(other.sourcePath, sourcePath) || other.sourcePath == sourcePath)&&(identical(other.documentTitle, documentTitle) || other.documentTitle == documentTitle)&&(identical(other.sectionHeader, sectionHeader) || other.sectionHeader == sectionHeader)&&(identical(other.content, content) || other.content == content)&&(identical(other.chunkIndex, chunkIndex) || other.chunkIndex == chunkIndex)&&(identical(other.tokenEstimate, tokenEstimate) || other.tokenEstimate == tokenEstimate)&&const DeepCollectionEquality().equals(other._embedding, _embedding));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,sourcePath,documentTitle,sectionHeader,content,chunkIndex,tokenEstimate,const DeepCollectionEquality().hash(_embedding));

@override
String toString() {
  return 'DocumentChunkModel(id: $id, sourcePath: $sourcePath, documentTitle: $documentTitle, sectionHeader: $sectionHeader, content: $content, chunkIndex: $chunkIndex, tokenEstimate: $tokenEstimate, embedding: $embedding)';
}


}

/// @nodoc
abstract mixin class _$DocumentChunkModelCopyWith<$Res> implements $DocumentChunkModelCopyWith<$Res> {
  factory _$DocumentChunkModelCopyWith(_DocumentChunkModel value, $Res Function(_DocumentChunkModel) _then) = __$DocumentChunkModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String sourcePath, String documentTitle, String sectionHeader, String content, int chunkIndex, int tokenEstimate, List<double>? embedding
});




}
/// @nodoc
class __$DocumentChunkModelCopyWithImpl<$Res>
    implements _$DocumentChunkModelCopyWith<$Res> {
  __$DocumentChunkModelCopyWithImpl(this._self, this._then);

  final _DocumentChunkModel _self;
  final $Res Function(_DocumentChunkModel) _then;

/// Create a copy of DocumentChunkModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? sourcePath = null,Object? documentTitle = null,Object? sectionHeader = null,Object? content = null,Object? chunkIndex = null,Object? tokenEstimate = null,Object? embedding = freezed,}) {
  return _then(_DocumentChunkModel(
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
