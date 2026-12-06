import 'package:dartz/dartz.dart';
import 'package:common/common.dart';
import 'package:injectable/injectable.dart';
import 'package:document_chatbot/features/chatbot/domain/entity/common/chatbot_request_entity.dart';
import 'package:document_chatbot/features/chatbot/domain/entity/common/chatbot_response_entity.dart';
import 'package:document_chatbot/features/chatbot/domain/repository/chatbot_repository.dart';

@lazySingleton
class ChatBotResponseUc {
  final ChatBotRepository _chatBotRepository;

  ChatBotResponseUc(this._chatBotRepository);

  Future<Either<Failure, ChatBotResponseEntity>> getChatBotResponse(
    ChatBotRequestEntity chatBotRequestEntity,
  ) async {
    return _chatBotRepository.getChatBotResponse(chatBotRequestEntity);
  }

  Stream<String> getChatBotResponseStream(
    ChatBotRequestEntity chatBotRequestEntity,
  ) {
    return _chatBotRepository.getChatBotResponseStream(chatBotRequestEntity);
  }
}
