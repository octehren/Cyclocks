import 'dart:async';
import 'package:cyclocks/data/database.dart';
import 'package:cyclocks/helpers/cyclock_notification_service.dart';
import 'package:cyclocks/helpers/sound_helper.dart';
import 'package:wakelock_plus/wakelock_plus.dart';
import 'package:cyclocks/helpers/audio_player_singleton.dart';
import 'package:flutter/foundation.dart';
import 'package:cyclocks/l10n/l10n.dart';

abstract interface class CyclockWakeLock {
  Future<void> enable();
  Future<void> disable();
}

class SystemCyclockWakeLock implements CyclockWakeLock {
  const SystemCyclockWakeLock();

  @override
  Future<void> enable() => WakelockPlus.enable();

  @override
  Future<void> disable() => WakelockPlus.disable();
}

abstract interface class CyclockTimerEngine {
  int get currentCycle;
  int get currentStageIndex;
  int get remainingSeconds;
  bool get isRunning;
  bool get isPaused;

  set onTick(Function(int stageIndex, int remainingSeconds)? callback);
  set onStageComplete(Function(int stageIndex)? callback);
  set onAllCyclesComplete(Function()? callback);
  set onCycleComplete(Function()? callback);
  set onRunningStateChanged(Function(bool isRunning, bool isPaused)? callback);

  void initialize(
    List<TimerStage> stages, {
    required String completionCue,
    String cyclockName = 'Cyclock',
  });
  void start();
  void pause();
  void resume();
  void stop();
  void jumpToStep(int index);
  void dispose();
}

abstract interface class CyclockTimerEngineLocalizer {
  void configureLocalizations(AppLocalizations localizations);
}

class TimerEngine implements CyclockTimerEngine, CyclockTimerEngineLocalizer {
  TimerEngine({
    CyclockNotifications? notifications,
    CyclockAudioPlayer? audioPlayer,
    CyclockWakeLock? wakeLock,
  }) : _notifications = notifications ?? cyclockNotificationService,
       _audioPlayer = audioPlayer ?? AudioPlayerSingleton(),
       _wakeLock = wakeLock ?? const SystemCyclockWakeLock() {
    _notificationActionSubscription = _notifications.actions.listen((action) {
      switch (action) {
        case CyclockNotificationAction.pause:
          if (_isRunning) pause();
          break;
        case CyclockNotificationAction.resume:
          if (_isPaused) resume();
          break;
      }
    });
  }

  final CyclockAudioPlayer _audioPlayer;
  final CyclockWakeLock _wakeLock;
  final CyclockNotifications _notifications;
  late final StreamSubscription<CyclockNotificationAction>
  _notificationActionSubscription;
  Timer? _currentTimer;
  int _remainingSeconds = 0;
  List<TimerStage> _stages = [];
  int _currentStageIndex = 0;
  int _currentCycle = 0;
  bool _isRunning = false;
  bool _isPaused = false;
  DateTime? _stageEndTime;
  String _cyclockName = 'Cyclock';
  String _completionCue = 'completion_cues/longbell.wav';
  AppLocalizations _localizations = englishLocalizations;

  @override
  void configureLocalizations(AppLocalizations localizations) {
    _localizations = localizations;
  }

  Function(int stageIndex, int remainingSeconds)? onTick;
  Function(int stageIndex)? onStageComplete;
  Function()? onAllCyclesComplete;
  Function()? onCycleComplete;
  Function(bool isRunning, bool isPaused)? onRunningStateChanged;

  // Getters
  @override
  int get currentCycle => _currentCycle;
  @override
  int get currentStageIndex => _currentStageIndex;
  @override
  int get remainingSeconds => _remainingSeconds;
  @override
  bool get isRunning => _isRunning;
  @override
  bool get isPaused => _isPaused;

  @override
  void initialize(
    List<TimerStage> stages, {
    required String completionCue,
    String cyclockName = 'Cyclock',
  }) {
    _stages = stages;
    _cyclockName = cyclockName;
    _completionCue = completionCue;
    _currentCycle = 0;
    _currentStageIndex = 0;
    _isRunning = false;
    _isPaused = false;

    if (_stages.isNotEmpty) {
      _remainingSeconds = _stages.first.durationSeconds;
    }
  }

  @override
  void start() {
    if (_stages.isEmpty || _isRunning) return;

    _isRunning = true;
    _isPaused = false;
    _notifyRunningStateChanged();

    // ENABLE WAKELOCK: Keep screen on while timer runs
    _runWakelockTask(_wakeLock.enable());

    // Play sound immediately when starting/resuming a stage
    _playCurrentStageSound();
    _startTicker();
  }

  @override
  void pause() {
    if (!_isRunning) return;
    _currentTimer?.cancel();
    _audioPlayer.pause(); // Pause audio if it's a loop
    _isRunning = false;
    _isPaused = true;
    _stageEndTime = null;
    _notifyRunningStateChanged();
    // CANCEL ANY PENDING ALARM
    _runNotificationTask(_notifications.cancelStageEnd());
    _updateActiveNotification();
  }

  @override
  void resume() {
    if (!_isPaused) return;

    _isRunning = true;
    _isPaused = false;
    _notifyRunningStateChanged();
    // RE-ENABLE WAKELOCK: Keep screen on while timer runs
    _runWakelockTask(_wakeLock.enable());
    _audioPlayer.resume(); // Resume audio

    _startTicker();
  }

  @override
  void stop() {
    _currentTimer?.cancel();
    _audioPlayer.stop();
    _isRunning = false;
    _isPaused = false;
    _stageEndTime = null;
    _currentStageIndex = 0;
    _currentCycle = 0;

    if (_stages.isNotEmpty) {
      _remainingSeconds = _stages.first.durationSeconds;
    }
    _notifyRunningStateChanged();

    // DISABLE WAKELOCK
    _runWakelockTask(_wakeLock.disable());

    // CANCEL ALARMS AND THE ACTIVE CONTROL
    _runNotificationTask(_notifications.cancelStageEnd());
    _runNotificationTask(_notifications.stopActiveCyclock());
  }

  void _startTicker() {
    // Calculate when this specific stage should end based on NOW + Remaining
    _stageEndTime = DateTime.now().add(Duration(seconds: _remainingSeconds));

    // SCHEDULE NOTIFICATION
    _runNotificationTask(_scheduleStageEndNotification(_remainingSeconds));
    _updateActiveNotification();

    _currentTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!_isRunning) {
        timer.cancel();
        return;
      }

      final now = DateTime.now();
      // Calculate remaining based on real time difference
      final remaining = _stageEndTime!.difference(now).inSeconds;

      // Update local variable for display
      _remainingSeconds = remaining;
      if (_remainingSeconds <= 0) {
        timer.cancel();
        _audioPlayer.stop(); // Stop any looping sounds from previous stage
        // Timer finished normally while app was open,
        // cancel the backup notification so we don't get double sound.
        _runNotificationTask(_notifications.cancelStageEnd());

        onStageComplete?.call(_currentStageIndex);
        _currentStageIndex++;
        _handleStageTransition();
      } else {
        onTick?.call(_currentStageIndex, _remainingSeconds);
      }
    });
  }

  void _handleStageTransition() {
    if (_currentStageIndex >= _stages.length) {
      _handleCycleCompletion();
    } else {
      final nextStage = _stages[_currentStageIndex];
      _remainingSeconds = nextStage.durationSeconds;

      // Reset the target time for the new stage
      _stageEndTime = DateTime.now().add(Duration(seconds: _remainingSeconds));

      if (_isRunning) {
        _playCurrentStageSound();
        _startTicker();
      }
    }
  }

  Future<void> _scheduleStageEndNotification(int secondsFromNow) async {
    if (secondsFromNow <= 0) return;

    String nextUp = _localizations.nextStageStarting;
    if (_currentStageIndex + 1 < _stages.length) {
      nextUp = _localizations.upNext(_stages[_currentStageIndex + 1].name);
    } else {
      nextUp = _localizations.cyclockComplete;
    }

    await _notifications.scheduleStageEnd(
      secondsFromNow: secondsFromNow,
      nextUp: nextUp,
    );
  }

  void _updateActiveNotification() {
    if ((!_isRunning && !_isPaused) || _stages.isEmpty) return;

    final stageEndTime =
        _stageEndTime ??
        DateTime.now().add(Duration(seconds: _remainingSeconds));
    _runNotificationTask(
      _notifications.showActiveCyclock(
        cyclockName: _cyclockName,
        stageName: _stages[_currentStageIndex].name,
        stageIndex: _currentStageIndex,
        stageCount: _stages.length,
        cycleIndex: _currentCycle,
        remainingSeconds: _remainingSeconds,
        stageEndTime: stageEndTime,
        isPaused: _isPaused,
      ),
    );
  }

  void _notifyRunningStateChanged() {
    onRunningStateChanged?.call(_isRunning, _isPaused);
  }

  void _runNotificationTask(Future<void> task) {
    unawaited(_reportNotificationFailure(task));
  }

  Future<void> _reportNotificationFailure(Future<void> task) async {
    try {
      await task;
    } catch (error) {
      debugPrint('Notification error: $error');
    }
  }

  void _runWakelockTask(Future<void> task) {
    unawaited(_reportWakelockFailure(task));
  }

  Future<void> _reportWakelockFailure(Future<void> task) async {
    try {
      await task;
    } catch (error) {
      debugPrint('Wakelock error: $error');
    }
  }

  Future<void> _playCurrentStageSound() async {
    if (_currentStageIndex >= _stages.length) return;

    final stage = _stages[_currentStageIndex];
    final soundDef = SoundHelper.getByAssetPath(stage.sound);

    if (soundDef == null) return;

    try {
      await _audioPlayer.stop(); // Stop previous sound

      if (soundDef.loops) {
        await _audioPlayer.playSound(soundDef.assetPath, loop: true);
      } else {
        await _audioPlayer.playSound(soundDef.assetPath, loop: false);
      }
    } catch (e) {
      debugPrint('Error playing sound: $e');
    }
  }

  @override
  void jumpToStep(int index) {
    if (index < 0 || index >= _stages.length) return;

    _currentStageIndex = index;
    final nextStage = _stages[_currentStageIndex];
    _remainingSeconds = nextStage.durationSeconds;
    onTick?.call(_currentStageIndex, _remainingSeconds);

    // If the timer was running, restart the ticker for the new stage
    if (_isRunning) {
      _currentTimer?.cancel();
      _playCurrentStageSound();
      _startTicker();
    } else if (_isPaused) {
      _updateActiveNotification();
    }
  }

  void _handleCycleCompletion() {
    _currentCycle++;
    onCycleComplete?.call();
    _isRunning = false;
    _isPaused = false;
    _stageEndTime = null;
    unawaited(_playCompletionCue());
    _runWakelockTask(_wakeLock.disable());
    _notifyRunningStateChanged();
    _runNotificationTask(_notifications.cancelStageEnd());
    _runNotificationTask(_notifications.stopActiveCyclock());
    onAllCyclesComplete?.call();
  }

  Future<void> _playCompletionCue() async {
    final sound = SoundHelper.getByAssetPath(_completionCue);
    if (sound == null || sound.type != SoundType.completion) return;

    try {
      await _audioPlayer.playSound(sound.assetPath, loop: false);
    } catch (error) {
      debugPrint('Error playing completion cue: $error');
    }
  }

  @override
  void dispose() {
    _currentTimer?.cancel();
    _notificationActionSubscription.cancel();
    // Don't dispose the singleton here - it's used elsewhere
    // Just stop any playing sound
    _audioPlayer.stop();
    _runWakelockTask(_wakeLock.disable());
    _runNotificationTask(_notifications.cancelStageEnd());
    _runNotificationTask(_notifications.stopActiveCyclock());
  }
}
