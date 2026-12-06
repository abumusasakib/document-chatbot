import 'package:document_chatbot/core_2/data/mapper/mapper.dart';
import 'package:document_chatbot/features/chatbot/data/model/common/chatbot_response_model.dart';
import 'package:document_chatbot/features/chatbot/domain/entity/common/chatbot_response_entity.dart';
import 'package:document_chatbot/features/chatbot/domain/entity/generic/generic_info_entity.dart';

class ChatBotResponseMapper
    extends MapperImpl<ChatBotResponseModel, ChatBotResponseEntity> {
  const ChatBotResponseMapper();

  @override
  ChatBotResponseEntity map(ChatBotResponseModel tFrom) {
    return runThroughExceptionCatcher(() {
      return ChatBotResponseEntity.fromGenericInfoEntity(
        genericInfoEntity: GenericInfoEntity(
          recipientId: tFrom.genericInfoModel.recipientId,
          genericText: tFrom.genericInfoModel.genericText,
        ),
      );
    });
  }
}
