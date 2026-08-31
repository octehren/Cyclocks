import 'package:cyclocks/data/database.dart';
import 'package:cyclocks/helpers/cyclock_colors.dart';
import 'package:cyclocks/helpers/cyclock_icons.dart';
import 'package:cyclocks/helpers/cyclock_navigation.dart';
import 'package:cyclocks/helpers/database_helper.dart';
import 'package:cyclocks/helpers/timer_engine.dart';
import 'package:cyclocks/main.dart';
import 'package:cyclocks/presentation/screens/cyclock_running_screen.dart';
import 'package:cyclocks/presentation/widgets/active_cyclock_mini_player.dart';
import 'package:cyclocks/providers/android_permission_controller.dart';
import 'package:cyclocks/providers/cyclock_session_controller.dart';
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'support/fake_android_permission_gateway.dart';

void main() {
  late AppDatabase database;
  late FakeCyclockTimerEngine engine;
  late CyclockSessionController session;
  late FakeAndroidPermissionGateway permissionGateway;
  late AndroidPermissionController permissions;

  setUp(() async {
    database = AppDatabase.namedConstructorForTestingOnly(
      NativeDatabase.memory(),
    );
    await DatabaseHelper.initializeDefaultCyclocks(database);
    engine = FakeCyclockTimerEngine();
    session = CyclockSessionController(
      database: database,
      timerEngineFactory: () => engine,
    );
    permissionGateway = FakeAndroidPermissionGateway();
    permissions = AndroidPermissionController(
      database: database,
      gateway: permissionGateway,
    );
    await permissions.initialize();
  });

  tearDown(() async {
    session.dispose();
    permissions.dispose();
    await database.close();
  });

  test('owns the flattened timer after its running screen goes away', () async {
    final pomodoro = (await database.cyclocksDao.getAllCyclocks()).first;

    await session.prepareCyclock(pomodoro);
    expect(session.stages, hasLength(10));
    expect(session.stages.first.stage.name, 'Fuse');
    expect(session.stages.last.stage.name, 'End');
    expect(session.stages.last.stage.durationSeconds, 0);
    expect(session.stages.last.stage.sound, 'completion_cues/longbell.wav');
    expect(session.currentCycleColor, 'black');
    expect(engine.initializedStages, hasLength(10));

    session.start();
    expect(session.hasActiveCyclock, isTrue);
    expect(session.isRunning, isTrue);

    // Navigation only removes a screen listener; the app-level owner remains.
    void screenListener() {}
    session.addListener(screenListener);
    session.removeListener(screenListener);
    expect(engine.disposed, isFalse);
    expect(session.isRunning, isTrue);

    session.nextStep();
    expect(session.currentStageIndex, 1);
    expect(session.currentCycleColor, 'red');
    expect(session.canGoPrevious, isTrue);
    session.previousStep();
    expect(session.currentStageIndex, 0);

    session.togglePlayPause();
    expect(session.isPaused, isTrue);
    session.togglePlayPause();
    expect(session.isRunning, isTrue);
  });

  test('reloads persisted edits when a prepared session is idle', () async {
    final original = (await database.cyclocksDao.getAllCyclocks()).first;
    await session.prepareCyclock(original);
    expect(session.stages.first.stage.name, 'Fuse');

    await database.transaction(() async {
      await database.cyclocksDao.updateCyclock(
        original.copyWith(name: 'Edited Pomodoro', hasFuse: false),
      );
      await database.cyclesDao.deleteCyclesForCyclock(original.id);
      final cycleId = await database.cyclesDao.insertCycle(
        CyclesCompanion.insert(
          cyclockId: original.id,
          orderIndex: 0,
          name: const Value('Edited Cycle'),
          repeatCount: const Value(1),
          backgroundColor: const Value('purple'),
        ),
      );
      await database.timerStagesDao.insertTimerStage(
        TimerStagesCompanion.insert(
          cycleId: cycleId,
          orderIndex: 0,
          name: 'Edited Stage',
          durationSeconds: 42,
          color: 'purple',
          sound: 'rooster.wav',
        ),
      );
    });

    final edited = (await database.cyclocksDao.getAllCyclocks()).singleWhere(
      (cyclock) => cyclock.id == original.id,
    );
    await session.prepareCyclock(edited);

    expect(session.activeCyclock?.name, 'Edited Pomodoro');
    expect(session.stages, hasLength(2));
    expect(session.stages.first.stage.name, 'Edited Stage');
    expect(session.stages.first.stage.durationSeconds, 42);
    expect(session.stages.first.cycleColor, 'purple');
    expect(session.stages.last.stage.name, 'End');
    expect(engine.initializedStages.first.name, 'Edited Stage');
  });

  testWidgets('mini-player exposes previous, play-pause, and next controls', (
    tester,
  ) async {
    final pomodoro = (await database.cyclocksDao.getAllCyclocks()).first;
    await session.prepareCyclock(pomodoro);
    session.start();
    var opened = false;

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: session,
        child: MaterialApp(
          home: Scaffold(
            body: Consumer<CyclockSessionController>(
              builder: (context, currentSession, _) => Align(
                alignment: Alignment.bottomCenter,
                child: ActiveCyclockMiniPlayer(
                  session: currentSession,
                  onOpen: () => opened = true,
                ),
              ),
            ),
          ),
        ),
      ),
    );

    expect(find.byKey(const Key('activeCyclockMiniPlayer')), findsOneWidget);
    expect(find.byKey(const Key('activeCyclockIcon')), findsOneWidget);
    expect(find.byIcon(Icons.all_inclusive_rounded), findsNothing);
    final artworkBackground = tester.widget<Container>(
      find.byKey(const Key('activeCyclockArtworkBackground')),
    );
    expect(artworkBackground.color, session.activeCyclockColors!.mainColor);
    final iconBackground = tester.widget<DecoratedBox>(
      find.byKey(const Key('activeCyclockIconBackground')),
    );
    expect(
      (iconBackground.decoration as BoxDecoration).color,
      session.activeCyclockColors!.iconBackgroundColor,
    );
    final artwork = tester.widget<CyclockIconGlyph>(
      find.byKey(const Key('activeCyclockIcon')),
    );
    expect(artwork.iconId, 'tomato');
    expect(
      artwork.color,
      cyclockForegroundColor(session.activeCyclockColors!.iconBackgroundColor),
    );
    expect(find.text('Pomodoro'), findsOneWidget);
    expect(find.textContaining('Fuse'), findsOneWidget);

    await tester.tap(find.byKey(const Key('nextCyclockStep')));
    await tester.pump();
    expect(session.currentStageIndex, 1);
    expect(
      tester
          .widget<Container>(
            find.byKey(const Key('activeCyclockArtworkBackground')),
          )
          .color,
      session.activeCyclockColors!.mainColor,
    );

    await tester.tap(find.byKey(const Key('toggleCyclockPlayback')));
    await tester.pump();
    expect(session.isPaused, isTrue);
    expect(find.byIcon(Icons.play_arrow_rounded), findsOneWidget);

    await tester.tap(find.byKey(const Key('previousCyclockStep')));
    await tester.pump();
    expect(session.currentStageIndex, 0);

    await tester.tap(find.byKey(const Key('activeCyclockMiniPlayer')));
    expect(opened, isTrue);
  });

  testWidgets('completion keeps the running screen on its End step', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(900, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final pomodoro = (await database.cyclocksDao.getAllCyclocks()).first;
    await session.prepareCyclock(pomodoro);
    session.start();

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: session),
          ChangeNotifierProvider.value(value: permissions),
        ],
        child: MaterialApp(
          home: CyclockRunningScreen(database: database, cyclock: pomodoro),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 350));

    engine.complete();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(session.currentStageIndex, session.stages.length - 1);
    expect(session.currentStage?.name, 'End');
    expect(session.completionSerial, 1);
    expect(find.text('Workout Complete!'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  test('optionally inserts an inter-cycle fuse after the final loop', () async {
    final pomodoro = (await database.cyclocksDao.getAllCyclocks()).first;
    final cycles = await database.cyclesDao.getCyclesForCyclock(pomodoro.id);
    await database.cyclesDao.updateCycle(
      cycles.first.copyWith(
        hasInterCycleFuse: true,
        interCycleFuseDuration: 12,
        interCycleFuseSound: 'fuses/teevea.wav',
        fuseAfterLastLoop: true,
      ),
    );

    await session.prepareCyclock(pomodoro);

    expect(session.stages.map((entry) => entry.stage.name), [
      'Fuse',
      'Work',
      'Short Break',
      'Inter-cycle fuse',
      'Work',
      'Short Break',
      'Inter-cycle fuse',
      'Work',
      'Short Break',
      'Inter-cycle fuse',
      'Work',
      'Long Break',
      'End',
    ]);
    final interCycleFuses = session.stages
        .where((entry) => entry.stage.name == 'Inter-cycle fuse')
        .toList();
    expect(interCycleFuses, hasLength(3));
    expect(interCycleFuses.last.stage.durationSeconds, 12);
    expect(interCycleFuses.last.stage.sound, 'fuses/teevea.wav');
    expect(session.stages.last.stage.name, 'End');
    expect(session.stages.last.stage.sound, pomodoro.completionCue);
  });

  test('Cyclock foreground colors contrast with their backgrounds', () {
    expect(cyclockForegroundColor(cyclockColorFromName('amber')), Colors.black);
    expect(
      cyclockForegroundColor(cyclockColorFromName('darkblue')),
      Colors.white,
    );
  });

  testWidgets('leaving the running route keeps the session and mini-player', (
    tester,
  ) async {
    final pomodoro = (await database.cyclocksDao.getAllCyclocks()).first;
    await session.prepareCyclock(pomodoro);
    session.start();

    await tester.pumpWidget(
      MyApp(database: database, sessionController: session),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 350));
    expect(find.byKey(const Key('activeCyclockMiniPlayer')), findsOneWidget);

    cyclockNavigatorKey.currentState!.push(
      MaterialPageRoute<void>(
        settings: const RouteSettings(name: cyclockRunningRouteName),
        builder: (_) =>
            CyclockRunningScreen(database: database, cyclock: pomodoro),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 350));
    expect(find.byType(CyclockRunningScreen), findsOneWidget);
    expect(find.byKey(const Key('activeCyclockMiniPlayer')), findsNothing);

    showDialog<void>(
      context: cyclockNavigatorKey.currentContext!,
      builder: (context) => AlertDialog(
        content: const Text('Running route dialog'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 350));
    expect(find.text('Running route dialog'), findsOneWidget);
    expect(find.byKey(const Key('activeCyclockMiniPlayer')), findsNothing);
    await tester.tap(find.text('Close'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 350));

    cyclockNavigatorKey.currentState!.pop();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 350));

    expect(session.isRunning, isTrue);
    expect(engine.disposed, isFalse);
    expect(find.byKey(const Key('activeCyclockMiniPlayer')), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('first Android start waits for the overlay prompt response', (
    tester,
  ) async {
    final pomodoro = (await database.cyclocksDao.getAllCyclocks()).first;
    await session.prepareCyclock(pomodoro);

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: session),
          ChangeNotifierProvider.value(value: permissions),
        ],
        child: MaterialApp(
          home: CyclockRunningScreen(database: database, cyclock: pomodoro),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 350));

    await tester.tap(find.text('Start'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('Enable floating Cyclock control?'), findsOneWidget);
    expect(engine.isRunning, isFalse);

    await tester.tap(find.text('Not now'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(engine.isRunning, isTrue);
    expect(
      await database.appSettingsDao
          .getAndroidOverlayPermissionRequestAccepted(),
      isFalse,
    );
  });

  testWidgets('Open settings records acceptance before starting', (
    tester,
  ) async {
    final pomodoro = (await database.cyclocksDao.getAllCyclocks()).first;
    await session.prepareCyclock(pomodoro);

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: session),
          ChangeNotifierProvider.value(value: permissions),
        ],
        child: MaterialApp(
          home: CyclockRunningScreen(database: database, cyclock: pomodoro),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 350));

    await tester.tap(find.text('Start'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(engine.isRunning, isFalse);

    await tester.tap(find.text('Open settings'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(permissionGateway.openOverlaySettingsCount, 1);
    expect(
      await database.appSettingsDao
          .getAndroidOverlayPermissionRequestAccepted(),
      isTrue,
    );
    expect(engine.isRunning, isTrue);
  });
}

class FakeCyclockTimerEngine implements CyclockTimerEngine {
  @override
  int currentCycle = 0;
  @override
  int currentStageIndex = 0;
  @override
  int remainingSeconds = 0;
  @override
  bool isRunning = false;
  @override
  bool isPaused = false;

  List<TimerStage> initializedStages = const [];
  bool disposed = false;

  @override
  Function(int stageIndex, int remainingSeconds)? onTick;
  @override
  Function(int stageIndex)? onStageComplete;
  @override
  Function()? onAllCyclesComplete;
  @override
  Function()? onCycleComplete;
  @override
  Function(bool isRunning, bool isPaused)? onRunningStateChanged;

  @override
  void initialize(List<TimerStage> stages, {String cyclockName = 'Cyclock'}) {
    initializedStages = stages;
    remainingSeconds = stages.isEmpty ? 0 : stages.first.durationSeconds;
  }

  @override
  void start() {
    isRunning = true;
    isPaused = false;
    onRunningStateChanged?.call(isRunning, isPaused);
  }

  @override
  void pause() {
    isRunning = false;
    isPaused = true;
    onRunningStateChanged?.call(isRunning, isPaused);
  }

  @override
  void resume() => start();

  @override
  void stop() {
    isRunning = false;
    isPaused = false;
    currentStageIndex = 0;
    remainingSeconds = initializedStages.isEmpty
        ? 0
        : initializedStages.first.durationSeconds;
    onRunningStateChanged?.call(isRunning, isPaused);
  }

  @override
  void jumpToStep(int index) {
    currentStageIndex = index;
    remainingSeconds = initializedStages[index].durationSeconds;
    onTick?.call(currentStageIndex, remainingSeconds);
  }

  @override
  void dispose() {
    disposed = true;
  }

  void complete() {
    currentStageIndex = initializedStages.length;
    remainingSeconds = 0;
    isRunning = false;
    isPaused = false;
    onRunningStateChanged?.call(isRunning, isPaused);
    onAllCyclesComplete?.call();
  }
}
