import 'package:freezed_annotation/freezed_annotation.dart';

part 'chatbot_request_entity.freezed.dart';

@freezed
abstract class ChatBotRequestEntity with _$ChatBotRequestEntity {
  const factory ChatBotRequestEntity({
    required String message,
  }) = _ChatBotRequestEntity;
}
