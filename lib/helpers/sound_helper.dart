enum SoundType { timer, fuse, completion }

class AppSound {
  final String name;
  final String assetPath;
  final SoundType type;

  const AppSound({
    required this.name,
    required this.assetPath,
    required this.type,
  });

  bool get loops => type == SoundType.fuse;
}

class SoundHelper {
  static const List<AppSound> allSounds = [
    AppSound(
      name: 'Alert',
      assetPath: 'fuses/low_beep.wav',
      type: SoundType.fuse,
    ),
    AppSound(
      name: 'Fuse Burn',
      assetPath: 'fuses/fuseburn.wav',
      type: SoundType.fuse,
    ),
    AppSound(
      name: 'Static TV',
      assetPath: 'fuses/teevea.wav',
      type: SoundType.fuse,
    ),
    AppSound(
      name: 'Tarzan',
      assetPath: 'timers/Tarzan.mp3',
      type: SoundType.timer,
    ),
    AppSound(
      name: 'Cash Register',
      assetPath: 'timers/cash.mp3',
      type: SoundType.timer,
    ),
    AppSound(
      name: 'Ding',
      assetPath: 'timers/ding_bellboy.wav',
      type: SoundType.timer,
    ),
    AppSound(
      name: 'Double Ding',
      assetPath: 'timers/ding_double_bellboy.wav',
      type: SoundType.timer,
    ),
    AppSound(
      name: 'Xylophone',
      assetPath: 'timers/mxylo2.wav',
      type: SoundType.timer,
    ),
    AppSound(
      name: 'Powerup',
      assetPath: 'timers/powerup.wav',
      type: SoundType.timer,
    ),
    AppSound(
      name: 'Rooster',
      assetPath: 'timers/rooster.wav',
      type: SoundType.timer,
    ),
    AppSound(
      name: 'Scroll',
      assetPath: 'timers/scroll_003.ogg',
      type: SoundType.timer,
    ),
    AppSound(
      name: 'Unfolding',
      assetPath: 'timers/soundBallMedium.wav',
      type: SoundType.timer,
    ),
    AppSound(
      name: 'Beep x3',
      assetPath: 'timers/soundCountdown.wav',
      type: SoundType.timer,
    ),
    AppSound(
      name: 'Game On!',
      assetPath: 'timers/soundGameOn.wav',
      type: SoundType.timer,
    ),
    AppSound(
      name: 'Hit, Crowd Cheers',
      assetPath: 'timers/soundHitCrowdCheer.wav',
      type: SoundType.timer,
    ),
    AppSound(
      name: 'Long Bell',
      assetPath: 'completion_cues/longbell.wav',
      type: SoundType.completion,
    ),
    AppSound(
      name: 'Victory Fanfare',
      assetPath: 'completion_cues/VictoryFanfare(RemembertoCreditAuthor).wav',
      type: SoundType.completion,
    ),
  ];

  static List<AppSound> get timerSounds =>
      allSounds.where((sound) => sound.type == SoundType.timer).toList();

  static List<AppSound> get fuseSounds =>
      allSounds.where((sound) => sound.type == SoundType.fuse).toList();

  static List<AppSound> get completionCues =>
      allSounds.where((sound) => sound.type == SoundType.completion).toList();

  /// Finds categorized paths and legacy bare filenames from older local DBs.
  static AppSound? getByAssetPath(String assetPath) {
    for (final sound in allSounds) {
      if (sound.assetPath == assetPath ||
          sound.assetPath.split('/').last == assetPath) {
        return sound;
      }
    }
    return null;
  }

  static String resolveAssetPath(String storedValue) =>
      getByAssetPath(storedValue)?.assetPath ?? storedValue;

  static String getDisplayName(String assetPath) {
    final sound = getByAssetPath(assetPath);
    return sound?.name ?? assetPath.split('/').last;
  }
}
