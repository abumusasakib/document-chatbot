import 'dart:async';

import 'package:flutter/material.dart';

class RecordingTimerState {
  final ValueNotifier<int> duration = ValueNotifier(0);
  final ValueNotifier<bool> isRecording = ValueNotifier(false);
  final ValueNotifier<bool> showSendIcon = ValueNotifier(false);
  final ValueNotifier<bool> isSwipeToLeftCancel = ValueNotifier(false);
  Timer? _timer;

  void startTimer() {
    duration.value = 0;
    const tick = Duration(seconds: 1);

    isRecording.value = true;
    isSwipeToLeftCancel.value = false;

    _timer?.cancel();

    _timer = Timer.periodic(tick, (Timer t) {
      duration.value++;
    });
  }

  void stopTimer() {
    isRecording.value = false;
    _timer?.cancel();
  }

  void cancelRecording() {
    isRecording.value = false;
    isSwipeToLeftCancel.value = true;
    _timer?.cancel();
  }

  void resetState() {
    isRecording.value = false;
    isSwipeToLeftCancel.value = false;
    duration.value = 0;
    _timer?.cancel();
  }

  void dispose() {
    isSwipeToLeftCancel.dispose();
    showSendIcon.dispose();
    isRecording.dispose();
    duration.dispose();
  }
}
