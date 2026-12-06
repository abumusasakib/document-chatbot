// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chatbot_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ChatBotResponseModel {

 GenericInfoModel get genericInfoModel;
/// Create a copy of ChatBotResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatBotResponseModelCopyWith<ChatBotResponseModel> get copyWith => _$ChatBotResponseModelCopyWithImpl<ChatBotResponseModel>(this as ChatBotResponseModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatBotResponseModel&&(identical(other.genericInfoModel, genericInfoModel) || other.genericInfoModel == genericInfoModel));
}


@override
int get hashCode => Object.hash(runtimeType,genericInfoModel);

@override
String toString() {
  return 'ChatBotResponseModel(genericInfoModel: $genericInfoModel)';
}


}

/// @nodoc
abstract mixin class $ChatBotResponseModelCopyWith<$Res>  {
  factory $ChatBotResponseModelCopyWith(ChatBotResponseModel value, $Res Function(ChatBotResponseModel) _then) = _$ChatBotResponseModelCopyWithImpl;
@useResult
$Res call({
 GenericInfoModel genericInfoModel
});


$GenericInfoModelCopyWith<$Res> get genericInfoModel;

}
/// @nodoc
class _$ChatBotResponseModelCopyWithImpl<$Res>
    implements $ChatBotResponseModelCopyWith<$Res> {
  _$ChatBotResponseModelCopyWithImpl(this._self, this._then);

  final ChatBotResponseModel _self;
  final $Res Function(ChatBotResponseModel) _then;

/// Create a copy of ChatBotResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? genericInfoModel = null,}) {
  return _then(_self.copyWith(
genericInfoModel: null == genericInfoModel ? _self.genericInfoModel : genericInfoModel // ignore: cast_nullable_to_non_nullable
as GenericInfoModel,
  ));
}
/// Create a copy of ChatBotResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GenericInfoModelCopyWith<$Res> get genericInfoModel {
  
  return $GenericInfoModelCopyWith<$Res>(_self.genericInfoModel, (value) {
    return _then(_self.copyWith(genericInfoModel: value));
  });
}
}


/// Adds pattern-matching-related methods to [ChatBotResponseModel].
extension ChatBotResponseModelPatterns on ChatBotResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _ChatBotResponseModelfromGenericInfoModel value)?  fromGenericInfoModel,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChatBotResponseModelfromGenericInfoModel() when fromGenericInfoModel != null:
return fromGenericInfoModel(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _ChatBotResponseModelfromGenericInfoModel value)  fromGenericInfoModel,}){
final _that = this;
switch (_that) {
case _ChatBotResponseModelfromGenericInfoModel():
return fromGenericInfoModel(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _ChatBotResponseModelfromGenericInfoModel value)?  fromGenericInfoModel,}){
final _that = this;
switch (_that) {
case _ChatBotResponseModelfromGenericInfoModel() when fromGenericInfoModel != null:
return fromGenericInfoModel(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( GenericInfoModel genericInfoModel)?  fromGenericInfoModel,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChatBotResponseModelfromGenericInfoModel() when fromGenericInfoModel != null:
return fromGenericInfoModel(_that.genericInfoModel);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( GenericInfoModel genericInfoModel)  fromGenericInfoModel,}) {final _that = this;
switch (_that) {
case _ChatBotResponseModelfromGenericInfoModel():
return fromGenericInfoModel(_that.genericInfoModel);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( GenericInfoModel genericInfoModel)?  fromGenericInfoModel,}) {final _that = this;
switch (_that) {
case _ChatBotResponseModelfromGenericInfoModel() when fromGenericInfoModel != null:
return fromGenericInfoModel(_that.genericInfoModel);case _:
  return null;

}
}

}

/// @nodoc


class _ChatBotResponseModelfromGenericInfoModel extends ChatBotResponseModel {
  const _ChatBotResponseModelfromGenericInfoModel({required this.genericInfoModel}): super._();
  

@override final  GenericInfoModel genericInfoModel;

/// Create a copy of ChatBotResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatBotResponseModelfromGenericInfoModelCopyWith<_ChatBotResponseModelfromGenericInfoModel> get copyWith => __$ChatBotResponseModelfromGenericInfoModelCopyWithImpl<_ChatBotResponseModelfromGenericInfoModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatBotResponseModelfromGenericInfoModel&&(identical(other.genericInfoModel, genericInfoModel) || other.genericInfoModel == genericInfoModel));
}


@override
int get hashCode => Object.hash(runtimeType,genericInfoModel);

@override
String toString() {
  return 'ChatBotResponseModel.fromGenericInfoModel(genericInfoModel: $genericInfoModel)';
}


}

/// @nodoc
abstract mixin class _$ChatBotResponseModelfromGenericInfoModelCopyWith<$Res> implements $ChatBotResponseModelCopyWith<$Res> {
  factory _$ChatBotResponseModelfromGenericInfoModelCopyWith(_ChatBotResponseModelfromGenericInfoModel value, $Res Function(_ChatBotResponseModelfromGenericInfoModel) _then) = __$ChatBotResponseModelfromGenericInfoModelCopyWithImpl;
@override @useResult
$Res call({
 GenericInfoModel genericInfoModel
});


@override $GenericInfoModelCopyWith<$Res> get genericInfoModel;

}
/// @nodoc
class __$ChatBotResponseModelfromGenericInfoModelCopyWithImpl<$Res>
    implements _$ChatBotResponseModelfromGenericInfoModelCopyWith<$Res> {
  __$ChatBotResponseModelfromGenericInfoModelCopyWithImpl(this._self, this._then);

  final _ChatBotResponseModelfromGenericInfoModel _self;
  final $Res Function(_ChatBotResponseModelfromGenericInfoModel) _then;

/// Create a copy of ChatBotResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? genericInfoModel = null,}) {
  return _then(_ChatBotResponseModelfromGenericInfoModel(
genericInfoModel: null == genericInfoModel ? _self.genericInfoModel : genericInfoModel // ignore: cast_nullable_to_non_nullable
as GenericInfoModel,
  ));
}

/// Create a copy of ChatBotResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GenericInfoModelCopyWith<$Res> get genericInfoModel {
  
  return $GenericInfoModelCopyWith<$Res>(_self.genericInfoModel, (value) {
    return _then(_self.copyWith(genericInfoModel: value));
  });
}
}

// dart format on
