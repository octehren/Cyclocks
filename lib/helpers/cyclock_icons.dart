import 'package:flutter/material.dart';

class CyclockIconOption {
  const CyclockIconOption({
    required this.id,
    required this.label,
    required this.icon,
  });

  final String id;
  final String label;
  final IconData icon;
}

const List<CyclockIconOption> cyclockIconOptions = [
  CyclockIconOption(id: 'timer', label: 'Timer', icon: Icons.timer_rounded),
  CyclockIconOption(id: 'tomato', label: 'Tomato', icon: Icons.circle_rounded),
  CyclockIconOption(
    id: 'pomodoro_short',
    label: 'Pomodoro — short',
    icon: Icons.alarm_rounded,
  ),
  CyclockIconOption(
    id: 'pomodoro_long',
    label: 'Pomodoro — long',
    icon: Icons.hourglass_bottom_rounded,
  ),
  CyclockIconOption(
    id: 'stretching',
    label: 'Stretching',
    icon: Icons.accessibility_new_rounded,
  ),
  CyclockIconOption(
    id: 'cardio',
    label: 'Cardio',
    icon: Icons.directions_run_rounded,
  ),
  CyclockIconOption(
    id: 'strength',
    label: 'Strength',
    icon: Icons.fitness_center_rounded,
  ),
  CyclockIconOption(
    id: 'focus',
    label: 'Focus',
    icon: Icons.center_focus_strong_rounded,
  ),
  CyclockIconOption(id: 'study', label: 'Study', icon: Icons.menu_book_rounded),
  CyclockIconOption(
    id: 'meditation',
    label: 'Meditation',
    icon: Icons.self_improvement_rounded,
  ),
  CyclockIconOption(id: 'break', label: 'Break', icon: Icons.coffee_rounded),
  CyclockIconOption(
    id: 'music',
    label: 'Music',
    icon: Icons.music_note_rounded,
  ),
  CyclockIconOption(
    id: 'chores',
    label: 'Chores',
    icon: Icons.cleaning_services_rounded,
  ),
];

CyclockIconOption cyclockIconFromId(String id) => cyclockIconOptions.firstWhere(
  (option) => option.id == id,
  orElse: () => cyclockIconOptions.first,
);

class CyclockIconGlyph extends StatelessWidget {
  const CyclockIconGlyph({
    super.key,
    required this.iconId,
    this.color,
    this.size = 24,
    this.semanticLabel,
  });

  final String iconId;
  final Color? color;
  final double size;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    if (iconId != 'tomato') {
      return Icon(
        cyclockIconFromId(iconId).icon,
        color: color,
        size: size,
        semanticLabel: semanticLabel,
      );
    }

    return Semantics(
      label: semanticLabel ?? 'Tomato',
      child: SizedBox.square(
        dimension: size,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Icon(Icons.circle_rounded, color: color, size: size * 0.8),
            Positioned(
              top: 0,
              child: Icon(Icons.eco_rounded, color: color, size: size * 0.45),
            ),
          ],
        ),
      ),
    );
  }
}
