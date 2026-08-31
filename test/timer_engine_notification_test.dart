import 'dart:async';

import 'package:cyclocks/data/database.dart';
import 'package:cyclocks/helpers/audio_player_singleton.dart';
import 'package:cyclocks/helpers/cyclock_notification_service.dart';
import 'package:cyclocks/helpers/timer_engine.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'timer notifications receive the current step index and total',
    () async {
      final notifications = _FakeCyclockNotifications();
      final engine = TimerEngine(
        notifications: notifications,
        audioPlayer: _FakeAudioPlayer(),
        wakeLock: _FakeWakeLock(),
      );
      addTearDown(() async {
        engine.dispose();
        await notifications.close();
      });
      engine.initialize(const [
        TimerStage(
          id: 1,
          cycleId: 1,
          orderIndex: 0,
          name: 'Warm up',
          durationSeconds: 30,
          color: 'red',
          sound: '',
        ),
        TimerStage(
          id: 2,
          cycleId: 1,
          orderIndex: 1,
          name: 'Focus',
          durationSeconds: 30,
          color: 'blue',
          sound: '',
        ),
      ], cyclockName: 'Writing');

      engine.start();
      await Future<void>.delayed(Duration.zero);

      expect(notifications.activeUpdates, hasLength(1));
      expect(notifications.activeUpdates.single.cyclockName, 'Writing');
      expect(notifications.activeUpdates.single.stageName, 'Warm up');
      expect(notifications.activeUpdates.single.stageIndex, 0);
      expect(notifications.activeUpdates.single.stageCount, 2);

      engine.jumpToStep(1);
      await Future<void>.delayed(Duration.zero);

      expect(notifications.activeUpdates.last.stageName, 'Focus');
      expect(notifications.activeUpdates.last.stageIndex, 1);
      expect(notifications.activeUpdates.last.stageCount, 2);
    },
  );

  test('plays each stage cue exactly once, including the End step', () async {
    final notifications = _FakeCyclockNotifications();
    final audio = _FakeAudioPlayer();
    final engine = TimerEngine(
      notifications: notifications,
      audioPlayer: audio,
      wakeLock: _FakeWakeLock(),
    );
    addTearDown(() async {
      engine.dispose();
      await notifications.close();
    });
    engine.initialize(const [
      TimerStage(
        id: 1,
        cycleId: 1,
        orderIndex: 0,
        name: 'Final timer',
        durationSeconds: 1,
        color: 'blue',
        sound: 'timers/ding_bellboy.wav',
      ),
      TimerStage(
        id: -1,
        cycleId: -1,
        orderIndex: 1,
        name: 'End',
        durationSeconds: 0,
        color: 'black',
        sound: 'completion_cues/longbell.wav',
      ),
    ]);

    engine.start();
    await Future<void>.delayed(const Duration(milliseconds: 1100));

    expect(audio.playCalls, [
      'timers/ding_bellboy.wav',
      'completion_cues/longbell.wav',
    ]);
    expect(audio.loopValues, [false, false]);
    expect(engine.isRunning, isFalse);
  });
}

class _FakeAudioPlayer implements CyclockAudioPlayer {
  final List<String> playCalls = [];
  final List<bool> loopValues = [];

  @override
  Future<void> playSound(String assetPath, {bool loop = false}) async {
    playCalls.add(assetPath);
    loopValues.add(loop);
  }

  @override
  Future<void> pause() async {}

  @override
  Future<void> resume() async {}

  @override
  Future<void> stop() async {}
}

class _FakeWakeLock implements CyclockWakeLock {
  @override
  Future<void> disable() async {}

  @override
  Future<void> enable() async {}
}

class _ActiveNotificationUpdate {
  const _ActiveNotificationUpdate({
    required this.cyclockName,
    required this.stageName,
    required this.stageIndex,
    required this.stageCount,
  });

  final String cyclockName;
  final String stageName;
  final int stageIndex;
  final int stageCount;
}

class _FakeCyclockNotifications implements CyclockNotifications {
  final _actions = StreamController<CyclockNotificationAction>.broadcast();
  final activeUpdates = <_ActiveNotificationUpdate>[];

  @override
  Stream<CyclockNotificationAction> get actions => _actions.stream;

  @override
  Future<void> showActiveCyclock({
    required String cyclockName,
    required String stageName,
    required int stageIndex,
    required int stageCount,
    required int cycleIndex,
    required int remainingSeconds,
    required DateTime stageEndTime,
    required bool isPaused,
  }) async {
    activeUpdates.add(
      _ActiveNotificationUpdate(
        cyclockName: cyclockName,
        stageName: stageName,
        stageIndex: stageIndex,
        stageCount: stageCount,
      ),
    );
  }

  @override
  Future<void> cancelStageEnd() async {}

  @override
  Future<void> scheduleStageEnd({
    required int secondsFromNow,
    required String nextUp,
  }) async {}

  @override
  Future<void> stopActiveCyclock() async {}

  Future<void> close() => _actions.close();
}
