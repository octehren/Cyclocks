// helpers/audio_player_singleton.dart
import 'package:audioplayers/audioplayers.dart';

class AudioPlayerSingleton {
  static final AudioPlayerSingleton _instance = AudioPlayerSingleton._internal();
  final AudioPlayer _player = AudioPlayer();
  
  factory AudioPlayerSingleton() => _instance;
  
  AudioPlayerSingleton._internal() {
    // Apply AudioContext immediately upon creation
    _configureAudioContext();
  }

  Future<void> _configureAudioContext() async {
    final AudioContext audioContext = AudioContext(
      // iOS: AudioContextIOS(
      //   category: AVAudioSessionCategory.playback,
      //   options: {
      //     AVAudioSessionOptions.mixWithOthers,
      //     AVAudioSessionOptions.duckOthers,
      //   },
      // ),
      android: AudioContextAndroid(
        isSpeakerphoneOn: true,
        stayAwake: true,
        contentType: AndroidContentType.music,
        usageType: AndroidUsageType.media,
        audioFocus: AndroidAudioFocus.gain,
      ),
    );

    // Apply strictly to THIS instance, not globally
    await _player.setAudioContext(audioContext);
  }
  
  // Main method to play sounds
  Future<void> playSound(String fileName, {bool loop = false}) async {
    // Ensure the player is stopped before changing source/mode
    await _player.stop();
    await _player.setReleaseMode(loop ? ReleaseMode.loop : ReleaseMode.stop);
    await _player.play(AssetSource('sounds/$fileName'));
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