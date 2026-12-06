import 'package:flutter/material.dart';
import 'package:document_chatbot/features/chatbot/core/style/icon_style.dart';

class ChatIconWidget extends StatelessWidget {
  const ChatIconWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0.0, 0, 4, 0),
      child: Column(
        children: [FittedBox(fit: BoxFit.cover, child: ChatBotStyle.chatIcon)],
      ),
    );
  }
}
