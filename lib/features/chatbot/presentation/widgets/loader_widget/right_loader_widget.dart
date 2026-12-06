import 'package:flutter/material.dart';
import 'package:document_chatbot/features/chatbot/presentation/widgets/common_widgets/export_chatbot_widget.dart';

class RightLoaderWidget extends StatelessWidget {
  const RightLoaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0.0, 0, 18, 20),
      child: Align(
        alignment: Alignment.topRight,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              shadowColor: ChatbotColor.appPrimaryColor,
              semanticContainer: false,
              color: ChatbotColor.appBarBgColor,
              elevation: 8,
              shape: const RoundedRectangleBorder(
                side: BorderSide(color: ChatbotColor.appBarBgColor),
                borderRadius: enquiryCardShapeBorder,
              ),
              child: Container(
                padding: const EdgeInsets.fromLTRB(14.0, 0.0, 14.0, 0.0),
                constraints: const BoxConstraints(maxWidth: 55, maxHeight: 35),
                child: const LoadingCircleAnimationWidget(isGreen: false),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
