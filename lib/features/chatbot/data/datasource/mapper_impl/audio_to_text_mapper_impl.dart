import 'package:document_chatbot/features/chatbot/data/model/audio/audio_to_text_response_model.dart';
import 'package:document_chatbot/features/chatbot/domain/entity/audio/audio_to_text_response_entity.dart';
import 'package:document_chatbot/features/chatbot/mapper/audio/audio_to_text_mapper.dart';
import 'package:document_chatbot/features/common/extensions/date_formate_extension.dart';

class AudioToTextMapperImpl extends AudioToTextMapper {
  AudioToTextMapperImpl() : super();

  @override
  AudioToTextResponseEntity fromModel(
    AudioToTextResponseModel audioToTextResponse,
  ) {
    final audioToTextResponseEntity = AudioToTextResponseEntity(
      text: audioToTextResponse.textResponse,
      processingTime: audioToTextResponse.processingTimes,
      similarity: audioToTextResponse.similarity,
      timeStamp: audioToTextResponse.timestamp.isNotEmpty
          ? audioToTextResponse.timestamp
          : formatYMD(DateTime.now()),
    );
    return audioToTextResponseEntity;
  }
}
