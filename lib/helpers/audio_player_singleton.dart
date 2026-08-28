// helpers/audio_player_singleton.dart
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';

/// Timer cues are alarms rather than media. Android uses this context to route
/// them through the alarm stream instead of the often-quieter music stream.
const AudioContext timerAlertAudioContext = AudioContext(
  android: AudioContextAndroid(
    stayAwake: true,
    contentType: AndroidContentType.sonification,
    usageType: AndroidUsageType.alarm,
    audioFocus: AndroidAudioFocus.gainTransient,
  ),
);

AudioContext? timerAlertAudioContextForPlatform(
  TargetPlatform platform, {
  required bool isWeb,
}) {
  if (isWeb || platform != TargetPlatform.android) return null;
  return timerAlertAudioContext;
}

class AudioPlayerSingleton {
  static final AudioPlayerSingleton _instance =
      AudioPlayerSingleton._internal();
  final AudioPlayer _player = AudioPlayer();

  factory AudioPlayerSingleton() => _instance;

  AudioPlayerSingleton._internal();

  Future<void> playSound(String fileName, {bool loop = false}) async {
    await _player.stop();
    await _player.setReleaseMode(loop ? ReleaseMode.loop : ReleaseMode.stop);
    await _player.play(
      AssetSource('sounds/$fileName'),
      ctx: timerAlertAudioContextForPlatform(
        defaultTargetPlatform,
        isWeb: kIsWeb,
      ),
    );
  }

  AudioPlayer get player => _player;

  Future<void> stop() async {
    await _player.stop();
  }

  Future<void> pause() async {
    await _player.pause();
  }

  Future<void> resume() async {
    await _player.resume();
  }
}
