import 'package:flutter/material.dart';
import 'package:document_chatbot/lang/localization_extension.dart';
import 'package:document_chatbot/features/chatbot/presentation/widgets/common_widgets/chatbot_response_text_widget.dart';
import 'package:document_chatbot/features/chatbot/presentation/widgets/common_widgets/export_chatbot_widget.dart';

class GreetingsTextWidget extends StatelessWidget {
  const GreetingsTextWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> hints = [
      context.tr.welcomeHintOne,
      context.tr.welcomeHintTwo,
      context.tr.welcomeHintThree,
    ];
    return Padding(
      padding: greetingsContainerPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ChatIconWidget(),
              Expanded(
                child: ChatbotResponseTextWidget(
                  text: context.tr.welcomeText,
                  chatCardShapeBorder: chatbotCardShapeBorder,
                ),
              ),
            ],
          ),
          HintsTextWidget(hints: hints, welcomeTextStyle: genericTextStyle),
        ],
      ),
    );
  }
}
