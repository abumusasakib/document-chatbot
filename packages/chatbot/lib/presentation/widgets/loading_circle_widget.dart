import 'package:chatbot/core/constants/image_res.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class LoadingCircleAnimationWidget extends StatelessWidget {
  const LoadingCircleAnimationWidget({
    super.key,
    this.isGreen = true,
    this.height = 50,
    this.width = double.infinity,
  });
  final bool isGreen;
  final double height;
  final double width;

  @override
  Widget build(BuildContext context) {
    final path = isGreen
        ? ImageRes.loadingGreenCircleAnimation
        : ImageRes.loadingWhiteCircleAnimation;
    return Lottie.asset(path, height: height, width: width, fit: BoxFit.contain);
  }
}
