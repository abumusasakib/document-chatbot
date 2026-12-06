import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:common/common.dart';
import 'package:document_chatbot/core_2/data/repository/repository.dart';
import 'package:document_chatbot/features/chatbot/data/datasource/local/chatbot_local_datasource.dart';
import 'package:document_chatbot/features/chatbot/domain/entity/common/chatbot_request_entity.dart';
import 'package:document_chatbot/features/chatbot/domain/entity/common/chatbot_response_entity.dart';
import 'package:document_chatbot/features/chatbot/domain/entity/generic/generic_info_entity.dart';
import 'package:document_chatbot/features/chatbot/domain/repository/chatbot_repository.dart';
import 'package:document_chatbot/core/http_client/api_config.dart';
import 'package:document_chatbot/core/constant/app_constants.dart';
import 'package:document_chatbot/features/chatbot/data/datasource/remote/model_download_remote_datasource.dart';
import 'package:document_chatbot/features/chatbot/core/util/chatbot_utility.dart';
import 'package:injectable/injectable.dart';
import 'package:document_chatbot/features/rag/data/services/rag_coordinator.dart';
import 'package:path_provider/path_provider.dart';

/// Document RAG ChatBotRepository that grounds responses in the on-device zvec vector database
/// and EmbeddingGemma embeddings, while adhering to chatbot-mobile Clean Architecture.
@LazySingleton(as: ChatBotRepository)
class DocumentRagChatBotRepositoryImpl extends Repository implements ChatBotRepository {
  final ChatBotLocalDataSource chatBotLocalDataSource;
  final ModelDownloadRemoteDataSource modelDownloadRemoteDataSource;
  final APIConfig apiConfig;
  final RagCoordinator ragCoordinator;

  DocumentRagChatBotRepositoryImpl({
    required this.chatBotLocalDataSource,
    required this.modelDownloadRemoteDataSource,
    required this.apiConfig,
    required this.ragCoordinator,
  });

  Future<void> _ensureInitialized() async {
    await ragCoordinator.initialize();

    final docDir = await getApplicationDocumentsDirectory();
    final modelFile = File('${docDir.path}/models/${AppConstants.defaultModelFileName}');

    // Download LLM model if not present
    if (!await modelFile.exists()) {
      await modelFile.parent.create(recursive: true);
      try {
        await modelDownloadRemoteDataSource.downloadFile(
          apiConfig.llmModelUrl,
          modelFile,
          message: 'Downloading Llama LLM Model...',
        );
      } catch (e) {
        if (await modelFile.exists()) {
          await modelFile.delete();
        }
        // If download fails, continue with fallback synthesis without crashing
      }
    }

    if (await modelFile.exists() && !chatBotLocalDataSource.isInitialized) {
      await chatBotLocalDataSource.initializeModel(modelFile.path);
    }
  }

  @override
  Stream<String> getChatBotResponseStream(
    ChatBotRequestEntity chatBotRequestEntity,
  ) {
    return Repository.streamCatcher(() async* {
      await _ensureInitialized();
      final ragResponse = await ragCoordinator.answerQuestion(chatBotRequestEntity.message);
      
      // Stream tokens progressively
      final answer = ragResponse.answer;
      final words = answer.split(' ');
      for (int i = 0; i < words.length; i++) {
        yield '${words[i]}${i == words.length - 1 ? "" : " "}';
        await Future.delayed(const Duration(milliseconds: 25));
      }
    });
  }

  @override
  Future<Either<Failure, ChatBotResponseEntity>> getChatBotResponse(
    ChatBotRequestEntity chatBotRequestEntity,
  ) async {
    return Repository.catcher(() async {
      await _ensureInitialized();
      final ragResponse = await ragCoordinator.answerQuestion(chatBotRequestEntity.message);
      
      return Right(
        ChatBotResponseEntity.fromGenericInfoEntity(
          genericInfoEntity: GenericInfoEntity(
            recipientId: generateRecipientId(),
            genericText: ragResponse.answer,
            citations: ragResponse.citations,
          ),
        ),
      );
    });
  }
}
