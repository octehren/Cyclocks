import 'package:audioplayers/audioplayers.dart';
import 'package:cyclocks/helpers/audio_player_singleton.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('timer cues use the Android alarm and sonification route', () {
    final android = timerAlertAudioContext.android;

    expect(android.usageType, AndroidUsageType.alarm);
    expect(android.contentType, AndroidContentType.sonification);
    expect(android.audioFocus, AndroidAudioFocus.gainTransient);
    expect(android.isSpeakerphoneOn, isFalse);
  });
}
