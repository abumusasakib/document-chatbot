import 'package:chatbot/core/styles/chatbot_package_color.dart';
import 'package:flutter/material.dart';

class SwipeLeftToCancelWidget extends StatelessWidget {
  const SwipeLeftToCancelWidget({
    super.key,
    required this.swipeText,
    required this.swipeHintTextStyle,
  });

  final String swipeText;
  final TextStyle swipeHintTextStyle;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(width: 25),
        Icon(Icons.arrow_back_ios,
            size: 13, color: ChatBotPackageColorIb.gray[700]),
        const SizedBox(width: 10),
        Flexible(
          child: FittedBox(
            alignment: Alignment.center,
            fit: BoxFit.scaleDown,
            child: Text(
             swipeText,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: swipeHintTextStyle.copyWith(height: 1.4),
            ),
          ),
        ),
      ],
    );
  }
}
