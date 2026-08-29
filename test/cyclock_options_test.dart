import 'dart:math';

import 'package:cyclocks/helpers/cyclock_colors.dart';
import 'package:cyclocks/helpers/cyclock_icons.dart';
import 'package:cyclocks/helpers/sound_helper.dart';
import 'package:cyclocks/l10n/l10n.dart';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'sound choices are categorized by their asset folders and bundled',
    () async {
      expect(SoundHelper.fuseSounds, isNotEmpty);
      expect(SoundHelper.timerSounds, isNotEmpty);
      expect(SoundHelper.completionCues, isNotEmpty);
      expect(
        SoundHelper.allSounds.map((sound) => sound.assetPath).toSet(),
        hasLength(SoundHelper.allSounds.length),
      );

      for (final sound in SoundHelper.allSounds) {
        final expectedFolder = switch (sound.type) {
          SoundType.fuse => 'fuses/',
          SoundType.timer => 'timers/',
          SoundType.completion => 'completion_cues/',
        };
        expect(sound.assetPath, startsWith(expectedFolder));
        final data = await rootBundle.load('assets/sounds/${sound.assetPath}');
        expect(data.lengthInBytes, greaterThan(0));
      }
    },
  );

  test('legacy filenames resolve to categorized asset paths', () {
    expect(SoundHelper.resolveAssetPath('fuseburn.wav'), 'fuses/fuseburn.wav');
    expect(SoundHelper.resolveAssetPath('rooster.wav'), 'timers/rooster.wav');
  });

  test('random timer colors contrast with their cycle color', () {
    final random = Random(7);
    expect(cyclockCycleColorNames.length, greaterThanOrEqualTo(10));
    expect(cyclockTimerColorNames.length, greaterThanOrEqualTo(12));

    for (final cycleName in cyclockCycleColorNames) {
      final cycleColor = cyclockColorFromName(cycleName);
      final timerColor = randomTimerColor(random, cycleColor);
      expect(timerColor, isNot(cycleColor));
      expect(
        cyclockColorContrast(timerColor, cycleColor),
        greaterThanOrEqualTo(1.7),
      );
    }
  });

  test('icon choices include requested activity concepts', () {
    final ids = cyclockIconOptions.map((option) => option.id);
    expect(
      ids,
      containsAll([
        'tomato',
        'pomodoro_short',
        'pomodoro_long',
        'stretching',
        'cardio',
      ]),
    );
    expect(cyclockIconOptions.length, greaterThanOrEqualTo(10));
    expect(
      localizedCyclockIconLabel(englishLocalizations, 'pomodoro_short'),
      'Clock',
    );
    expect(
      localizedCyclockIconLabel(englishLocalizations, 'pomodoro_long'),
      'Hourglass',
    );
  });

  test('Cyclock item colors use the most frequent pair', () {
    final colors = cyclockItemColors([
      'red',
      'green',
      'red',
      'green',
      'red',
      'blue',
    ]);

    expect(colors.mainColor, Colors.red);
    expect(colors.iconBackgroundColor, Colors.green);
  });
}
