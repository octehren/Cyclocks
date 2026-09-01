import 'package:cyclocks/data/database.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('overlay permission response starts as a persisted null row', () async {
    final database = AppDatabase.namedConstructorForTestingOnly(
      NativeDatabase.memory(),
    );
    addTearDown(database.close);

    expect(
      await database.appSettingsDao
          .getAndroidOverlayPermissionRequestAccepted(),
      isNull,
    );
    final rows = await database.select(database.appSettings).get();
    expect(rows, hasLength(1));
    expect(rows.single.name, androidOverlayPermissionRequestAcceptedSetting);
    expect(rows.single.boolValue, isNull);

    await database.appSettingsDao.setAndroidOverlayPermissionRequestAccepted(
      false,
    );
    expect(
      await database.appSettingsDao
          .getAndroidOverlayPermissionRequestAccepted(),
      isFalse,
    );

    await database.appSettingsDao.setAndroidOverlayPermissionRequestAccepted(
      true,
    );
    expect(
      await database.appSettingsDao
          .getAndroidOverlayPermissionRequestAccepted(),
      isTrue,
    );
  });

  test('schema version one migrates the nullable permission row', () async {
    final database = AppDatabase.namedConstructorForTestingOnly(
      NativeDatabase.memory(
        setup: (rawDatabase) {
          rawDatabase.execute('''
            CREATE TABLE cyclocks (
              id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
              name TEXT NOT NULL,
              color_palette TEXT NOT NULL,
              repeat_indefinitely INTEGER NOT NULL DEFAULT 0,
              has_fuse INTEGER NOT NULL DEFAULT 0,
              fuse_duration INTEGER NOT NULL DEFAULT 10,
              fuse_sound TEXT NOT NULL DEFAULT 'fuseburn.wav'
            )
          ''');
          rawDatabase.execute('''
            CREATE TABLE cycles (
              id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
              cyclock_id INTEGER NOT NULL,
              order_index INTEGER NOT NULL,
              name TEXT NOT NULL DEFAULT 'Cycle',
              repeat_count INTEGER NOT NULL DEFAULT 1,
              background_color TEXT NOT NULL DEFAULT 'blue'
            )
          ''');
          rawDatabase.execute('''
            INSERT INTO cyclocks (
              name,
              color_palette,
              repeat_indefinitely,
              has_fuse,
              fuse_duration,
              fuse_sound
            ) VALUES ('Existing', 'blue', 0, 0, 10, 'fuseburn.wav')
          ''');
          rawDatabase.userVersion = 1;
        },
      ),
    );
    addTearDown(database.close);

    expect(
      await database.appSettingsDao
          .getAndroidOverlayPermissionRequestAccepted(),
      isNull,
    );
    final version = await database
        .customSelect('PRAGMA user_version')
        .getSingle();
    expect(version.read<int>('user_version'), 6);
    final migratedCyclock =
        (await database.cyclocksDao.getAllCyclocks()).single;
    expect(migratedCyclock.name, 'Existing');
    expect(migratedCyclock.lastEditedAt, greaterThan(0));
  });

  test('schema version one tolerates an already-current schema', () async {
    final database = AppDatabase.namedConstructorForTestingOnly(
      NativeDatabase.memory(
        setup: (rawDatabase) {
          rawDatabase.execute('''
            CREATE TABLE cyclocks (
              id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
              name TEXT NOT NULL,
              last_edited_at INTEGER NOT NULL DEFAULT 0,
              color_palette TEXT NOT NULL,
              icon TEXT NOT NULL DEFAULT 'timer',
              completion_cue TEXT NOT NULL
                DEFAULT 'completion_cues/longbell.wav',
              repeat_indefinitely INTEGER NOT NULL DEFAULT 0,
              has_fuse INTEGER NOT NULL DEFAULT 0,
              fuse_duration INTEGER NOT NULL DEFAULT 10,
              fuse_sound TEXT NOT NULL DEFAULT 'fuses/fuseburn.wav'
            )
          ''');
          rawDatabase.execute('''
            CREATE TABLE cycles (
              id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
              cyclock_id INTEGER NOT NULL REFERENCES cyclocks (id)
                ON DELETE CASCADE,
              order_index INTEGER NOT NULL,
              name TEXT NOT NULL DEFAULT 'Cycle',
              repeat_count INTEGER NOT NULL DEFAULT 1,
              background_color TEXT NOT NULL DEFAULT 'blue',
              has_inter_cycle_fuse INTEGER NOT NULL DEFAULT 0,
              inter_cycle_fuse_duration INTEGER NOT NULL DEFAULT 10,
              inter_cycle_fuse_sound TEXT NOT NULL
                DEFAULT 'fuses/fuseburn.wav',
              fuse_after_last_loop INTEGER NOT NULL DEFAULT 0
            )
          ''');
          rawDatabase.execute('''
            CREATE TABLE app_settings (
              name TEXT NOT NULL PRIMARY KEY,
              bool_value INTEGER NULL,
              text_value TEXT NULL
            )
          ''');
          rawDatabase.execute('''
            INSERT INTO cyclocks (name, last_edited_at, color_palette)
            VALUES
              ('Already timestamped', 123, 'blue'),
              ('Needs timestamp', 0, 'red')
          ''');
          rawDatabase.execute('''
            INSERT INTO app_settings (name, text_value)
            VALUES ('$languageSetting', 'pt_BR')
          ''');
          rawDatabase.userVersion = 1;
        },
      ),
    );
    addTearDown(database.close);

    final migratedCyclocks = await database.cyclocksDao.getAllCyclocks();
    final alreadyTimestamped = migratedCyclocks.singleWhere(
      (cyclock) => cyclock.name == 'Already timestamped',
    );
    final newlyTimestamped = migratedCyclocks.singleWhere(
      (cyclock) => cyclock.name == 'Needs timestamp',
    );
    expect(alreadyTimestamped.lastEditedAt, 123);
    expect(newlyTimestamped.lastEditedAt, greaterThan(0));
    expect(await database.appSettingsDao.getLanguagePreference(), 'pt_BR');

    final version = await database
        .customSelect('PRAGMA user_version')
        .getSingle();
    expect(version.read<int>('user_version'), 6);
  });

  test(
    'schema version five adds text preferences without losing booleans',
    () async {
      final database = AppDatabase.namedConstructorForTestingOnly(
        NativeDatabase.memory(
          setup: (rawDatabase) {
            rawDatabase.execute('''
            CREATE TABLE app_settings (
              name TEXT NOT NULL PRIMARY KEY,
              bool_value INTEGER NULL
            )
          ''');
            rawDatabase.execute('''
            INSERT INTO app_settings (name, bool_value)
            VALUES ('$darkModeSetting', 1)
          ''');
            rawDatabase.userVersion = 5;
          },
        ),
      );
      addTearDown(database.close);

      expect(await database.appSettingsDao.getDarkModePreference(), isTrue);
      await database.appSettingsDao.setLanguagePreference('hu');
      expect(await database.appSettingsDao.getLanguagePreference(), 'hu');
      final version = await database
          .customSelect('PRAGMA user_version')
          .getSingle();
      expect(version.read<int>('user_version'), 6);
    },
  );
}
