import 'package:chatbot/presentation/widgets/input_container/recording_animation_widget.dart';
import 'package:chatbot/presentation/widgets/input_container/swipe_left_to_cancel_widget.dart';
import 'package:chatbot/presentation/widgets/input_container/time_formatter_widge.dart';
import 'package:flutter/material.dart';

import 'chat_text_field.dart';

class AnimationOrTextField extends StatelessWidget {
  const AnimationOrTextField({
    super.key,
    required this.isRecording,
    required this.showSendIcon,
    required this.recordDuration,
    required this.swipeText,
    required this.messageTextFieldHintText,
    required this.textController,
    required this.onSubmitted,
    required this.onChanged,
    required this.messageTextFieldHintTextStyle,
    required this.swipeHintTextStyle,
    required this.callbackControllerText,
  });
  final bool isRecording;
  final bool showSendIcon;
  final int recordDuration;
  final String swipeText;
  final String messageTextFieldHintText;
  final TextStyle messageTextFieldHintTextStyle;
  final TextStyle swipeHintTextStyle;
  final TextEditingController textController;
  final void Function(String) onSubmitted;
  final void Function(String) onChanged;
  final ValueChanged<String> callbackControllerText;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Stack(
        alignment: Alignment.center,
        children: [
          ChatTextField(
            onChanged: onChanged,
            textController: textController,
            hintText: isRecording ? null : messageTextFieldHintText,
            onSubmitted: onSubmitted,
            callbackControllerText: callbackControllerText,
            textFieldHintStyle: messageTextFieldHintTextStyle,
          ),
          if (isRecording)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(left: 0, right: 5),
              child: Row(
                children: [
                  const RecordingAnimationWidget(),
                  const SizedBox(
                    width: 3,
                  ),
                  TimeFormatterWidget(duration: recordDuration),
                  Expanded(
                    child: SwipeLeftToCancelWidget(
                      swipeText: swipeText,
                      swipeHintTextStyle: swipeHintTextStyle,
                    ),
                  )
                ],
              ),
            ),
        ],
      ),
    );
  }
}
