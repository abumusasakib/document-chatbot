import 'dart:developer';

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:document_chatbot/core/network/connection_checker.dart';
import 'package:document_chatbot/features/chatbot/core/util/res/chatbot_string_res.dart';
import 'package:document_chatbot/features/chatbot/domain/entity/common/chatbot_request_entity.dart';
import 'package:document_chatbot/features/chatbot/domain/entity/generic/generic_info_entity.dart';
import 'package:document_chatbot/features/chatbot/domain/entity/common/chatbot_response_entity.dart';
import 'package:document_chatbot/features/chatbot/domain/entity/loader/left_loader_entity.dart';
import 'package:document_chatbot/features/chatbot/presentation/bloc/chatbot_cubit/chatbot_response_cubit.dart';
import 'package:document_chatbot/features/chatbot/core/util/chatbot_utility.dart';



part 'chatbot_screen_state.dart';

class ChatbotScreenCubit extends Cubit<ChatbotScreenState> {
  ChatbotScreenCubit(this.chatBotResponseCubit, this.connectionChecker)
    : super(const ChatbotScreenState());

  final ChatBotResponseCubit chatBotResponseCubit;
  final controller = ScrollController();

  void _scrollDown() {
    controller.animateTo(
      controller.position.maxScrollExtent,
      duration: const Duration(milliseconds: 300),
      curve: Curves.fastOutSlowIn,
    );
  }

  final ConnectionChecker connectionChecker;

  Future<void> addEntity(ChatBotResponseState objectParam) async {
    debugPrint('addEntity called with ${objectParam.runtimeType} (entities: ${state.listOfEntity.length})');

    Object? entity;

    if (objectParam is ChatBotResponseFailure) {
      entity = GenericInfoEntity(
        recipientId: generateRecipientId(),
        genericText: ChatbotStringRes.genericBotErrorMessage,
      );
    } else if (objectParam is ChatBotResponseLoaded) {
      final chatBotResponseEntity = objectParam.chatBotResponseEntity;
      entity = chatBotResponseEntity.maybeWhen(
        fromGenericInfoEntity: (genericInfoEntity) => genericInfoEntity,
        orElse: () => null,
      );
      if (state.listOfEntity.isNotEmpty &&
          state.listOfEntity.last is GenericInfoEntity) {
        updateLastEntity(entity);
        return;
      }
    } else if (objectParam is ChatBotResponseStreaming) {
      final chatBotResponseEntity = objectParam.chatBotResponseEntity;
      entity = chatBotResponseEntity.maybeWhen(
        fromGenericInfoEntity: (genericInfoEntity) => genericInfoEntity,
        orElse: () => null,
      );
      if (state.listOfEntity.isNotEmpty &&
          state.listOfEntity.last is GenericInfoEntity) {
        updateLastEntity(entity);
        return;
      }
      // The very first streaming event can arrive before any text has
      // actually streamed in yet (genericText still empty) — swapping the
      // loader out for this would show a blank response bubble instead of
      // the dots. Keep the loader up until there's real text to replace it
      // with.
      if (entity is GenericInfoEntity && entity.genericText.isEmpty) {
        return;
      }
    }

    entityAddAndScroll(entity);
  }

  void updateLastEntity(Object? entity) {
    if (entity == null || state.listOfEntity.isEmpty) return;
    final entityList = [...state.listOfEntity];
    entityList[entityList.length - 1] = entity;
    emit(state.copyWith(listOfEntity: entityList));
    scrollDelayedTime();
  }

  void entityAddAndScroll(Object? entity) {
    if (entity == null) return;

    final entityList = [...state.listOfEntity];
    // The three-dot loader is only meant to cover the gap before a response
    // starts arriving — once any real entity (the streamed response, an
    // error, etc.) is about to appear, drop it immediately rather than
    // leaving it on screen alongside the thing it was standing in for.
    if (entity is! LeftLoaderEntity) {
      entityList.removeWhere((element) => element is LeftLoaderEntity);
    }
    entityList.add(entity);

    emit(state.copyWith(listOfEntity: entityList));

    scrollDelayedTime();
  }

  void removeEntity(Object entity) {
    final entityList = [...state.listOfEntity];
    log(entity.runtimeType.toString());

    entityList.removeWhere(
      (element) => element is LeftLoaderEntity || element is RightLoaderEntity,
    );

    emit(state.copyWith(listOfEntity: entityList));
  }

  void scrollDelayedTime() {
    Future.delayed(
      const Duration(milliseconds: 300),
    ).then((value) => _scrollDown());
  }

  Future<void> addTextAndGetResponse(String text, BuildContext context) async {
    if (chatBotResponseCubit.state is ChatBotResponseLoading) return;
    log(text, name: 'after addAndGetResponse()');

    final entity = ChatBotRequestEntity(message: text);
    entityAddAndScroll(entity);

    const leftLoader = LeftLoaderEntity(isLoading: true);
    entityAddAndScroll(leftLoader);

    try {
      final requestEntity = ChatBotRequestEntity(message: text);
      await chatBotResponseCubit.getChatBotResponseStream(requestEntity);
    } catch (e) {
      log(e.toString());
    }

    removeEntity(leftLoader);
  }

  Future<void> cancelChatBotRequest(String text) async {
    if (chatBotResponseCubit.state is ChatBotCancelResponseLoading) return;
    try {
      final requestEntity = ChatBotRequestEntity(message: text);
      await chatBotResponseCubit.cancelChatBotRequest(requestEntity);
    } catch (e) {
      log(e.toString());
    }
  }

  Future<void> onChatBotPackageErrorResponse(String text) async {
    if (chatBotResponseCubit.state is ChatBotResponseLoading) return;
    log(text, name: 'after onChatBotPackageErrorResponse()');

    final entity = GenericInfoEntity(recipientId: generateRecipientId(), genericText: text);
    entityAddAndScroll(entity);
  }
}
