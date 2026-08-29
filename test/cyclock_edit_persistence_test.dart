import 'package:cyclocks/data/database.dart';
import 'package:cyclocks/presentation/screens/cyclock_edit_screen.dart';
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('saving an edit persists parent, cycle, and stage changes', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(900, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final database = AppDatabase.namedConstructorForTestingOnly(
      NativeDatabase.memory(),
    );
    addTearDown(database.close);

    final cyclockId = await database.cyclocksDao.insertCyclock(
      CyclocksCompanion.insert(name: 'Original Cyclock', colorPalette: 'blue'),
    );
    final cycleId = await database.cyclesDao.insertCycle(
      CyclesCompanion.insert(
        cyclockId: cyclockId,
        orderIndex: 0,
        name: const Value('Original Cycle'),
      ),
    );
    await database.timerStagesDao.insertTimerStage(
      TimerStagesCompanion.insert(
        cycleId: cycleId,
        orderIndex: 0,
        name: 'Original Stage',
        durationSeconds: 30,
        color: 'blue',
        sound: 'timers/rooster.wav',
      ),
    );
    final original = (await database.cyclocksDao.getAllCyclocks()).single;

    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: FilledButton(
                onPressed: () => Navigator.push<void>(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CyclockEditScreen(
                      database: database,
                      cyclock: original,
                    ),
                  ),
                ),
                child: const Text('Open editor'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Open editor'));
    await tester.pumpAndSettle();

    expect(find.textContaining('indefinitely'), findsNothing);
    expect(find.text('Completion cue *'), findsOneWidget);

    await tester.enterText(
      find.byKey(const Key('cyclockNameField')),
      'Persisted Cyclock',
    );
    tester
        .widget<DropdownButtonFormField<String>>(
          find.byKey(const Key('cyclockIconDropdown')),
        )
        .onChanged!('cardio');
    tester
        .widget<DropdownButtonFormField<String>>(
          find.byKey(const Key('completionCueDropdown')),
        )
        .onChanged!(
      'completion_cues/VictoryFanfare(RemembertoCreditAuthor).wav',
    );
    final formFields = find.byType(TextFormField);
    expect(formFields, findsNWidgets(2));
    await tester.enterText(formFields.at(0), 'Persisted Cycle');
    await tester.enterText(formFields.at(1), 'Persisted Stage');
    tester
        .widget<DropdownButtonFormField<int>>(
          find.byKey(const ValueKey('cycleLoops-0')),
        )
        .onChanged!(2);
    await tester.pump();
    expect(
      find.textContaining('never plays before the completion cue'),
      findsOneWidget,
    );
    await tester.tap(find.byKey(const ValueKey('interCycleFuse-0')));
    await tester.pump();
    tester
        .widget<DropdownButtonFormField<int>>(
          find.byKey(const Key('timerMinutesDropdown')),
        )
        .onChanged!(1);
    tester
        .widget<DropdownButtonFormField<int>>(
          find.byKey(const Key('timerSecondsDropdown')),
        )
        .onChanged!(15);
    await tester.pump();

    await tester.tap(find.byIcon(Icons.save));
    await tester.pumpAndSettle();
    expect(find.text('Open editor'), findsOneWidget);

    final edited = (await database.cyclocksDao.getAllCyclocks()).single;
    final cycles = await database.cyclesDao.getCyclesForCyclock(edited.id);
    final stages = await database.timerStagesDao.getStagesForCycle(
      cycles.single.id,
    );

    expect(edited.id, original.id);
    expect(edited.name, 'Persisted Cyclock');
    expect(edited.icon, 'cardio');
    expect(
      edited.completionCue,
      'completion_cues/VictoryFanfare(RemembertoCreditAuthor).wav',
    );
    expect(cycles.single.name, 'Persisted Cycle');
    expect(cycles.single.repeatCount, 2);
    expect(cycles.single.hasInterCycleFuse, isTrue);
    expect(stages.single.name, 'Persisted Stage');
    expect(stages.single.durationSeconds, 75);
  });
}
