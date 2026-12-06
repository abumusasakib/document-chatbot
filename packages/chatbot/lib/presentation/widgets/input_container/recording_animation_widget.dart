import 'package:chatbot/core/constants/image_res.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class RecordingAnimationWidget extends StatelessWidget {
  const RecordingAnimationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Lottie.asset(
      ImageRes.recordingAnimation,
      alignment: Alignment.centerLeft,
      height: 48,
      width: 48,
    );
  }
}
