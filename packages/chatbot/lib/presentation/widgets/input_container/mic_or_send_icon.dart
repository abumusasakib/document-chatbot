import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:chatbot/core/utils/utility.dart';
import 'package:chatbot/domain/entity/audio_entity.dart';
import 'package:chatbot/presentation/controller/i_user_input_listener.dart';
import 'package:chatbot/presentation/widgets/input_container/audio_recording_button_widget.dart';
import 'package:chatbot/presentation/widgets/input_container/recording_timer_state.dart';
import 'package:chatbot/presentation/widgets/input_container/text_message_icon_widget.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:record/record.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;

class MicOrSendIcon extends StatefulWidget {
  final RecordingTimerState recordState;
  final String textControllerText;
  final IUserInputListener? iUserInputListener;
  final String recordBtnOverlayHintText;
  final ValueChanged<String> callbackControllerText;
  final ValueChanged<AudioEntity> callbackAudio;
  final ValueChanged<IlisternerError> callbackError;
  final ValueChanged<bool> callbackChangeIcon;
  final TextStyle recordHintTextStyle;
  final Future<bool> Function(BuildContext)? handleAudioRecordPermission;
  final Future<bool> Function()? checkConnection;

  const MicOrSendIcon({
    super.key,
    required this.recordState,
    required this.textControllerText,
    this.iUserInputListener,
    this.handleAudioRecordPermission,
    this.checkConnection,
    required this.recordBtnOverlayHintText,
    required this.callbackControllerText,
    required this.callbackChangeIcon,
    required this.callbackError,
    required this.recordHintTextStyle,
    required this.callbackAudio,
  });

  @override
  State<MicOrSendIcon> createState() => _MicOrSendIconState();
}

class _MicOrSendIconState extends State<MicOrSendIcon> {
  static final stt.SpeechToText _speechToText = stt.SpeechToText();
  bool _speechInitialized = false;
  String _recognizedText = '';

  // For sherpa_onnx flow
  final AudioRecorder record = AudioRecorder();
  StreamSubscription<List<int>>? _recordSub;
  final List<int> _audioBuffer = [];
  bool _useSpeechToText = false;
  Completer<String>? _speechCompleter;

  @override
  Widget build(BuildContext context) {
    if (widget.recordState.showSendIcon.value) {
      return TextMessageIconWidget(
        callbackControllerText: (value) =>
            widget.callbackControllerText(widget.textControllerText),
        chatControllerText: widget.textControllerText,
        callbackChangeIcon: (value) => widget.callbackChangeIcon(false),
      );
    }
    return AudioRecordingButtonWidget(
      onLongPressStart: (_) async {
        await _startRecording(context);
      },
      onLongPressUp: () async {
        if (widget.recordState.isSwipeToLeftCancel.value) {
          // If cancelled, reset the state for next recording
          widget.recordState.resetState();
          if (_useSpeechToText) {
            await _speechToText.stop();
          } else {
            await _recordSub?.cancel();
            _recordSub = null;
            await record.stop();
          }
        } else {
          await _stopRecording();
        }
      },
      onLongPressMoveUpdate: (details) {
        const widthHalf = 70;

        final positionX = details.localPosition.dx.abs();
        final positionY = details.localPosition.dy.abs();

        if (widthHalf < positionX && positionY < 20) {
          _cancelRecording();
        }
      },
      onTap: () {
        log("রেকর্ড করতে ধরে রাখুন, পাঠাতে ছেড়ে দিন।"
            'chatbot input file file');
        showRecordHintSnackbar(context, widget.recordBtnOverlayHintText,
            widget.recordHintTextStyle);
      },
    );
  }

  Future<void> _startRecording(BuildContext context) async {
    try {
      bool isAudioPermission = await Permission.microphone.isGranted;
      log("Initial microphone permission: $isAudioPermission");

      if (!isAudioPermission) {
        if (widget.handleAudioRecordPermission == null) {
          isAudioPermission = await Permission.microphone.request().isGranted;
        } else {
          if (context.mounted) {
            isAudioPermission = await widget.handleAudioRecordPermission!(context);
          }
        }
      }

      if (!isAudioPermission) {
        log("Microphone permission denied");
        return;
      }

      bool hasInternet = false;
      try {
        if (widget.checkConnection != null) {
          hasInternet = await widget.checkConnection!();
        }
      } catch (e) {
        log("Connectivity check failed: $e");
      }

      _useSpeechToText = hasInternet;

      if (_useSpeechToText) {
        log("Using live SpeechToText (internet available)");
        if (!_speechInitialized) {
          _speechInitialized = await _speechToText.initialize(
            onStatus: (status) => log('Speech status: $status'),
            onError: (error) => log('Speech error: $error'),
          );
        }

        if (!_speechInitialized) {
          log("Speech to text initialization failed");
          return;
        }

        _recognizedText = '';
        _speechCompleter = Completer<String>();
        widget.recordState.startTimer();

        await _speechToText.listen(
          onResult: (result) {
            _recognizedText = result.recognizedWords;
            log("Speech recognized words: $_recognizedText");
            // Resolve once the engine signals the utterance is complete.
            if (result.finalResult &&
                _speechCompleter != null &&
                !_speechCompleter!.isCompleted) {
              _speechCompleter!.complete(_recognizedText);
            }
          },
        );
      } else {
        log("Fallback to sherpa_onnx (no internet connection — streaming PCM in memory)");
        _audioBuffer.clear();
        final recordStream = await record.startStream(const RecordConfig(
          encoder: AudioEncoder.pcm16bits,
          sampleRate: 16000,
          numChannels: 1,
        ));

        _recordSub = recordStream.listen((data) {
          _audioBuffer.addAll(data);
        });

        widget.recordState.startTimer();
      }
    } catch (e) {
      log(e.toString(), name: 'chatbot_input_field_container.dart');
    }
  }

  Future<void> _stopRecording() async {
    if (widget.recordState.isSwipeToLeftCancel.value ||
        !widget.recordState.isRecording.value) {
      return;
    }

    widget.recordState.stopTimer();

    String locationValue = '';

    if (_useSpeechToText) {
      await _speechToText.stop();
      // Wait for the STT engine to deliver its final buffered result.
      // The engine keeps sending onResult callbacks after stop() is called,
      // so we await the completer (resolved on finalResult) with a 3s fallback.
      locationValue = await _speechCompleter?.future.timeout(
        const Duration(seconds: 3),
        onTimeout: () => _recognizedText,
      ) ?? _recognizedText;
      _speechCompleter = null;
      log("Final recognized text: $locationValue");
      widget.iUserInputListener?.onSetVoice(locationValue);
    } else {
      await _recordSub?.cancel();
      _recordSub = null;
      await record.stop();

      // Encode raw PCM bytes in memory to base64
      final base64String = base64Encode(_audioBuffer);
      locationValue = 'base64:$base64String';
      widget.iUserInputListener?.onSetVoice(locationValue);
    }

    final audio = AudioEntity(
      dateCreated: dateCreated(),
      name: _useSpeechToText ? 'speech_to_text_online' : 'sherpa_onnx_pcm_offline',
      duration: widget.recordState.duration.value,
      fileSize: _useSpeechToText ? 0 : _audioBuffer.length,
      location: locationValue,
    );

    widget.callbackAudio(audio);
  }

  Future<void> _cancelRecording() async {
    widget.recordState.cancelRecording();
    if (_useSpeechToText) {
      await _speechToText.stop();
      // Unblock any awaiter in _stopRecording so it doesn't hang.
      if (_speechCompleter != null && !_speechCompleter!.isCompleted) {
        _speechCompleter!.complete('');
      }
      _speechCompleter = null;
    } else {
      await _recordSub?.cancel();
      _recordSub = null;
      await record.stop();
    }
  }
}
