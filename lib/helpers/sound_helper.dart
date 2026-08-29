import 'package:cyclocks/l10n/l10n.dart';

enum SoundType { timer, fuse, completion }

class AppSound {
  final String assetPath;
  final SoundType type;

  const AppSound({required this.assetPath, required this.type});

  bool get loops => type == SoundType.fuse;
}

class SoundHelper {
  static const List<AppSound> allSounds = [
    AppSound(assetPath: 'fuses/low_beep.wav', type: SoundType.fuse),
    AppSound(assetPath: 'fuses/fuseburn.wav', type: SoundType.fuse),
    AppSound(assetPath: 'fuses/teevea.wav', type: SoundType.fuse),
    AppSound(assetPath: 'timers/Tarzan.mp3', type: SoundType.timer),
    AppSound(assetPath: 'timers/cash.mp3', type: SoundType.timer),
    AppSound(assetPath: 'timers/ding_bellboy.wav', type: SoundType.timer),
    AppSound(
      assetPath: 'timers/ding_double_bellboy.wav',
      type: SoundType.timer,
    ),
    AppSound(assetPath: 'timers/mxylo2.wav', type: SoundType.timer),
    AppSound(assetPath: 'timers/powerup.wav', type: SoundType.timer),
    AppSound(assetPath: 'timers/rooster.wav', type: SoundType.timer),
    AppSound(assetPath: 'timers/scroll_003.ogg', type: SoundType.timer),
    AppSound(assetPath: 'timers/soundBallMedium.wav', type: SoundType.timer),
    AppSound(assetPath: 'timers/soundCountdown.wav', type: SoundType.timer),
    AppSound(assetPath: 'timers/soundGameOn.wav', type: SoundType.timer),
    AppSound(assetPath: 'timers/soundHitCrowdCheer.wav', type: SoundType.timer),
    AppSound(
      assetPath: 'completion_cues/longbell.wav',
      type: SoundType.completion,
    ),
    AppSound(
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
    return assetPath.split('/').last;
  }

  static String getLocalizedDisplayName(
    AppLocalizations localizations,
    String assetPath,
  ) {
    final sound = getByAssetPath(assetPath);
    if (sound == null) return assetPath;
    return switch (sound.assetPath) {
      'fuses/low_beep.wav' => localizations.soundAlert,
      'fuses/fuseburn.wav' => localizations.soundFuseBurn,
      'fuses/teevea.wav' => localizations.soundStaticTv,
      'timers/Tarzan.mp3' => localizations.soundTarzan,
      'timers/cash.mp3' => localizations.soundCashRegister,
      'timers/ding_bellboy.wav' => localizations.soundDing,
      'timers/ding_double_bellboy.wav' => localizations.soundDoubleDing,
      'timers/mxylo2.wav' => localizations.soundXylophone,
      'timers/powerup.wav' => localizations.soundPowerup,
      'timers/rooster.wav' => localizations.soundRooster,
      'timers/scroll_003.ogg' => localizations.soundScroll,
      'timers/soundBallMedium.wav' => localizations.soundUnfolding,
      'timers/soundCountdown.wav' => localizations.soundBeepThree,
      'timers/soundGameOn.wav' => localizations.soundGameOn,
      'timers/soundHitCrowdCheer.wav' => localizations.soundHitCrowdCheers,
      'completion_cues/longbell.wav' => localizations.soundLongBell,
      'completion_cues/VictoryFanfare(RemembertoCreditAuthor).wav' =>
        localizations.soundVictoryFanfare,
      _ => sound.assetPath.split('/').last,
    };
  }
}
