import 'package:flutter/material.dart';
import 'package:document_chatbot/features/chatbot/presentation/widgets/common_widgets/export_chatbot_widget.dart';
import 'package:document_chatbot/features/chatbot/presentation/widgets/common_widgets/time_stamp_widget.dart';

class EnquiryTextWidget extends StatelessWidget {
  final String text;
  final String enquiryTimeStamp;
  const EnquiryTextWidget({
    super.key,
    required this.text,
    this.enquiryTimeStamp = "15:22",
  });

  @override
  Widget build(BuildContext context) {
    final widgetWidth = (MediaQuery.of(context).size.width) - 165;
    return Padding(
      padding: enquiryTextContainerPadding,
      child: Align(
        alignment: Alignment.topRight,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            const TimeStampWidget(
              padding: EdgeInsets.only(right: 32.0, bottom: 2),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Card(
                  shadowColor: ChatbotColor.cardShadowColor,
                  semanticContainer: false,
                  color: ChatbotColor.appPrimaryColor,
                  elevation: 8,
                  shape: const RoundedRectangleBorder(
                    side: BorderSide(color: ChatbotColor.appPrimaryColor),
                    borderRadius: enquiryCardShapeBorder,
                  ),
                  child: Padding(
                    padding: textsPadding,
                    child: Container(
                      constraints: BoxConstraints(maxWidth: widgetWidth),
                      child: Text(text, style: chatComponentTitleStyle),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
