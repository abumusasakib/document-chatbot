import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:document_chatbot/features/chatbot/domain/entity/generic/generic_info_entity.dart';
part 'chatbot_response_entity.freezed.dart';

@Freezed()
class ChatBotResponseEntity with _$ChatBotResponseEntity {
  const ChatBotResponseEntity._();

  const factory ChatBotResponseEntity.fromGenericInfoEntity({
    required GenericInfoEntity genericInfoEntity,
  }) = _ChatBotResponseEntityfromGenericInfoEntity;

  @override
  GenericInfoEntity get genericInfoEntity => throw UnimplementedError();
}


