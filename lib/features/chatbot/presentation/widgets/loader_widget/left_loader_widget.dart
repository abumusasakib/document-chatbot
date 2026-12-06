import 'package:flutter/material.dart';
import 'package:document_chatbot/features/chatbot/presentation/widgets/common_widgets/export_chatbot_widget.dart';

class LeftLoaderWidget extends StatelessWidget {
  const LeftLoaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20.0, 0, 0, 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          const ChatIconWidget(),
          Card(
            shadowColor: ChatbotColor.cardShadowColor,
            semanticContainer: false,
            color: ChatbotColor.cardColor,
            elevation: 8,
            shape: const RoundedRectangleBorder(
              side: BorderSide(color: ChatbotColor.backgroundColor),
              borderRadius: genericCardShapeBorder,
            ),
            child: Container(
              padding: const EdgeInsets.fromLTRB(14.0, 0.0, 14.0, 0.0),
              constraints: const BoxConstraints(maxWidth: 55, maxHeight: 35),
              child: const LoadingCircleAnimationWidget(),
            ),
          ),
        ],
      ),
    );
  }
}
