import 'package:chatbot/data/mapper_impl/audio_mapper_impl.dart';
import 'package:chatbot/domain/mapper/audio_mapper.dart';
import 'package:injectable/injectable.dart';
import 'package:document_chatbot/features/chatbot/data/datasource/mapper_impl/audio_to_text_mapper_impl.dart';
import 'package:document_chatbot/features/chatbot/mapper/audio/audio_to_text_mapper.dart';

@module
abstract class ChatbotSupportModule {
  @lazySingleton
  AudioMapper get audioMapper => AudioMapperImpl();

  @lazySingleton
  AudioToTextMapper get audioToTextMapper => AudioToTextMapperImpl();
}
