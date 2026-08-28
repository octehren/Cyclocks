import 'package:flutter/material.dart';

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
    'black' => Colors.black87,
    _ => Colors.blue,
  };
}

Color cyclockForegroundColor(Color background) {
  return ThemeData.estimateBrightnessForColor(background) == Brightness.dark
      ? Colors.white
      : Colors.black;
}
