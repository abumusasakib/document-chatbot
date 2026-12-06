import 'package:injectable/injectable.dart';
import 'package:document_chatbot/features/chatbot/data/datasource/local/chatbot_local_datasource.dart';
import 'package:document_chatbot/features/rag/data/datasource/local/vector_local_datasource.dart';
import 'package:document_chatbot/features/rag/data/datasource/local/vector_local_datasource_impl.dart';
import 'package:document_chatbot/features/rag/data/services/embedding_gemma_service.dart';
import 'package:document_chatbot/features/rag/data/services/llamacpp_generation_service.dart';
import 'package:document_chatbot/features/rag/domain/repository/rag_repository.dart';
import 'package:document_chatbot/features/rag/domain/services/i_embedding_service.dart';
import 'package:document_chatbot/features/rag/domain/services/i_llm_generation_service.dart';
import 'package:document_chatbot/features/rag/domain/services/query_intent_classifier.dart';
import 'package:document_chatbot/features/rag/domain/usecase/answer_rag_query_usecase.dart';

@module
abstract class RagModule {
  @lazySingleton
  VectorLocalDataSource get vectorLocalDataSource =>
      VectorLocalDataSourceImpl(dimension: 256);

  @lazySingleton
  IEmbeddingService get embeddingService =>
      EmbeddingGemmaService(dimension: 256);

  @lazySingleton
  QueryIntentClassifier queryIntentClassifier(
    IEmbeddingService embeddingService,
  ) =>
      QueryIntentClassifier(
        embeddingService: embeddingService,
      );

  @lazySingleton
  ILlmGenerationService llmGenerationService(
    ChatBotLocalDataSource chatBotLocalDataSource,
  ) =>
      LlamaCppGenerationService(
        chatBotLocalDataSource: chatBotLocalDataSource,
      );

  @lazySingleton
  AnswerRagQueryUseCase answerRagQueryUseCase(
    IEmbeddingService embeddingService,
    RagRepository ragRepository,
    ILlmGenerationService llmGenerationService,
    QueryIntentClassifier queryIntentClassifier,
  ) =>
      AnswerRagQueryUseCase(
        embeddingService: embeddingService,
        ragRepository: ragRepository,
        llmGenerationService: llmGenerationService,
        intentClassifier: queryIntentClassifier,
      );
}
