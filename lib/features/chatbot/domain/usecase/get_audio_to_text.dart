import 'package:chatbot/domain/entity/audio_entity.dart';
import 'package:dartz/dartz.dart';
import 'package:common/common.dart';
import 'package:injectable/injectable.dart';
import 'package:document_chatbot/features/chatbot/domain/entity/audio/audio_to_text_response_entity.dart';
import 'package:document_chatbot/features/chatbot/domain/repository/audio_to_text_repository.dart';

@lazySingleton
class GetAudioToTextUC {
  final AudioToTextRepository _audioToTextRepository;

  const GetAudioToTextUC({required AudioToTextRepository audioToTextRepository})
    : _audioToTextRepository = audioToTextRepository;

  Future<Either<Failure, AudioToTextResponseEntity>> getAudioToText(
    AudioEntity audio,
  ) async {
    return await _audioToTextRepository.getAudioToText(audio);
  }
}
