import 'package:freezed_annotation/freezed_annotation.dart';

part 'audio_to_text_response_entity.freezed.dart';

@freezed
abstract class AudioToTextResponseEntity with _$AudioToTextResponseEntity {
  const factory AudioToTextResponseEntity({
    required String text,
    required double processingTime,
    required String similarity,
    required String timeStamp,
  }) = _AudioToTextResponseEntity;
}
