import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class LottieAnimation extends StatelessWidget {
  final AnimationController controller;

  const LottieAnimation({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Lottie.asset(
      'assets/animation/player.json',
      height: 100,
      controller: controller,
      onLoaded: (composition) {
        controller.duration = composition.duration;
      },
    );
  }
}
