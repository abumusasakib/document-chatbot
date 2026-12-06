import 'package:flutter/material.dart';
import 'package:document_chatbot/features/chatbot/core/style/chatbot_widget_padding.dart';

class HintsTextWidget extends StatelessWidget {
  final List<String> hints;
  final TextStyle welcomeTextStyle;
  final int? maxLines;

  const HintsTextWidget({
    super.key,
    required this.hints,
    required this.welcomeTextStyle,
    this.maxLines,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: hintTextPadding,
      child: Column(
        children: [
          ListView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemBuilder: (BuildContext context, index) =>
                listItem(hints[index], index),
            itemCount: hints.length,
          ),
          const SizedBox(height: 7),
        ],
      ),
    );
  }

  Widget listItem(String hints, int index) {
    return Padding(
      padding: hintsItemPadding,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('\u2022', style: TextStyle(fontSize: 14)),
          const SizedBox(width: 8),
          Expanded(child: Text(hints, style: welcomeTextStyle)),
        ],
      ),
    );
  }
}
