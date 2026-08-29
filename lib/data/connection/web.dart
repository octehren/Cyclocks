import 'dart:developer' as developer;

import 'package:drift/drift.dart';
import 'package:drift/wasm.dart';

DatabaseConnection openConnection() {
  return DatabaseConnection.delayed(
    Future(() async {
      final result = await WasmDatabase.open(
        databaseName: 'ekriio',
        sqlite3Uri: Uri.parse('sqlite3.wasm'),
        driftWorkerUri: Uri.parse('drift_worker.dart.js'),
      );

      if (result.missingFeatures.isNotEmpty) {
        developer.log(
          'Using ${result.chosenImplementation} due to missing browser '
          'features: ${result.missingFeatures}',
          name: 'cyclocks.database',
        );
      }

      return result.resolvedExecutor;
    }),
  );
}
