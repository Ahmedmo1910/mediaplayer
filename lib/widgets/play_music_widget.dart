import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:mediaplayer/helper/audio_player_helper.dart';
import 'package:mediaplayer/widgets/lottie_animation.dart';
import 'package:mediaplayer/widgets/rotation_animation.dart';

class PlayMusicWidget extends StatefulWidget {
  const PlayMusicWidget({super.key});

  @override
  State<PlayMusicWidget> createState() => _PlayMusicWidgetState();
}

class _PlayMusicWidgetState extends State<PlayMusicWidget>
    with TickerProviderStateMixin {
  bool isPlaying = false;
  late AnimationController _lottieController;
  late AnimationController _rotationController;
  late Animation<double> _turnsAnim;

  @override
  void initState() {
    super.initState();
    _lottieController = AnimationController(vsync: this);
    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    );
    _turnsAnim = Tween(begin: 0.0, end: 1.0).animate(_rotationController);
  }

  void togglePlayPause() {
    if (isPlaying) {
      AudioPlayerHelper.pause();
      _lottieController.stop();
      _rotationController.stop();
    } else {
      AudioPlayerHelper.play();
      _lottieController
        ..reset()
        ..repeat();
      _rotationController
        ..reset()
        ..repeat();
    }
    setState(() => isPlaying = !isPlaying);
  }

  void playNext() {
    AudioPlayerHelper.next();
    _restartAnimations();
  }

  void playPrevious() {
    AudioPlayerHelper.previous();
    _restartAnimations();
  }

  void _restartAnimations() {
    _lottieController
      ..reset()
      ..repeat();
    _rotationController
      ..reset()
      ..repeat();
    setState(() => isPlaying = true);
  }

  @override
  void dispose() {
    _rotationController.dispose();
    _lottieController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Lottie.asset(
          'assets/animation/music.json',
          height: 150,
          controller: _lottieController,
        ),
        RotationAnimation(turns: _turnsAnim),
        SizedBox(height: 30),
        LottieAnimation(controller: _lottieController),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            IconButton(
              onPressed: playPrevious,
              icon: const Icon(
                Icons.skip_previous,
                size: 50,
                color: Colors.white,
              ),
            ),
            Container(
              height: 70,
              width: 70,
              decoration: BoxDecoration(
                color: Colors.white24,
                borderRadius: BorderRadius.circular(50),
              ),
              child: IconButton(
                onPressed: togglePlayPause,
                icon: Icon(
                  isPlaying ? Icons.pause : Icons.play_arrow,
                  size: 50,
                  color: Colors.white,
                ),
              ),
            ),
            IconButton(
              onPressed: playNext,
              icon: const Icon(Icons.skip_next, size: 50, color: Colors.white),
            ),
          ],
        ),
      ],
    );
  }
}
