import 'package:cyclocks/data/connection/unsupported.dart'
    if (dart.library.html) 'package:cyclocks/data/connection/web.dart'
    if (dart.library.io) 'package:cyclocks/data/connection/native.dart'
    as db_connection;

import 'package:drift/drift.dart';
part 'database.g.dart';

const String androidOverlayPermissionRequestAcceptedSetting =
    'android_overlay_permission_request_accepted';
const String darkModeSetting = 'dark_mode';
const String languageSetting = 'language';

@DataClassName('Cyclock')
class Cyclocks extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  IntColumn get lastEditedAt => integer().withDefault(const Constant(0))();
  TextColumn get colorPalette => text()();
  TextColumn get icon => text().withDefault(const Constant('timer'))();
  TextColumn get completionCue =>
      text().withDefault(const Constant('completion_cues/longbell.wav'))();

  // -- Fuse Properties --
  BoolColumn get hasFuse => boolean().withDefault(const Constant(false))();
  IntColumn get fuseDuration => integer().withDefault(const Constant(10))();
  TextColumn get fuseSound =>
      text().withDefault(const Constant('fuses/fuseburn.wav'))();
}

// -- Cycles Table --
@DataClassName('Cycle')
class Cycles extends Table {
  IntColumn get id => integer().autoIncrement()();
  // Cascade delete: if Cyclock is deleted, its cycles are deleted
  IntColumn get cyclockId =>
      integer().references(Cyclocks, #id, onDelete: KeyAction.cascade)();
  IntColumn get orderIndex => integer()();
  TextColumn get name => text().withDefault(const Constant('Cycle'))();
  IntColumn get repeatCount => integer().withDefault(const Constant(1))();
  TextColumn get backgroundColor =>
      text().withDefault(const Constant('blue'))();
  BoolColumn get hasInterCycleFuse =>
      boolean().withDefault(const Constant(false))();
  IntColumn get interCycleFuseDuration =>
      integer().withDefault(const Constant(10))();
  TextColumn get interCycleFuseSound =>
      text().withDefault(const Constant('fuses/fuseburn.wav'))();
  BoolColumn get fuseAfterLastLoop =>
      boolean().withDefault(const Constant(false))();
}

@DataClassName('TimerStage')
class TimerStages extends Table {
  IntColumn get id => integer().autoIncrement()();
  // Linked to Cycle instead of Cyclock
  IntColumn get cycleId =>
      integer().references(Cycles, #id, onDelete: KeyAction.cascade)();
  IntColumn get orderIndex => integer()();
  TextColumn get name => text()();
  IntColumn get durationSeconds => integer()();
  TextColumn get color => text()();
  TextColumn get sound => text()();
}

@DataClassName('AppSetting')
class AppSettings extends Table {
  TextColumn get name => text()();
  BoolColumn get boolValue => boolean().nullable()();
  TextColumn get textValue => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {name};
}

// -----------------------------------------------------------------------------
// DAOs
// -----------------------------------------------------------------------------

@DriftAccessor(tables: [Cyclocks])
class CyclocksDao extends DatabaseAccessor<AppDatabase>
    with _$CyclocksDaoMixin {
  CyclocksDao(super.db);
  Future<int> insertCyclock(CyclocksCompanion cyclock) =>
      into(cyclocks).insert(cyclock);
  Future<List<Cyclock>> getAllCyclocks() => select(cyclocks).get();
  Future<List<Cyclock>> getCyclocksByName(String name) =>
      (select(cyclocks)..where((row) => row.name.equals(name))).get();
  Future updateCyclock(Cyclock cyclock) => update(cyclocks).replace(cyclock);
  Future deleteCyclock(Cyclock cyclock) => delete(cyclocks).delete(cyclock);
}

@DriftAccessor(tables: [Cycles])
class CyclesDao extends DatabaseAccessor<AppDatabase> with _$CyclesDaoMixin {
  CyclesDao(super.db);
  Future<int> insertCycle(CyclesCompanion cycle) => into(cycles).insert(cycle);
  Future<bool> updateCycle(Cycle cycle) => update(cycles).replace(cycle);
  Future<List<Cycle>> getCyclesForCyclock(int cyclockId) {
    return (select(cycles)
          ..where((t) => t.cyclockId.equals(cyclockId))
          ..orderBy([(t) => OrderingTerm(expression: t.orderIndex)]))
        .get();
  }

  Future<void> deleteCyclesForCyclock(int cyclockId) {
    return (delete(cycles)..where((t) => t.cyclockId.equals(cyclockId))).go();
  }
}

@DriftAccessor(tables: [TimerStages])
class TimerStagesDao extends DatabaseAccessor<AppDatabase>
    with _$TimerStagesDaoMixin {
  TimerStagesDao(super.db);
  Future<int> insertTimerStage(TimerStagesCompanion stage) =>
      into(timerStages).insert(stage);
  Future<List<TimerStage>> getStagesForCycle(int cycleId) {
    return (select(timerStages)
          ..where((t) => t.cycleId.equals(cycleId))
          ..orderBy([(t) => OrderingTerm(expression: t.orderIndex)]))
        .get();
  }
}

@DriftAccessor(tables: [AppSettings])
class AppSettingsDao extends DatabaseAccessor<AppDatabase>
    with _$AppSettingsDaoMixin {
  AppSettingsDao(super.db);

  Future<void> ensureAndroidOverlayPermissionSetting() async {
    await into(appSettings).insert(
      AppSettingsCompanion.insert(
        name: androidOverlayPermissionRequestAcceptedSetting,
        boolValue: const Value(null),
      ),
      mode: InsertMode.insertOrIgnore,
    );
  }

  Future<bool?> getAndroidOverlayPermissionRequestAccepted() async {
    final setting =
        await (select(appSettings)..where(
              (row) => row.name.equals(
                androidOverlayPermissionRequestAcceptedSetting,
              ),
            ))
            .getSingleOrNull();
    return setting?.boolValue;
  }

  Future<void> setAndroidOverlayPermissionRequestAccepted(bool value) async {
    await into(appSettings).insert(
      AppSettingsCompanion.insert(
        name: androidOverlayPermissionRequestAcceptedSetting,
        boolValue: Value(value),
      ),
      mode: InsertMode.insertOrReplace,
    );
  }

  Future<bool?> getDarkModePreference() async {
    final setting = await (select(
      appSettings,
    )..where((row) => row.name.equals(darkModeSetting))).getSingleOrNull();
    return setting?.boolValue;
  }

  Future<void> setDarkModePreference(bool value) async {
    await into(appSettings).insert(
      AppSettingsCompanion.insert(
        name: darkModeSetting,
        boolValue: Value(value),
      ),
      mode: InsertMode.insertOrReplace,
    );
  }

  Future<String?> getLanguagePreference() async {
    final setting = await (select(
      appSettings,
    )..where((row) => row.name.equals(languageSetting))).getSingleOrNull();
    return setting?.textValue;
  }

  Future<void> setLanguagePreference(String languageCode) async {
    await into(appSettings).insert(
      AppSettingsCompanion.insert(
        name: languageSetting,
        textValue: Value(languageCode),
      ),
      mode: InsertMode.insertOrReplace,
    );
  }
}

// -----------------------------------------------------------------------------
// DATABASE DEFINITION
// -----------------------------------------------------------------------------

@DriftDatabase(
  tables: [Cyclocks, Cycles, TimerStages, AppSettings],
  daos: [CyclocksDao, CyclesDao, TimerStagesDao, AppSettingsDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(db_connection.openConnection());

  @override
  int get schemaVersion => 6;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (migrator) async {
      await migrator.createAll();
    },
    onUpgrade: (migrator, from, to) async {
      if (from < 2) {
        await migrator.createTable(appSettings);
      }
      if (from < 3) {
        await migrator.addColumn(cyclocks, cyclocks.icon);
        await migrator.addColumn(cyclocks, cyclocks.completionCue);
        await migrator.addColumn(cycles, cycles.hasInterCycleFuse);
        await migrator.addColumn(cycles, cycles.interCycleFuseDuration);
        await migrator.addColumn(cycles, cycles.interCycleFuseSound);
      }
      if (from < 4) {
        await migrator.addColumn(cycles, cycles.fuseAfterLastLoop);
      }
      if (from < 5) {
        final cyclockColumns = await customSelect(
          'PRAGMA table_info("cyclocks")',
        ).get();
        final hasLastEditedAt = cyclockColumns.any(
          (column) => column.read<String>('name') == 'last_edited_at',
        );
        if (!hasLastEditedAt) {
          await migrator.addColumn(cyclocks, cyclocks.lastEditedAt);
        }
        await (update(
          cyclocks,
        )..where((row) => row.lastEditedAt.equals(0))).write(
          CyclocksCompanion(
            lastEditedAt: Value(DateTime.now().toUtc().millisecondsSinceEpoch),
          ),
        );
      }
      if (from >= 2 && from < 6) {
        await migrator.addColumn(appSettings, appSettings.textValue);
      }
    },
    beforeOpen: (_) async {
      await appSettingsDao.ensureAndroidOverlayPermissionSetting();
    },
  );

  AppDatabase._internal() : super(db_connection.openConnection());

  // As the name implies, a constructor meant for testing purposes only.
  AppDatabase.namedConstructorForTestingOnly(super.e);

  // Singleton.
  static final AppDatabase instance = AppDatabase._internal();
}
