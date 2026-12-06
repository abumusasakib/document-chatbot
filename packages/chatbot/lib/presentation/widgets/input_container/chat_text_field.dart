import 'package:chatbot/core/styles/style.dart';
import 'package:flutter/material.dart';

class ChatTextField extends StatelessWidget {
  const ChatTextField({
    super.key,
    required this.onSubmitted,
    required this.onChanged,
    required this.textController,
    required this.hintText,
    required this.callbackControllerText,
    required this.textFieldHintStyle,
  });
  final ValueChanged<String> callbackControllerText;
  final void Function(String) onSubmitted;
  final void Function(String) onChanged;
  final TextEditingController textController;
  final String? hintText;
  final TextStyle textFieldHintStyle;

  @override
  Widget build(BuildContext context) {
    return TextField(
      enableInteractiveSelection: false,
      cursorColor: const Color.fromRGBO(27, 94, 32, 0.67),
      scrollPadding: const EdgeInsets.only(bottom: 90),
      controller: textController,
      onSubmitted: (value) {
        callbackControllerText(textController.text);
        textController.clear();
        onSubmitted(value);
      },
      onChanged: (value) {
        textController.value = textController.value.copyWith(
          text: textController.text,
          selection: TextSelection.fromPosition(
            TextPosition(offset: textController.text.length),
          ),
        );
        onChanged(value);
      },
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: textFieldHintStyle,
        contentPadding: const EdgeInsets.fromLTRB(15, 15, 5, 14),
        border: textFieldBorder,
      ),
    );
  }
}
