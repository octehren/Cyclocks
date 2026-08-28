import 'package:cyclocks/data/database.dart';
import 'package:cyclocks/helpers/database_helper.dart';
import 'package:cyclocks/main.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows the Cyclocks index with its default timers', (
    WidgetTester tester,
  ) async {
    final database = AppDatabase.namedConstructorForTestingOnly(
      NativeDatabase.memory(),
    );
    addTearDown(database.close);
    await DatabaseHelper.initializeDefaultCyclocks(database);

    await tester.pumpWidget(MyApp(database: database));
    await tester.pumpAndSettle();

    expect(
      tester.widget<MaterialApp>(find.byType(MaterialApp)).title,
      'Cyclocks',
    );
    expect(find.text('Cyclocks'), findsOneWidget);
    expect(find.text('Pomodoro'), findsOneWidget);
    expect(find.byIcon(Icons.settings), findsOneWidget);
  });
}
