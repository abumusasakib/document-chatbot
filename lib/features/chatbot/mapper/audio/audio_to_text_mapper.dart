import 'package:document_chatbot/features/chatbot/data/model/audio/audio_to_text_response_model.dart';
import 'package:document_chatbot/features/chatbot/domain/entity/audio/audio_to_text_response_entity.dart';

abstract class AudioToTextMapper {
  AudioToTextResponseEntity fromModel(
    AudioToTextResponseModel audioToTextResponse,
  );
}
