import 'dart:math';

import 'package:flutter/material.dart';

class CyclockItemColors {
  const CyclockItemColors({
    required this.mainColor,
    required this.iconBackgroundColor,
  });

  final Color mainColor;
  final Color iconBackgroundColor;
}

const List<String> cyclockCycleColorNames = [
  'red',
  'green',
  'blue',
  'orange',
  'purple',
  'teal',
  'darkblue',
  'indigo',
  'brown',
  'deeporange',
];

const List<String> cyclockTimerColorNames = [
  'pink',
  'amber',
  'cyan',
  'lime',
  'lightblue',
  'lightgreen',
  'yellow',
  'deeppurple',
  'bluegrey',
  'grey',
  'red',
  'green',
  'blue',
  'orange',
  'purple',
  'teal',
];

Color cyclockColorFromName(String colorName) {
  return switch (colorName.toLowerCase()) {
    'red' => Colors.red,
    'green' => Colors.green,
    'blue' => Colors.blue,
    'pink' => Colors.pink,
    'grey' => Colors.grey,
    'orange' => Colors.orange,
    'purple' => Colors.purple,
    'teal' => Colors.teal,
    'amber' => Colors.amber,
    'darkblue' => Colors.blue.shade900,
    'indigo' => Colors.indigo,
    'brown' => Colors.brown,
    'deeporange' => Colors.deepOrange,
    'cyan' => Colors.cyan,
    'lime' => Colors.lime,
    'lightblue' => Colors.lightBlue,
    'lightgreen' => Colors.lightGreen,
    'yellow' => Colors.yellow,
    'deeppurple' => Colors.deepPurple,
    'bluegrey' => Colors.blueGrey,
    'black' => Colors.black87,
    _ => Colors.blue,
  };
}

String cyclockColorName(Color color) {
  for (final name in {
    ...cyclockCycleColorNames,
    ...cyclockTimerColorNames,
    'black',
  }) {
    if (cyclockColorFromName(name) == color) return name;
  }
  return 'blue';
}

double cyclockColorContrast(Color first, Color second) {
  final firstLuminance = first.computeLuminance();
  final secondLuminance = second.computeLuminance();
  final lighter = max(firstLuminance, secondLuminance);
  final darker = min(firstLuminance, secondLuminance);
  return (lighter + 0.05) / (darker + 0.05);
}

List<Color> contrastingTimerColors(Color cycleColor) {
  final contrasting = cyclockTimerColorNames
      .map(cyclockColorFromName)
      .where(
        (timerColor) =>
            timerColor != cycleColor &&
            cyclockColorContrast(timerColor, cycleColor) >= 1.7,
      )
      .toList();
  return contrasting.isEmpty
      ? cyclockTimerColorNames.map(cyclockColorFromName).toList()
      : contrasting;
}

Color randomCycleColor(Random random, {Color? excluding}) {
  final choices = cyclockCycleColorNames
      .map(cyclockColorFromName)
      .where((color) => color != excluding)
      .toList();
  return choices[random.nextInt(choices.length)];
}

Color randomTimerColor(Random random, Color cycleColor, {Color? excluding}) {
  final contrasting = contrastingTimerColors(
    cycleColor,
  ).where((color) => color != excluding).toList();
  return contrasting[random.nextInt(contrasting.length)];
}

CyclockItemColors cyclockItemColors(Iterable<String> colorNames) {
  final colorCounts = <String, int>{};
  for (final colorName in colorNames) {
    colorCounts[colorName] = (colorCounts[colorName] ?? 0) + 1;
  }

  final sorted = colorCounts.entries.toList()
    ..sort((first, second) => second.value.compareTo(first.value));
  if (sorted.isEmpty) {
    return const CyclockItemColors(
      mainColor: Colors.grey,
      iconBackgroundColor: Colors.blueGrey,
    );
  }

  return CyclockItemColors(
    mainColor: cyclockColorFromName(sorted.first.key),
    iconBackgroundColor: sorted.length > 1
        ? cyclockColorFromName(sorted[1].key)
        : Colors.white.withValues(alpha: 0.5),
  );
}

Color cyclockForegroundColor(Color background) {
  return ThemeData.estimateBrightnessForColor(background) == Brightness.dark
      ? Colors.white
      : Colors.black;
}
