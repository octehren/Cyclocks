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
    expect(version.read<int>('user_version'), 2);
  });
}
