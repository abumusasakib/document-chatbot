import 'dart:developer';

import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:llm_markdown_renderer/llm_markdown_renderer.dart';
import 'package:document_chatbot/features/rag/data/services/rag_coordinator.dart';
import 'package:document_chatbot/features/rag/domain/entity/rag_response_entity.dart';
import 'package:document_chatbot/features/chatbot/domain/entity/common/chatbot_request_entity.dart';
import 'package:document_chatbot/features/chatbot/domain/entity/common/chatbot_response_entity.dart';
import 'package:document_chatbot/features/chatbot/domain/entity/generic/generic_info_entity.dart';
import 'package:document_chatbot/features/chatbot/domain/usecase/get_chatbot_response.dart';
import 'package:common/common.dart';
import 'package:document_chatbot/features/chatbot/core/util/chatbot_utility.dart';

part 'chatbot_response_state.dart';

@injectable
class ChatBotResponseCubit extends Cubit<ChatBotResponseState> {
  final ChatBotResponseUc chatBotResponseUc;
  ChatBotResponseCubit({required this.chatBotResponseUc})
    : super(ChatBotResponseInitial());

  Future<void> getChatBotResponseStream(
    ChatBotRequestEntity chatBotRequestEntity,
  ) async {
    if (state is ChatBotResponseLoading) return;
    try {
      emit(const ChatBotResponseLoading());
      final stream = chatBotResponseUc.getChatBotResponseStream(
        chatBotRequestEntity,
      );
      String accumulated = "";
      final recipientId = generateRecipientId();
      final streamController = MarkdownStreamController();
      final liveCitations = Dependency.sl.isRegistered<RagCoordinator>()
          ? Dependency.sl.get<RagCoordinator>().lastCitations
          : const <SearchResultEntity>[];

      emit(
        ChatBotResponseStreaming(
          ChatBotResponseEntity.fromGenericInfoEntity(
            genericInfoEntity: GenericInfoEntity(
              recipientId: recipientId,
              genericText: accumulated,
              citations: liveCitations,
              streamController: streamController,
            ),
          ),
          isDone: false,
        ),
      );

      try {
        await for (final token in stream) {
          accumulated += token;
          streamController.append(token);
        }
      } finally {
        streamController.complete();
      }
      // Fetch citations associated with the completed answer if available
      final citations = Dependency.sl.isRegistered<RagCoordinator>()
          ? Dependency.sl.get<RagCoordinator>().lastCitations
          : const <SearchResultEntity>[];

      emit(
        ChatBotResponseLoaded(
          ChatBotResponseEntity.fromGenericInfoEntity(
            genericInfoEntity: GenericInfoEntity(
              recipientId: recipientId,
              genericText: accumulated,
              citations: citations,
            ),
          ),
        ),
      );
    } catch (ex, stackTrace) {
      if (ex is Failure) {
        emit(ChatBotResponseFailure(ex, stackTrace));
      } else {
        emit(ChatBotResponseFailure(const Failure.unHandled(), stackTrace));
      }
    }
  }

  Future<void> getChatBotResponse(
    ChatBotRequestEntity chatBotRequestEntity,
    bool loading,
  ) async {
    if (state is ChatBotResponseLoading) return;
    try {
      emit(const ChatBotResponseLoading());
      final either = await chatBotResponseUc.getChatBotResponse(
        chatBotRequestEntity,
      );
      either.fold(
        (failure) => emit(ChatBotResponseFailure(failure, StackTrace.current)),
        (response) => emit(ChatBotResponseLoaded(response)),
      );
    } catch (ex, stackTrace) {
      log(ex.toString());
      if (ex is Failure) {
        emit(ChatBotResponseFailure(ex, stackTrace));
      } else {
        emit(ChatBotResponseFailure(const Failure.unHandled(), stackTrace));
      }
    }
    return;
  }

  Future<void> cancelChatBotRequest(
    ChatBotRequestEntity chatBotRequestEntity,
  ) async {
    if (state is ChatBotCancelResponseLoading) return;
    try {
      emit(ChatBotCancelResponseLoading());
      final either = await chatBotResponseUc.getChatBotResponse(chatBotRequestEntity);
      either.fold(
        (failure) => emit(ChatBotResponseFailure(failure, StackTrace.current)),
        (_) => null,
      );
    } catch (ex, stackTrace) {
      log(ex.toString());
      if (ex is Failure) {
        emit(ChatBotResponseFailure(ex, stackTrace));
      } else {
        emit(ChatBotResponseFailure(const Failure.unHandled(), stackTrace));
      }
    }
    return;
  }
}
