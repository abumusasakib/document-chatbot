import 'package:document_chatbot/features/chatbot/data/datasource/local/chatbot_local_datasource.dart';
import 'package:document_chatbot/features/rag/domain/services/i_llm_generation_service.dart';

class LlamaCppGenerationService implements ILlmGenerationService {
  final ChatBotLocalDataSource chatBotLocalDataSource;

  LlamaCppGenerationService({
    required this.chatBotLocalDataSource,
  });

  @override
  bool get isModelReady => chatBotLocalDataSource.isInitialized;

  @override
  Future<String> generate(String prompt, {String? systemInstruction}) {
    return chatBotLocalDataSource.generateResponse(prompt);
  }

  @override
  Stream<String> generateStream(String prompt, {String? systemInstruction}) {
    return chatBotLocalDataSource.generateResponseStream(prompt);
  }
}
