import 'package:chatbot/core/styles/icon_style.dart';
import 'package:chatbot/core/styles/style.dart';
import 'package:flutter/material.dart';

class TextMessageIconWidget extends StatelessWidget {
  final String chatControllerText;
  final ValueChanged<String> callbackControllerText;
  final ValueChanged<bool> callbackChangeIcon;

  const TextMessageIconWidget({
    super.key,
    required this.chatControllerText,
    required this.callbackControllerText,
    required this.callbackChangeIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 45,
      width: 45,
      decoration: textfieldBoxStyle,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(13.6, 8.87, 12.6, 8.87),
        child: FittedBox(
          fit: BoxFit.cover,
          child: InkWell(
            onTap: () {
              callbackControllerText(chatControllerText);
              callbackChangeIcon(false);
            },
            child: sendIcon,
          ),
        ),
      ),
    );
  }
}
