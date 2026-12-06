import 'package:chatbot/core/styles/icon_style.dart';
import 'package:chatbot/core/styles/style.dart';
import 'package:flutter/material.dart';

class AudioRecordingButtonWidget extends StatelessWidget {
  const AudioRecordingButtonWidget({
    super.key,
    required this.onLongPressStart,
    required this.onLongPressUp,
    required this.onLongPressMoveUpdate,
    required this.onTap,
  });

  final ValueChanged<LongPressStartDetails>? onLongPressStart;
  final ValueChanged<LongPressMoveUpdateDetails>? onLongPressMoveUpdate;
  final VoidCallback? onLongPressUp;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPressStart: onLongPressStart,
      onLongPressUp: onLongPressUp,
      onLongPressMoveUpdate: onLongPressMoveUpdate,
      onTap: onTap,
      child: Container(
        height: 45,
        width: 45,
        decoration: textfieldBoxStyle,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(5.6, 7.87, 5.6, 7.87),
          child: FittedBox(
            fit: BoxFit.contain,
            child: microphoneIcon,
          ),
        ),
      ),
    );
  }
}
