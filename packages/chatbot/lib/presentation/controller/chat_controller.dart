import 'package:chatbot/presentation/controller/chat_value.dart';
import 'package:chatbot/presentation/controller/i_user_input_listener.dart';
import 'package:chatbot/presentation/controller/user_input_config.dart';
import 'package:flutter/material.dart';

class ChatController extends ValueNotifier<ChatValue> {
  ChatController() : super(const ChatValue());

  void setUserInputListener(IUserInputListener iUserInputListener) {
    value = value.copyWith(iUserInputListener: iUserInputListener);
  }

  void setUserInputConfig(UserInputConfig userInputConfig) {
    value = value.copyWith(userInputConfig: userInputConfig);
  }

  void setIfLoading(bool isLoading) {
    value = value.copyWith(isLoading: isLoading);
  }

  void setIfEnabledUserInput(bool isUserInputEnabled) {
    value = value.copyWith(isUserInputEnabled: isUserInputEnabled);
  }
}
