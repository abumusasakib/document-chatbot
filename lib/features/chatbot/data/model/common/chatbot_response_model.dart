import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:document_chatbot/features/chatbot/data/model/generic/generic_info_model.dart';
part 'chatbot_response_model.freezed.dart';

@Freezed()
class ChatBotResponseModel with _$ChatBotResponseModel {
  const ChatBotResponseModel._();

  const factory ChatBotResponseModel.fromGenericInfoModel({
    required GenericInfoModel genericInfoModel,
  }) = _ChatBotResponseModelfromGenericInfoModel;

  @override
  GenericInfoModel get genericInfoModel => throw UnimplementedError();
}

