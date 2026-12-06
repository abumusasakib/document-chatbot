// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audio_to_text_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AudioToTextResponseModel _$AudioToTextResponseModelFromJson(
  Map<String, dynamic> json,
) => _AudioToTextResponseModel(
  textResponse: json['textResponse'] as String,
  processingTimes: (json['processingTimes'] as num).toDouble(),
  similarity: json['similarity'] as String,
  timestamp: json['timestamp'] as String? ?? '',
);

Map<String, dynamic> _$AudioToTextResponseModelToJson(
  _AudioToTextResponseModel instance,
) => <String, dynamic>{
  'textResponse': instance.textResponse,
  'processingTimes': instance.processingTimes,
  'similarity': instance.similarity,
  'timestamp': instance.timestamp,
};
