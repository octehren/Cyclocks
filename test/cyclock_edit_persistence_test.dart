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
        sound: 'rooster.wav',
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

    await tester.enterText(
      find.byKey(const Key('cyclockNameField')),
      'Persisted Cyclock',
    );
    final formFields = find.byType(TextFormField);
    expect(formFields, findsNWidgets(5));
    await tester.enterText(formFields.at(0), 'Persisted Cycle');
    await tester.enterText(formFields.at(2), 'Persisted Stage');
    await tester.enterText(formFields.at(3), '1');
    await tester.enterText(formFields.at(4), '15');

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
    expect(cycles.single.name, 'Persisted Cycle');
    expect(stages.single.name, 'Persisted Stage');
    expect(stages.single.durationSeconds, 75);
  });
}
