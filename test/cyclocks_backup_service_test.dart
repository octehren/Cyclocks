import 'dart:convert';

import 'package:cyclocks/data/database.dart';
import 'package:cyclocks/helpers/cyclocks_backup_service.dart';
import 'package:cyclocks/helpers/cyclocks_qr_transfer.dart';
import 'package:cyclocks/helpers/desktop_notification_settings_store.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{
      desktopStepChangeNotificationsEnabledKey: false,
      'device_only_preference': 'keep-local',
    });
  });

  test(
    'exports only Cyclocks and leaves every device preference local',
    () async {
      final source = _memoryDatabase();
      final target = _memoryDatabase();
      addTearDown(source.close);
      addTearDown(target.close);

      await _insertCyclock(
        source,
        name: 'C0',
        lastEditedAt: 123456789,
        stageName: 'Focus',
        durationSeconds: 90,
        repeatCount: 3,
      );
      await source.appSettingsDao.setAndroidOverlayPermissionRequestAccepted(
        true,
      );
      await source.appSettingsDao.setDarkModePreference(true);
      await source.appSettingsDao.setLanguagePreference('hu');
      await target.appSettingsDao.setAndroidOverlayPermissionRequestAccepted(
        false,
      );
      await target.appSettingsDao.setDarkModePreference(false);
      await target.appSettingsDao.setLanguagePreference('en');

      final backup = await CyclocksBackupService(
        source,
      ).createBackup(now: DateTime.utc(2026, 8, 29, 10, 11, 12, 345));

      expect(backup.filename, 'backup_20260829T101112345Z.cyclocks');
      expect(backup.cyclockCount, 1);
      final json =
          jsonDecode(utf8.decode(backup.bytes)) as Map<String, Object?>;
      expect(json['format'], CyclocksBackupService.format);
      expect(json['version'], CyclocksBackupService.formatVersion);
      expect(
        json.keys,
        unorderedEquals(<String>[
          'format',
          'version',
          'exportedAt',
          'cyclocks',
        ]),
      );
      expect(json, isNot(contains('appSettings')));
      final serializedBackup = utf8.decode(backup.bytes);
      expect(serializedBackup, isNot(contains(darkModeSetting)));
      expect(serializedBackup, isNot(contains(languageSetting)));
      expect(
        serializedBackup,
        isNot(contains(desktopStepChangeNotificationsEnabledKey)),
      );
      expect(serializedBackup, isNot(contains('device_only_preference')));

      // Even if a hand-edited or future file contains preference-shaped root
      // data, the importer reads only the Cyclock list.
      json['appSettings'] = <String, Object?>{
        darkModeSetting: true,
        languageSetting: 'hu',
      };
      json['sharedPreferences'] = <String, Object?>{
        desktopStepChangeNotificationsEnabledKey: true,
        'device_only_preference': 'overwrite-local',
      };
      final importBytes = Uint8List.fromList(utf8.encode(jsonEncode(json)));

      final result = await CyclocksBackupService(
        target,
      ).importBackup(importBytes);

      expect(result.added, 1);
      expect(result.replaced, 0);
      expect(result.kept, 0);
      final restored = (await target.cyclocksDao.getAllCyclocks()).single;
      expect(restored.name, 'C0');
      expect(restored.lastEditedAt, 123456789);
      expect(restored.icon, 'study');
      expect(restored.completionCue, 'completion_cues/longbell.wav');
      expect(restored.hasFuse, isTrue);
      expect(restored.fuseDuration, 7);

      final cycle = (await target.cyclesDao.getCyclesForCyclock(
        restored.id,
      )).single;
      expect(cycle.name, 'Main cycle');
      expect(cycle.repeatCount, 3);
      expect(cycle.hasInterCycleFuse, isTrue);
      expect(cycle.fuseAfterLastLoop, isTrue);
      final stage = (await target.timerStagesDao.getStagesForCycle(
        cycle.id,
      )).single;
      expect(stage.name, 'Focus');
      expect(stage.durationSeconds, 90);
      expect(
        await target.appSettingsDao
            .getAndroidOverlayPermissionRequestAccepted(),
        isFalse,
      );
      expect(await target.appSettingsDao.getDarkModePreference(), isFalse);
      expect(await target.appSettingsDao.getLanguagePreference(), 'en');
      final preferences = await SharedPreferences.getInstance();
      expect(
        preferences.getBool(desktopStepChangeNotificationsEnabledKey),
        isFalse,
      );
      expect(preferences.getString('device_only_preference'), 'keep-local');
    },
  );

  test(
    'imports by exact name and keeps the most recently edited version',
    () async {
      final source = _memoryDatabase();
      final target = _memoryDatabase();
      addTearDown(source.close);
      addTearDown(target.close);

      await _insertCyclock(
        source,
        name: 'C0',
        lastEditedAt: 300,
        stageName: 'Incoming newer',
      );
      await _insertCyclock(
        source,
        name: 'C1',
        lastEditedAt: 100,
        stageName: 'Incoming older',
      );
      await _insertCyclock(
        source,
        name: 'C2',
        lastEditedAt: 150,
        stageName: 'Incoming new',
      );
      final c0LocalId = await _insertCyclock(
        target,
        name: 'C0',
        lastEditedAt: 200,
        stageName: 'Local older',
      );
      await _insertCyclock(
        target,
        name: 'C1',
        lastEditedAt: 400,
        stageName: 'Local newer',
      );

      final backup = await CyclocksBackupService(source).createBackup();
      final result = await CyclocksBackupService(
        target,
      ).importBackup(backup.bytes);

      expect(result.added, 1);
      expect(result.replaced, 1);
      expect(result.kept, 1);
      final byName = {
        for (final cyclock in await target.cyclocksDao.getAllCyclocks())
          cyclock.name: cyclock,
      };
      expect(byName.keys, containsAll(<String>['C0', 'C1', 'C2']));
      expect(byName['C0']!.id, c0LocalId);
      expect(byName['C0']!.lastEditedAt, 300);
      expect(await _stageName(target, byName['C0']!), 'Incoming newer');
      expect(byName['C1']!.lastEditedAt, 400);
      expect(await _stageName(target, byName['C1']!), 'Local newer');
      expect(await _stageName(target, byName['C2']!), 'Incoming new');
    },
  );

  test('validates every document before applying an import', () async {
    final source = _memoryDatabase();
    final target = _memoryDatabase();
    addTearDown(source.close);
    addTearDown(target.close);

    await _insertCyclock(
      source,
      name: 'C0',
      lastEditedAt: 100,
      stageName: 'Valid first document',
    );
    await _insertCyclock(
      source,
      name: 'C1',
      lastEditedAt: 200,
      stageName: 'Invalid second document',
    );
    final backup = await CyclocksBackupService(source).createBackup();
    final json = jsonDecode(utf8.decode(backup.bytes)) as Map<String, dynamic>;
    final cyclocks = json['cyclocks'] as List<dynamic>;
    final second = cyclocks[1] as Map<String, dynamic>;
    final cycles = second['cycles'] as List<dynamic>;
    final cycle = cycles.single as Map<String, dynamic>;
    final stages = cycle['stages'] as List<dynamic>;
    final stage = stages.single as Map<String, dynamic>;
    stage['durationSeconds'] = 0;
    final invalidBytes = Uint8List.fromList(utf8.encode(jsonEncode(json)));

    await expectLater(
      CyclocksBackupService(target).importBackup(invalidBytes),
      throwsA(isA<CyclocksBackupFormatException>()),
    );
    expect(await target.cyclocksDao.getAllCyclocks(), isEmpty);
  });

  test('exports only the newest version when local names collide', () async {
    final database = _memoryDatabase();
    final restored = _memoryDatabase();
    addTearDown(database.close);
    addTearDown(restored.close);

    await _insertCyclock(
      database,
      name: 'C0',
      lastEditedAt: 100,
      stageName: 'Older duplicate',
    );
    await _insertCyclock(
      database,
      name: 'C0',
      lastEditedAt: 200,
      stageName: 'Newer duplicate',
    );

    final backup = await CyclocksBackupService(database).createBackup();
    expect(backup.cyclockCount, 1);
    await CyclocksBackupService(restored).importBackup(backup.bytes);
    final cyclock = (await restored.cyclocksDao.getAllCyclocks()).single;
    expect(cyclock.lastEditedAt, 200);
    expect(await _stageName(restored, cyclock), 'Newer duplicate');
  });

  test('QR round-trip uses the same name and edit-time merge rules', () async {
    final source = _memoryDatabase();
    final target = _memoryDatabase();
    addTearDown(source.close);
    addTearDown(target.close);

    await _insertCyclock(
      source,
      name: 'C0',
      lastEditedAt: 300,
      stageName: 'Incoming newer',
    );
    await _insertCyclock(
      source,
      name: 'C1',
      lastEditedAt: 100,
      stageName: 'Incoming older',
    );
    await _insertCyclock(
      target,
      name: 'C0',
      lastEditedAt: 200,
      stageName: 'Local older',
    );
    await _insertCyclock(
      target,
      name: 'C1',
      lastEditedAt: 400,
      stageName: 'Local newer',
    );
    await target.appSettingsDao.setDarkModePreference(false);
    await target.appSettingsDao.setLanguagePreference('de');

    final backup = await CyclocksBackupService(source).createBackup();
    final transfer = CyclocksQrTransfer.fromBytes(backup.bytes, chunkSize: 80);
    final assembler = CyclocksQrAssembler();
    Uint8List? scannedBytes;
    for (final frame in transfer.frames.reversed) {
      scannedBytes = assembler.addFrame(frame).bytes ?? scannedBytes;
    }

    final result = await CyclocksBackupService(
      target,
    ).importBackup(scannedBytes!);
    final byName = {
      for (final cyclock in await target.cyclocksDao.getAllCyclocks())
        cyclock.name: cyclock,
    };
    expect(result.replaced, 1);
    expect(result.kept, 1);
    expect(await _stageName(target, byName['C0']!), 'Incoming newer');
    expect(await _stageName(target, byName['C1']!), 'Local newer');
    expect(await target.appSettingsDao.getDarkModePreference(), isFalse);
    expect(await target.appSettingsDao.getLanguagePreference(), 'de');
    final preferences = await SharedPreferences.getInstance();
    expect(preferences.getString('device_only_preference'), 'keep-local');
  });
}

AppDatabase _memoryDatabase() {
  return AppDatabase.namedConstructorForTestingOnly(NativeDatabase.memory());
}

Future<int> _insertCyclock(
  AppDatabase database, {
  required String name,
  required int lastEditedAt,
  required String stageName,
  int durationSeconds = 60,
  int repeatCount = 2,
}) async {
  final cyclockId = await database.cyclocksDao.insertCyclock(
    CyclocksCompanion(
      name: Value(name),
      lastEditedAt: Value(lastEditedAt),
      colorPalette: const Value('purple'),
      icon: const Value('study'),
      completionCue: const Value('completion_cues/longbell.wav'),
      hasFuse: const Value(true),
      fuseDuration: const Value(7),
      fuseSound: const Value('fuses/fuseburn.wav'),
    ),
  );
  final cycleId = await database.cyclesDao.insertCycle(
    CyclesCompanion(
      cyclockId: Value(cyclockId),
      orderIndex: const Value(0),
      name: const Value('Main cycle'),
      repeatCount: Value(repeatCount),
      backgroundColor: const Value('purple'),
      hasInterCycleFuse: const Value(true),
      interCycleFuseDuration: const Value(5),
      interCycleFuseSound: const Value('fuses/fuseburn.wav'),
      fuseAfterLastLoop: const Value(true),
    ),
  );
  await database.timerStagesDao.insertTimerStage(
    TimerStagesCompanion(
      cycleId: Value(cycleId),
      orderIndex: const Value(0),
      name: Value(stageName),
      durationSeconds: Value(durationSeconds),
      color: const Value('purple'),
      sound: const Value('timers/ding_bellboy.wav'),
    ),
  );
  return cyclockId;
}

Future<String> _stageName(AppDatabase database, Cyclock cyclock) async {
  final cycle = (await database.cyclesDao.getCyclesForCyclock(
    cyclock.id,
  )).single;
  return (await database.timerStagesDao.getStagesForCycle(
    cycle.id,
  )).single.name;
}
