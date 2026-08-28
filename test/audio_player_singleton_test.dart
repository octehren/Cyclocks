import 'package:audioplayers/audioplayers.dart';
import 'package:cyclocks/helpers/audio_player_singleton.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('timer alert audio context', () {
    test('uses the Android alarm and sonification route', () {
      final context = timerAlertAudioContextForPlatform(
        TargetPlatform.android,
        isWeb: false,
      );
      final android = context!.android;

      expect(android.usageType, AndroidUsageType.alarm);
      expect(android.contentType, AndroidContentType.sonification);
      expect(android.audioFocus, AndroidAudioFocus.gainTransient);
      expect(android.isSpeakerphoneOn, isFalse);
    });

    test('does not call unsupported audio-context APIs on Linux', () {
      expect(
        timerAlertAudioContextForPlatform(TargetPlatform.linux, isWeb: false),
        isNull,
      );
    });

    test('does not apply the native Android route on Android web', () {
      expect(
        timerAlertAudioContextForPlatform(TargetPlatform.android, isWeb: true),
        isNull,
      );
    });
  });
}
