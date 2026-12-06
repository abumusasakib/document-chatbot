import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:common/common.dart';
import 'package:document_chatbot/core_2/data/repository/repository.dart';
import 'package:path_provider/path_provider.dart';
import 'package:document_chatbot/features/chatbot/data/datasource/local/chatbot_local_datasource.dart';
import 'package:document_chatbot/features/chatbot/domain/entity/common/chatbot_request_entity.dart';
import 'package:document_chatbot/features/chatbot/domain/entity/common/chatbot_response_entity.dart';
import 'package:document_chatbot/features/chatbot/domain/repository/chatbot_repository.dart';
import 'package:document_chatbot/core/http_client/api_config.dart';
import 'package:document_chatbot/core/constant/app_constants.dart';
import 'package:document_chatbot/features/chatbot/data/mapper/chatbot_response_mapper.dart';
import 'package:document_chatbot/features/chatbot/data/model/common/chatbot_response_model.dart';
import 'package:document_chatbot/features/chatbot/data/model/generic/generic_info_model.dart';
import 'package:document_chatbot/features/chatbot/data/datasource/remote/model_download_remote_datasource.dart';
import 'package:document_chatbot/features/chatbot/core/util/chatbot_utility.dart';

class ChatBotRepositoryImpl extends Repository implements ChatBotRepository {
  final ChatBotLocalDataSource chatBotLocalDataSource;
  final ModelDownloadRemoteDataSource modelDownloadRemoteDataSource;
  final APIConfig apiConfig;

  ChatBotRepositoryImpl(
    this.chatBotLocalDataSource,
    this.modelDownloadRemoteDataSource,
    this.apiConfig,
  );

  Future<void> _ensureInitialized() async {
    final docDir = await getApplicationDocumentsDirectory();
    final modelFile = File('${docDir.path}/models/${AppConstants.defaultModelFileName}');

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
        rethrow;
      }
    }

    await chatBotLocalDataSource.initializeModel(modelFile.path);
  }

  @override
  Stream<String> getChatBotResponseStream(
    ChatBotRequestEntity chatBotRequestEntity,
  ) {
    return Repository.streamCatcher(() async* {
      await _ensureInitialized();
      yield* chatBotLocalDataSource.generateResponseStream(
        chatBotRequestEntity.message,
      );
    });
  }

  @override
  Future<Either<Failure, ChatBotResponseEntity>> getChatBotResponse(
    ChatBotRequestEntity chatBotRequestEntity,
  ) async {
    return Repository.catcher(() async {
      await _ensureInitialized();
      final localResponseText = await chatBotLocalDataSource.generateResponse(
        chatBotRequestEntity.message,
      );
      final model = ChatBotResponseModel.fromGenericInfoModel(
        genericInfoModel: GenericInfoModel(
          recipientId: generateRecipientId(),
          genericText: localResponseText,
        ),
      );
      return Right(const ChatBotResponseMapper().map(model));
    });
  }
}
