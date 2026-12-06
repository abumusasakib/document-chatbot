import 'package:dartz/dartz.dart';
import 'package:common/common.dart';
import 'package:document_chatbot/features/chatbot/domain/entity/common/chatbot_request_entity.dart';
import 'package:document_chatbot/features/chatbot/domain/entity/common/chatbot_response_entity.dart';

abstract class ChatBotRepository {
  Future<Either<Failure, ChatBotResponseEntity>> getChatBotResponse(
    ChatBotRequestEntity chatBotRequestEntity,
  );

  Stream<String> getChatBotResponseStream(
    ChatBotRequestEntity chatBotRequestEntity,
  );
}
