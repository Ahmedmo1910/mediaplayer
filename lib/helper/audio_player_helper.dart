import 'package:audioplayers/audioplayers.dart';

class AudioPlayerHelper {
  static final _player = AudioPlayer();
  static int _currentIndex = 0;

  static final List<String> _playlist = [
    "sounds/sound1.mp3",
    "sounds/sound2.mp3",
    "sounds/sound3.mp3",
  ];

  static Future<void> play() async {
    await _player.play(AssetSource(_playlist[_currentIndex]));
  }

  static Future<void> pause() async {
    await _player.pause();
  }

  static Future<void> next() async {
    _currentIndex = (_currentIndex + 1) % _playlist.length;
    await play();
  }

  static Future<void> previous() async {
    _currentIndex = (_currentIndex - 1 + _playlist.length) % _playlist.length;
    await play();
  }
}
