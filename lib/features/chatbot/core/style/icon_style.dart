import 'package:flutter/material.dart';
import 'package:document_chatbot/features/chatbot/core/style/chatbot_color.dart';
import 'package:document_chatbot/resource/assets.gen.dart';

class ChatBotStyle {
  static final listIcon = Image.asset(
    CustomAsset.logo.path,
    color: ChatbotColor.chipSideColor,
  );

  static final chatIcon = Image.asset(
    CustomAsset.logo.path,
    height: 21.59,
    width: 25.73,
  );
}
