import 'package:chatbot/domain/entity/audio_entity.dart';
import 'package:dartz/dartz.dart';
import 'package:common/common.dart';
import 'package:document_chatbot/features/chatbot/domain/entity/audio/audio_to_text_response_entity.dart';

abstract class AudioToTextRepository {
  Future<Either<Failure, AudioToTextResponseEntity>> getAudioToText(
    AudioEntity audio,
  );
}
