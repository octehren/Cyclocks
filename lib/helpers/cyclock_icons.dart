import 'package:flutter/material.dart';
import 'package:cyclocks/l10n/l10n.dart';

class CyclockIconOption {
  const CyclockIconOption({required this.id, required this.icon});

  final String id;
  final IconData icon;
}

const List<CyclockIconOption> cyclockIconOptions = [
  CyclockIconOption(id: 'timer', icon: Icons.timer_rounded),
  CyclockIconOption(id: 'tomato', icon: Icons.circle_rounded),
  CyclockIconOption(id: 'pomodoro_short', icon: Icons.alarm_rounded),
  CyclockIconOption(id: 'pomodoro_long', icon: Icons.hourglass_bottom_rounded),
  CyclockIconOption(id: 'stretching', icon: Icons.accessibility_new_rounded),
  CyclockIconOption(id: 'cardio', icon: Icons.directions_run_rounded),
  CyclockIconOption(id: 'strength', icon: Icons.fitness_center_rounded),
  CyclockIconOption(id: 'focus', icon: Icons.center_focus_strong_rounded),
  CyclockIconOption(id: 'study', icon: Icons.menu_book_rounded),
  CyclockIconOption(id: 'meditation', icon: Icons.self_improvement_rounded),
  CyclockIconOption(id: 'break', icon: Icons.coffee_rounded),
  CyclockIconOption(id: 'music', icon: Icons.music_note_rounded),
  CyclockIconOption(id: 'chores', icon: Icons.cleaning_services_rounded),
];

CyclockIconOption cyclockIconFromId(String id) => cyclockIconOptions.firstWhere(
  (option) => option.id == id,
  orElse: () => cyclockIconOptions.first,
);

String localizedCyclockIconLabel(AppLocalizations localizations, String id) =>
    switch (id) {
      'tomato' => localizations.iconTomato,
      'pomodoro_short' => localizations.iconClock,
      'pomodoro_long' => localizations.iconHourglass,
      'stretching' => localizations.iconStretching,
      'cardio' => localizations.iconCardio,
      'strength' => localizations.iconStrength,
      'focus' => localizations.iconFocus,
      'study' => localizations.iconStudy,
      'meditation' => localizations.iconMeditation,
      'break' => localizations.iconBreak,
      'music' => localizations.iconMusic,
      'chores' => localizations.iconChores,
      _ => localizations.iconTimer,
    };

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
      label: semanticLabel ?? context.l10n.iconTomato,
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
