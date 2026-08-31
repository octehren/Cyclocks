import 'package:cyclocks/data/database.dart';
import 'package:cyclocks/helpers/cyclock_colors.dart';
import 'package:cyclocks/helpers/timer_engine.dart';
import 'package:cyclocks/l10n/l10n.dart';
import 'package:flutter/foundation.dart';

typedef CyclockTimerEngineFactory = CyclockTimerEngine Function();

class CyclockSessionStage {
  const CyclockSessionStage({required this.stage, required this.cycleColor});

  final TimerStage stage;
  final String cycleColor;
}

class CyclockSessionController extends ChangeNotifier {
  CyclockSessionController({
    required AppDatabase database,
    CyclockTimerEngineFactory? timerEngineFactory,
  }) : _database = database,
       _timerEngineFactory = timerEngineFactory ?? TimerEngine.new;

  final AppDatabase _database;
  final CyclockTimerEngineFactory _timerEngineFactory;

  CyclockTimerEngine? _timerEngine;
  Cyclock? _activeCyclock;
  CyclockItemColors? _activeCyclockColors;
  List<CyclockSessionStage> _stages = const [];
  int _currentStageIndex = 0;
  int _remainingSeconds = 0;
  int _currentCycle = 0;
  int _completionSerial = 0;
  int _loadGeneration = 0;
  bool _isLoading = false;
  bool _isRunning = false;
  bool _isPaused = false;

  Cyclock? get activeCyclock => _activeCyclock;
  CyclockItemColors? get activeCyclockColors => _activeCyclockColors;
  List<CyclockSessionStage> get stages => List.unmodifiable(_stages);
  int get currentStageIndex => _currentStageIndex;
  int get remainingSeconds => _remainingSeconds;
  int get currentCycle => _currentCycle;
  int get completionSerial => _completionSerial;
  bool get isLoading => _isLoading;
  bool get isRunning => _isRunning;
  bool get isPaused => _isPaused;
  bool get hasPreparedCyclock => _timerEngine != null && _stages.isNotEmpty;
  bool get hasActiveCyclock => hasPreparedCyclock && (_isRunning || _isPaused);
  bool get canGoPrevious => hasActiveCyclock && _currentStageIndex > 0;
  bool get canGoNext =>
      hasActiveCyclock && _currentStageIndex + 1 < _stages.length;

  TimerStage? get currentStage {
    if (_stages.isEmpty || _currentStageIndex >= _stages.length) return null;
    return _stages[_currentStageIndex].stage;
  }

  String? get currentCycleColor {
    if (_stages.isEmpty || _currentStageIndex >= _stages.length) return null;
    return _stages[_currentStageIndex].cycleColor;
  }

  Future<void> prepareCyclock(
    Cyclock cyclock, {
    AppLocalizations? localizations,
  }) async {
    final l10n = localizations ?? englishLocalizations;
    // Preserve a live session when its route is reopened, but reload an idle
    // preparation so database edits to the same Cyclock ID are not cached.
    if (_activeCyclock?.id == cyclock.id &&
        _timerEngine != null &&
        hasActiveCyclock) {
      return;
    }

    final generation = ++_loadGeneration;
    _isLoading = true;

    final flattened = <CyclockSessionStage>[];
    if (cyclock.hasFuse) {
      flattened.add(
        CyclockSessionStage(
          stage: TimerStage(
            id: -1,
            cycleId: -1,
            orderIndex: -1,
            name: l10n.fuse,
            durationSeconds: cyclock.fuseDuration,
            color: 'red',
            sound: cyclock.fuseSound,
          ),
          cycleColor: 'black',
        ),
      );
    }

    final appearanceColorNames = <String>[];
    final cycles = await _database.cyclesDao.getCyclesForCyclock(cyclock.id);
    var syntheticStageId = -2;
    for (final cycle in cycles) {
      appearanceColorNames.add(cycle.backgroundColor);
      final cycleStages = await _database.timerStagesDao.getStagesForCycle(
        cycle.id,
      );
      appearanceColorNames.addAll(cycleStages.map((stage) => stage.color));
      for (var repeat = 0; repeat < cycle.repeatCount; repeat++) {
        for (final stage in cycleStages) {
          flattened.add(
            CyclockSessionStage(
              stage: stage,
              cycleColor: cycle.backgroundColor,
            ),
          );
        }
        final isLastLoop = repeat == cycle.repeatCount - 1;
        if (cycle.hasInterCycleFuse &&
            cycle.repeatCount >= 2 &&
            (!isLastLoop || cycle.fuseAfterLastLoop)) {
          flattened.add(
            CyclockSessionStage(
              stage: TimerStage(
                id: syntheticStageId--,
                cycleId: cycle.id,
                orderIndex: cycleStages.length,
                name: l10n.interCycleFuseStage,
                durationSeconds: cycle.interCycleFuseDuration,
                color: 'amber',
                sound: cycle.interCycleFuseSound,
              ),
              cycleColor: 'black',
            ),
          );
        }
      }
    }

    flattened.add(
      CyclockSessionStage(
        stage: TimerStage(
          id: syntheticStageId,
          cycleId: -1,
          orderIndex: flattened.length,
          name: l10n.end,
          durationSeconds: 0,
          color: 'black',
          sound: cyclock.completionCue,
        ),
        cycleColor: 'black',
      ),
    );

    if (generation != _loadGeneration) return;

    _timerEngine?.dispose();
    final engine = _timerEngineFactory();
    if (engine case CyclockTimerEngineLocalizer localizableEngine) {
      localizableEngine.configureLocalizations(l10n);
    }
    _timerEngine = engine;
    _activeCyclock = cyclock;
    _activeCyclockColors = cyclockItemColors(appearanceColorNames);
    _stages = flattened;
    _currentStageIndex = 0;
    _remainingSeconds = flattened.isEmpty
        ? 0
        : flattened.first.stage.durationSeconds;
    _currentCycle = 0;
    _isRunning = false;
    _isPaused = false;
    _isLoading = false;

    engine.initialize(
      flattened.map((entry) => entry.stage).toList(growable: false),
      cyclockName: cyclock.name,
    );
    _attachEngineCallbacks(engine);
    notifyListeners();
  }

  void _attachEngineCallbacks(CyclockTimerEngine engine) {
    engine.onTick = (stageIndex, remainingSeconds) {
      _currentStageIndex = stageIndex % _stages.length;
      _remainingSeconds = remainingSeconds;
      notifyListeners();
    };
    engine.onCycleComplete = () {
      _currentCycle = engine.currentCycle;
      notifyListeners();
    };
    engine.onRunningStateChanged = (isRunning, isPaused) {
      _isRunning = isRunning;
      _isPaused = isPaused;
      _currentStageIndex = _stages.isEmpty
          ? 0
          : engine.currentStageIndex.clamp(0, _stages.length - 1);
      _remainingSeconds = engine.remainingSeconds;
      notifyListeners();
    };
    engine.onAllCyclesComplete = () {
      _isRunning = false;
      _isPaused = false;
      _completionSerial++;
      notifyListeners();
    };
  }

  void start() => _timerEngine?.start();
  void pause() => _timerEngine?.pause();
  void resume() => _timerEngine?.resume();

  void togglePlayPause() {
    if (_isRunning) {
      pause();
    } else if (_isPaused) {
      resume();
    }
  }

  void stop() {
    _timerEngine?.stop();
    _currentStageIndex = 0;
    _remainingSeconds = _stages.isEmpty
        ? 0
        : _stages.first.stage.durationSeconds;
    _currentCycle = 0;
    _isRunning = false;
    _isPaused = false;
    notifyListeners();
  }

  void jumpToStep(int index) {
    if (index < 0 || index >= _stages.length) return;
    _timerEngine?.jumpToStep(index);
    _currentStageIndex = index;
    _remainingSeconds = _stages[index].stage.durationSeconds;
    notifyListeners();
  }

  void previousStep() {
    if (canGoPrevious) jumpToStep(_currentStageIndex - 1);
  }

  void nextStep() {
    if (canGoNext) jumpToStep(_currentStageIndex + 1);
  }

  @override
  void dispose() {
    _loadGeneration++;
    _timerEngine?.dispose();
    super.dispose();
  }
}
