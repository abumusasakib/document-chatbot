import 'package:chatbot/core/styles/chatbot_package_color.dart';
import 'package:chatbot/domain/entity/audio_entity.dart';
import 'package:chatbot/presentation/controller/chat_controller.dart';
import 'package:chatbot/presentation/controller/i_user_input_listener.dart';
import 'package:chatbot/presentation/widgets/input_container/mic_or_send_icon.dart';
import 'package:chatbot/presentation/widgets/input_container/recording_timer_state.dart';
import 'package:flutter/material.dart';

import 'animation_or_text_field.dart';

class ChatbotInputFieldContainer extends StatefulWidget {
  final IUserInputListener? iUserInputListener;
  final String recordBtnOverlayHintText;
  final String messageTextFieldHintText;
  final String swipeText;
  final TextStyle swipeTextStyle;
  final TextStyle messageTextFieldHintTextStyle;
  final TextStyle recordHintTextStyle;
  final Future<bool> Function(BuildContext)? handleAudioRecordPermission;
  final Future<bool> Function()? checkConnection;

  const ChatbotInputFieldContainer({
    super.key,
    this.handleAudioRecordPermission,
    this.checkConnection,
    this.iUserInputListener,
    required this.recordBtnOverlayHintText,
    required this.messageTextFieldHintText,
    required this.swipeText,
    required this.swipeTextStyle,
    required this.messageTextFieldHintTextStyle,
    required this.recordHintTextStyle,
  });

  @override
  State<ChatbotInputFieldContainer> createState() =>
      _ChatbotInputFieldContainerState();
}

class _ChatbotInputFieldContainerState
    extends State<ChatbotInputFieldContainer> {
  final textController = TextEditingController();
  final recordState = RecordingTimerState();
  final controller = ChatController();

  @override
  void dispose() {
    textController.dispose();
    recordState.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20.0, 0, 20, 8),
      child: Container(
        constraints: const BoxConstraints(minHeight: 45.0),
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          color: ChatBotPackageColorIb.textFieldFillColor,
          borderRadius: BorderRadius.all(Radius.circular(70.0)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AnimatedBuilder(
              animation: Listenable.merge([
                recordState.duration,
                recordState.isRecording,
                recordState.showSendIcon,
                recordState.isSwipeToLeftCancel,
              ]),
              builder: (context, _) {
                return AnimationOrTextField(
                  isRecording: recordState.isRecording.value,
                  showSendIcon: recordState.showSendIcon.value,
                  swipeText: widget.swipeText,
                  messageTextFieldHintText: widget.messageTextFieldHintText,
                  recordDuration: recordState.duration.value,
                  textController: textController,
                  onChanged: (value) {
                    if (textController.text.isEmpty) {
                      recordState.showSendIcon.value = false;
                    } else {
                      recordState.showSendIcon.value = true;
                    }
                  },
                  onSubmitted: (value) {
                    if (value.isEmpty) return;
                    widget.iUserInputListener?.onSetText(value);
                    textController.clear();
                    recordState.showSendIcon.value = false;
                  },
                  swipeHintTextStyle: widget.swipeTextStyle,
                  messageTextFieldHintTextStyle:
                      widget.messageTextFieldHintTextStyle,
                  callbackControllerText: (value) {
                    widget.iUserInputListener?.onSetText(value.trim());
                  },
                );
              },
            ),
            ValueListenableBuilder(
              valueListenable: recordState.showSendIcon,
              builder: (ctx, bool showSendIcon, __) {
                return MicOrSendIcon(
                  handleAudioRecordPermission:
                      widget.handleAudioRecordPermission,
                  checkConnection: widget.checkConnection,
                  recordBtnOverlayHintText: widget.recordBtnOverlayHintText,
                  textControllerText: textController.text,
                  recordState: recordState,
                  callbackChangeIcon: (value) {
                    recordState.showSendIcon.value = value;
                  },
                  callbackControllerText: (value) {
                    widget.iUserInputListener?.onSetText(textController.text);
                    textController.clear();
                  },
                  callbackError: (IlisternerError value) {
                    widget.iUserInputListener?.onError(value);
                  },
                  recordHintTextStyle: widget.recordHintTextStyle,
                  callbackAudio: (AudioEntity value) {
                    widget.iUserInputListener?.getAudio(value);
                  },
                );
                // _micOrSendIcon();
              },
            ),
          ],
        ),
      ),
    );
  }
}
