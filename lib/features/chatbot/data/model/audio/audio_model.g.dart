// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audio_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AudioModel _$AudioModelFromJson(Map<String, dynamic> json) => _AudioModel(
  names: json['names'] as String,
  locations: json['locations'] as String,
  dateCreateds: (json['dateCreateds'] as num).toInt(),
  fileSizes: (json['fileSizes'] as num).toInt(),
  durations: (json['durations'] as num).toInt(),
);

Map<String, dynamic> _$AudioModelToJson(_AudioModel instance) =>
    <String, dynamic>{
      'names': instance.names,
      'locations': instance.locations,
      'dateCreateds': instance.dateCreateds,
      'fileSizes': instance.fileSizes,
      'durations': instance.durations,
    };
