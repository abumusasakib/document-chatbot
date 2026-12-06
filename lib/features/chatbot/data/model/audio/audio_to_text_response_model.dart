import 'package:freezed_annotation/freezed_annotation.dart';

part 'audio_to_text_response_model.freezed.dart';
part 'audio_to_text_response_model.g.dart';

@freezed
abstract class AudioToTextResponseModel with _$AudioToTextResponseModel {
  const factory AudioToTextResponseModel({
    required String textResponse,
    required double processingTimes,
    required String similarity,
    @Default('') String timestamp,
  }) = _AudioToTextResponseModel;

  factory AudioToTextResponseModel.fromJson(Map<String, dynamic> json) =>
      _$AudioToTextResponseModelFromJson(json);
}
