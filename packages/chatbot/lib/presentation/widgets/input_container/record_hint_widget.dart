import 'package:chatbot/core/styles/chatbot_package_color.dart';
import 'package:chatbot/core/styles/record_hint_border.dart';
import 'package:flutter/material.dart';

class RecordHintWidget extends StatelessWidget {
  const RecordHintWidget({
    super.key,
    required this.hintText,
    required this.recordHintTextStyle,
  });

  final String hintText;
  final TextStyle recordHintTextStyle;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          margin: const EdgeInsets.only(right: 20),
          padding: const EdgeInsets.all(10),
          decoration: const ShapeDecoration(
            shape: RecordHintBorder(),
            color: ChatBotPackageColorIb.kOrange,
          ),
          child: Text(
            hintText,
            textAlign: TextAlign.center,
            style: recordHintTextStyle,
          ),
        ),
      ],
    );
  }
}
