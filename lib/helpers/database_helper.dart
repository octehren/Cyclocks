import 'package:drift/drift.dart';
import 'package:cyclocks/data/database.dart';
import 'package:cyclocks/l10n/l10n.dart';

class DatabaseHelper {
  static Future<void> initializeDefaultCyclocks(
    AppDatabase db, {
    AppLocalizations? localizations,
  }) async {
    final l10n = localizations ?? englishLocalizations;
    final existing = await db.cyclocksDao.getAllCyclocks();
    if (existing.isNotEmpty) return;
    final createdAt = DateTime.now().toUtc().millisecondsSinceEpoch;

    // --- 1. Pomodoro ---
    // 60s Fuse -> [Work, Short] x3 -> [Work, Long] x1
    final pomodoroId = await db.cyclocksDao.insertCyclock(
      CyclocksCompanion(
        name: Value(l10n.pomodoro),
        lastEditedAt: Value(createdAt),
        colorPalette: const Value('red,green'),
        icon: const Value('tomato'),
        completionCue: const Value('completion_cues/longbell.wav'),
        // Fuse properties
        hasFuse: const Value(true),
        fuseDuration: const Value(60),
        fuseSound: const Value('fuses/fuseburn.wav'),
      ),
    );

    // Cycle 1: 3x Work + Short Break
    await _createCycle(db, pomodoroId, 0, l10n.defaultCoreIntervals, 3, "red", [
      _makeStage(0, l10n.defaultWorkName, 25 * 60, 'red', 'timers/rooster.wav'),
      _makeStage(
        1,
        l10n.defaultShortBreak,
        5 * 60,
        'green',
        'timers/ding_bellboy.wav',
      ),
    ]);

    // Cycle 2: 1x Work + Long Break
    await _createCycle(db, pomodoroId, 1, l10n.defaultFinalSet, 1, "green", [
      _makeStage(0, l10n.defaultWorkName, 25 * 60, 'red', 'timers/rooster.wav'),
      _makeStage(
        1,
        l10n.defaultLongBreak,
        30 * 60,
        'green',
        'timers/ding_double_bellboy.wav',
      ),
    ]);

    // --- 2. Squats ---
    // 10s Fuse -> [Exercise, Rest] x2 -> [Exercise] x1
    final squatsId = await db.cyclocksDao.insertCyclock(
      CyclocksCompanion(
        name: Value(l10n.squats),
        lastEditedAt: Value(createdAt),
        colorPalette: const Value('darkblue,grey'),
        icon: const Value('strength'),
        completionCue: const Value('completion_cues/longbell.wav'),
        // Fuse properties
        hasFuse: const Value(true),
        fuseDuration: const Value(10),
        fuseSound: const Value('fuses/fuseburn.wav'),
      ),
    );

    await _createCycle(db, squatsId, 0, l10n.defaultSets, 2, "darkblue", [
      _makeStage(
        0,
        l10n.defaultExercise,
        2 * 60,
        'darkblue',
        'timers/powerup.wav',
      ),
      _makeStage(
        1,
        l10n.defaultRest,
        30,
        'grey',
        'timers/ding_double_bellboy.wav',
      ),
    ]);

    await _createCycle(db, squatsId, 1, l10n.defaultFinalBurn, 1, "darkblue", [
      _makeStage(
        0,
        l10n.defaultExercise,
        2 * 60,
        'darkblue',
        'timers/ding_double_bellboy.wav',
      ),
    ]);
  }

  static Future<void> _createCycle(
    AppDatabase db,
    int cyclockId,
    int order,
    String name,
    int repeats,
    String bgColor,
    List<TimerStagesCompanion> stages,
  ) async {
    final cycleId = await db.cyclesDao.insertCycle(
      CyclesCompanion(
        cyclockId: Value(cyclockId),
        orderIndex: Value(order),
        name: Value(name),
        repeatCount: Value(repeats),
        backgroundColor: Value(bgColor),
      ),
    );

    for (var stage in stages) {
      await db.timerStagesDao.insertTimerStage(
        stage.copyWith(cycleId: Value(cycleId)),
      );
    }
  }

  static TimerStagesCompanion _makeStage(
    int order,
    String name,
    int duration,
    String color,
    String sound,
  ) {
    return TimerStagesCompanion(
      orderIndex: Value(order),
      name: Value(name),
      durationSeconds: Value(duration),
      color: Value(color),
      sound: Value(sound),
      cycleId: const Value(0), // Placeholder, filled in _createCycle
    );
  }
}
