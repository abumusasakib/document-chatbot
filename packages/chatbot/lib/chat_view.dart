library chatbot;

import 'package:chatbot/core/constants/string_res.dart';
import 'package:chatbot/core/styles/text_style.dart';
import 'package:chatbot/presentation/controller/chat_controller.dart';
import 'package:chatbot/presentation/controller/chat_value.dart';
import 'package:chatbot/presentation/widgets/input_container/chatbot_input_field_container.dart';
import 'package:flutter/material.dart';

import 'presentation/widgets/loading_circle_widget.dart';

class ChatView extends StatelessWidget {
  final ChatController chatController;
  final Widget Function(ChatController) itemsBuilder;
  final Widget? loadingWidget;
  final String messageTextFieldHintText;
  final String recordBtnOverlayHintText;
  final String swipeText;
  final TextStyle swipeTextStyle;
  final TextStyle messageTextFieldHintTextStyle;
  final TextStyle snackBarHintTextStyle;
  final Future<bool> Function(BuildContext)? handleAudioRecordPermission;
  final Future<bool> Function()? checkConnection;
  const ChatView({
    super.key,
    required this.chatController,
    required this.itemsBuilder,
    this.handleAudioRecordPermission,
    this.checkConnection,
    this.loadingWidget = const LoadingCircleAnimationWidget(),
    this.messageTextFieldHintText = StringRes.messageTextFieldHintText,
    this.recordBtnOverlayHintText = StringRes.recordBtnOverlayHintText,
    this.swipeText = StringRes.swipeText,
    this.swipeTextStyle = textFieldHintStyle,
    this.messageTextFieldHintTextStyle = textFieldHintStyle,
    this.snackBarHintTextStyle = recordHintTextStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.max,
      children: [
        Expanded(child: itemsBuilder(chatController)),
        ValueListenableBuilder<ChatValue>(
          key: const Key('loadingWidget'),
          valueListenable: chatController,
          builder: (BuildContext context, ChatValue value, Widget? child) {
            return value.isLoading && value.shouldShowLoadingWidget
                ? child ?? const SizedBox.shrink()
                : const SizedBox.shrink();
          },
          child: loadingWidget,
        ),
        ValueListenableBuilder<ChatValue>(
          key: const Key('userInput'),
          valueListenable: chatController,
          builder: (BuildContext context, ChatValue value, Widget? child) {
            return ChatbotInputFieldContainer(
              handleAudioRecordPermission: handleAudioRecordPermission,
              checkConnection: checkConnection,
              key: const Key("chatTextField"),
              iUserInputListener: value.iUserInputListener,
              messageTextFieldHintText: messageTextFieldHintText,
              recordBtnOverlayHintText: recordBtnOverlayHintText,
              swipeText: swipeText,
              swipeTextStyle: swipeTextStyle,
              messageTextFieldHintTextStyle: messageTextFieldHintTextStyle,
              recordHintTextStyle: snackBarHintTextStyle,
            );
          },
        ),
      ],
    );
  }
}
