import 'dart:developer';

import 'package:chatbot/core/styles/chatbot_package_color.dart';
import 'package:flutter/material.dart';

class TimeFormatterWidget extends StatelessWidget {
  const TimeFormatterWidget({
    super.key,
    required this.duration,
  });

  final int duration;

  @override
  Widget build(BuildContext context) {
    String seconds = '00';
    String minutes = '00';
    try {
      minutes = (duration ~/ 60).toFormattedTime();
      seconds = (duration % 60).toFormattedTime();
    } catch (e) {
      log('############################');
      log(e.toString());
    }

    return Text(
      '$minutes : $seconds',
      style: const TextStyle(color: ChatBotPackageColorIb.appPrimaryColor),
    );
  }
}

extension TimerFormatter on int {
  String toFormattedTime() {
    String numberStr = toString();
    if (this < 10) {
      numberStr = '0$numberStr';
    }
    return numberStr;
  }
}
