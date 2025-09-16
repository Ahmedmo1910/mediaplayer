import 'package:flutter/material.dart';

class RotationAnimation extends StatelessWidget {
  final Animation<double> turns;

  const RotationAnimation({super.key, required this.turns});

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: turns,
      child: Container(
        height: 350,
        width: 350,
        decoration: BoxDecoration(
          color: Color(0xFF262d79),
          borderRadius: BorderRadius.circular(200),
        ),
        child: Icon(
          Icons.music_note_rounded,
          size: 150,
          color: Colors.white,
        ),
      ),
      
    );
  }
}
