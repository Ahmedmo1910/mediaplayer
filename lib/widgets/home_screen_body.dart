import 'package:flutter/material.dart';
import 'package:mediaplayer/widgets/play_music_widget.dart';

class HomeScreenBody extends StatelessWidget {
  const HomeScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xFFcaf0f6),
                Color(0xFFa9c9dd),
                Color(0xFF88a2c4),
                Color(0xFF677bab),
                Color(0xFF475492),
                Color(0xFF262d79),
                Color(0xFF03045e),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              stops: [0.0, 0.1, 0.3, 0.5, 0.7, 0.9, 1.0],
            ),
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 175,
          child: Column(children: [PlayMusicWidget()]),
        ),
      ],
    );
  }
}
