import 'dart:convert';

import 'package:cyclocks/data/database.dart';
import 'package:drift/drift.dart';

const String cyclocksBackupDisclaimer =
    'Cyclock names will be used to identify each cyclock and time will be used '
    'as a tie breaker criteria to determine which one to keep. So if device 1 '
    'has a cyclock named C0 and device 2 also has a cyclock named C0, then the '
    'last edited version of C0 will overwrite the other version.';

class CyclocksBackupFile {
  const CyclocksBackupFile({
    required this.filename,
    required this.bytes,
    required this.cyclockCount,
  });

  final String filename;
  final Uint8List bytes;
  final int cyclockCount;
}

class CyclocksImportResult {
  const CyclocksImportResult({
    required this.added,
    required this.replaced,
    required this.kept,
  });

  final int added;
  final int replaced;
  final int kept;

  int get total => added + replaced + kept;
}

class CyclocksBackupFormatException implements Exception {
  const CyclocksBackupFormatException(this.message);

  final String message;

  @override
  String toString() => message;
}

class CyclocksBackupService {
  CyclocksBackupService(this._database);

  static const String format = 'cyclocks-backup';
  static const int formatVersion = 1;

  final AppDatabase _database;

  Future<CyclocksBackupFile> createBackup({DateTime? now}) async {
    final exportedAt = (now ?? DateTime.now()).toUtc();
    final cyclocks = await _database.cyclocksDao.getAllCyclocks();
    final latestByName = <String, Cyclock>{};

    for (final cyclock in cyclocks) {
      final existing = latestByName[cyclock.name];
      if (existing == null || _isLaterCyclock(cyclock, existing)) {
        latestByName[cyclock.name] = cyclock;
      }
    }

    final sortedCyclocks = latestByName.values.toList()
      ..sort((first, second) => first.name.compareTo(second.name));
    final documents = <Map<String, Object?>>[];
    for (final cyclock in sortedCyclocks) {
      documents.add(await _exportCyclock(cyclock));
    }

    // Transfers deliberately contain only the Cyclock hierarchy. Device-local
    // preferences in Drift or SharedPreferences must never cross this boundary.
    final backup = <String, Object?>{
      'format': format,
      'version': formatVersion,
      'exportedAt': exportedAt.toIso8601String(),
      'cyclocks': documents,
    };
    final bytes = Uint8List.fromList(utf8.encode(jsonEncode(backup)));

    return CyclocksBackupFile(
      filename: _filenameFor(exportedAt),
      bytes: bytes,
      cyclockCount: documents.length,
    );
  }

  Future<CyclocksImportResult> importBackup(Uint8List bytes) async {
    final documents = _decodeBackup(bytes);
    var added = 0;
    var replaced = 0;
    var kept = 0;

    await _database.transaction(() async {
      for (final document in documents) {
        final localVersions = await _database.cyclocksDao.getCyclocksByName(
          document.name,
        );
        final local = _latestCyclock(localVersions);

        if (local == null) {
          final cyclockId = await _insertCyclock(document);
          await _insertChildren(cyclockId, document.cycles);
          added++;
        } else if (document.lastEditedAt > local.lastEditedAt) {
          await _database.cyclocksDao.updateCyclock(
            local.copyWith(
              name: document.name,
              lastEditedAt: document.lastEditedAt,
              colorPalette: document.colorPalette,
              icon: document.icon,
              completionCue: document.completionCue,
              hasFuse: document.hasFuse,
              fuseDuration: document.fuseDuration,
              fuseSound: document.fuseSound,
            ),
          );
          await _database.cyclesDao.deleteCyclesForCyclock(local.id);
          await _insertChildren(local.id, document.cycles);
          replaced++;
        } else {
          kept++;
        }
      }
    });

    return CyclocksImportResult(added: added, replaced: replaced, kept: kept);
  }

  Future<Map<String, Object?>> _exportCyclock(Cyclock cyclock) async {
    final cycleDocuments = <Map<String, Object?>>[];
    final cycles = await _database.cyclesDao.getCyclesForCyclock(cyclock.id);
    for (final cycle in cycles) {
      final stages = await _database.timerStagesDao.getStagesForCycle(cycle.id);
      cycleDocuments.add({
        'name': cycle.name,
        'repeatCount': cycle.repeatCount,
        'backgroundColor': cycle.backgroundColor,
        'hasInterCycleFuse': cycle.hasInterCycleFuse,
        'interCycleFuseDuration': cycle.interCycleFuseDuration,
        'interCycleFuseSound': cycle.interCycleFuseSound,
        'fuseAfterLastLoop': cycle.fuseAfterLastLoop,
        'stages': [
          for (final stage in stages)
            {
              'name': stage.name,
              'durationSeconds': stage.durationSeconds,
              'color': stage.color,
              'sound': stage.sound,
            },
        ],
      });
    }

    return {
      'name': cyclock.name,
      'lastEditedAt': cyclock.lastEditedAt,
      'colorPalette': cyclock.colorPalette,
      'icon': cyclock.icon,
      'completionCue': cyclock.completionCue,
      'hasFuse': cyclock.hasFuse,
      'fuseDuration': cyclock.fuseDuration,
      'fuseSound': cyclock.fuseSound,
      'cycles': cycleDocuments,
    };
  }

  List<_BackupCyclock> _decodeBackup(Uint8List bytes) {
    Object? decoded;
    try {
      decoded = jsonDecode(utf8.decode(bytes));
    } on FormatException catch (error) {
      throw CyclocksBackupFormatException(
        'The selected file is not a valid Cyclocks backup: ${error.message}',
      );
    }

    final root = _asObject(decoded, 'backup');
    if (root['format'] != format || root['version'] != formatVersion) {
      throw const CyclocksBackupFormatException(
        'The selected file uses an unsupported Cyclocks backup format.',
      );
    }
    final exportedAt = root['exportedAt'];
    if (exportedAt is! String || DateTime.tryParse(exportedAt) == null) {
      throw const CyclocksBackupFormatException(
        'The backup export timestamp is missing or invalid.',
      );
    }

    final rawCyclocks = root['cyclocks'];
    if (rawCyclocks is! List<Object?>) {
      throw const CyclocksBackupFormatException(
        'The backup does not contain a valid Cyclock list.',
      );
    }

    final latestByName = <String, _BackupCyclock>{};
    for (var index = 0; index < rawCyclocks.length; index++) {
      final document = _BackupCyclock.fromJson(
        rawCyclocks[index],
        'cyclocks[$index]',
      );
      final existing = latestByName[document.name];
      if (existing == null || document.lastEditedAt > existing.lastEditedAt) {
        latestByName[document.name] = document;
      }
    }

    return latestByName.values.toList()
      ..sort((first, second) => first.name.compareTo(second.name));
  }

  Future<int> _insertCyclock(_BackupCyclock document) {
    return _database.cyclocksDao.insertCyclock(
      CyclocksCompanion(
        name: Value(document.name),
        lastEditedAt: Value(document.lastEditedAt),
        colorPalette: Value(document.colorPalette),
        icon: Value(document.icon),
        completionCue: Value(document.completionCue),
        hasFuse: Value(document.hasFuse),
        fuseDuration: Value(document.fuseDuration),
        fuseSound: Value(document.fuseSound),
      ),
    );
  }

  Future<void> _insertChildren(int cyclockId, List<_BackupCycle> cycles) async {
    for (var cycleIndex = 0; cycleIndex < cycles.length; cycleIndex++) {
      final cycle = cycles[cycleIndex];
      final cycleId = await _database.cyclesDao.insertCycle(
        CyclesCompanion(
          cyclockId: Value(cyclockId),
          orderIndex: Value(cycleIndex),
          name: Value(cycle.name),
          repeatCount: Value(cycle.repeatCount),
          backgroundColor: Value(cycle.backgroundColor),
          hasInterCycleFuse: Value(cycle.hasInterCycleFuse),
          interCycleFuseDuration: Value(cycle.interCycleFuseDuration),
          interCycleFuseSound: Value(cycle.interCycleFuseSound),
          fuseAfterLastLoop: Value(cycle.fuseAfterLastLoop),
        ),
      );

      for (var stageIndex = 0; stageIndex < cycle.stages.length; stageIndex++) {
        final stage = cycle.stages[stageIndex];
        await _database.timerStagesDao.insertTimerStage(
          TimerStagesCompanion(
            cycleId: Value(cycleId),
            orderIndex: Value(stageIndex),
            name: Value(stage.name),
            durationSeconds: Value(stage.durationSeconds),
            color: Value(stage.color),
            sound: Value(stage.sound),
          ),
        );
      }
    }
  }

  bool _isLaterCyclock(Cyclock candidate, Cyclock existing) {
    if (candidate.lastEditedAt != existing.lastEditedAt) {
      return candidate.lastEditedAt > existing.lastEditedAt;
    }
    return candidate.id > existing.id;
  }

  Cyclock? _latestCyclock(List<Cyclock> cyclocks) {
    Cyclock? latest;
    for (final cyclock in cyclocks) {
      if (latest == null || _isLaterCyclock(cyclock, latest)) {
        latest = cyclock;
      }
    }
    return latest;
  }

  String _filenameFor(DateTime timestamp) {
    String pad(int value, int width) => value.toString().padLeft(width, '0');
    return 'backup_${pad(timestamp.year, 4)}${pad(timestamp.month, 2)}'
        '${pad(timestamp.day, 2)}T${pad(timestamp.hour, 2)}'
        '${pad(timestamp.minute, 2)}${pad(timestamp.second, 2)}'
        '${pad(timestamp.millisecond, 3)}Z.cyclocks';
  }
}

class _BackupCyclock {
  const _BackupCyclock({
    required this.name,
    required this.lastEditedAt,
    required this.colorPalette,
    required this.icon,
    required this.completionCue,
    required this.hasFuse,
    required this.fuseDuration,
    required this.fuseSound,
    required this.cycles,
  });

  factory _BackupCyclock.fromJson(Object? value, String path) {
    final json = _asObject(value, path);
    final cycles = _asList(json['cycles'], '$path.cycles').indexed
        .map(
          (entry) =>
              _BackupCycle.fromJson(entry.$2, '$path.cycles[${entry.$1}]'),
        )
        .toList(growable: false);
    final name = _asString(json['name'], '$path.name');
    if (name.isEmpty) {
      throw CyclocksBackupFormatException('$path.name cannot be empty.');
    }

    return _BackupCyclock(
      name: name,
      lastEditedAt: _asNonNegativeInt(
        json['lastEditedAt'],
        '$path.lastEditedAt',
      ),
      colorPalette: _asString(json['colorPalette'], '$path.colorPalette'),
      icon: _asString(json['icon'], '$path.icon'),
      completionCue: _asString(json['completionCue'], '$path.completionCue'),
      hasFuse: _asBool(json['hasFuse'], '$path.hasFuse'),
      fuseDuration: _asNonNegativeInt(
        json['fuseDuration'],
        '$path.fuseDuration',
      ),
      fuseSound: _asString(json['fuseSound'], '$path.fuseSound'),
      cycles: cycles,
    );
  }

  final String name;
  final int lastEditedAt;
  final String colorPalette;
  final String icon;
  final String completionCue;
  final bool hasFuse;
  final int fuseDuration;
  final String fuseSound;
  final List<_BackupCycle> cycles;
}

class _BackupCycle {
  const _BackupCycle({
    required this.name,
    required this.repeatCount,
    required this.backgroundColor,
    required this.hasInterCycleFuse,
    required this.interCycleFuseDuration,
    required this.interCycleFuseSound,
    required this.fuseAfterLastLoop,
    required this.stages,
  });

  factory _BackupCycle.fromJson(Object? value, String path) {
    final json = _asObject(value, path);
    final stages = _asList(json['stages'], '$path.stages').indexed
        .map(
          (entry) =>
              _BackupStage.fromJson(entry.$2, '$path.stages[${entry.$1}]'),
        )
        .toList(growable: false);
    final repeatCount = _asNonNegativeInt(
      json['repeatCount'],
      '$path.repeatCount',
    );
    if (repeatCount == 0) {
      throw CyclocksBackupFormatException(
        '$path.repeatCount must be at least 1.',
      );
    }

    return _BackupCycle(
      name: _asString(json['name'], '$path.name'),
      repeatCount: repeatCount,
      backgroundColor: _asString(
        json['backgroundColor'],
        '$path.backgroundColor',
      ),
      hasInterCycleFuse: _asBool(
        json['hasInterCycleFuse'],
        '$path.hasInterCycleFuse',
      ),
      interCycleFuseDuration: _asNonNegativeInt(
        json['interCycleFuseDuration'],
        '$path.interCycleFuseDuration',
      ),
      interCycleFuseSound: _asString(
        json['interCycleFuseSound'],
        '$path.interCycleFuseSound',
      ),
      fuseAfterLastLoop: _asBool(
        json['fuseAfterLastLoop'],
        '$path.fuseAfterLastLoop',
      ),
      stages: stages,
    );
  }

  final String name;
  final int repeatCount;
  final String backgroundColor;
  final bool hasInterCycleFuse;
  final int interCycleFuseDuration;
  final String interCycleFuseSound;
  final bool fuseAfterLastLoop;
  final List<_BackupStage> stages;
}

class _BackupStage {
  const _BackupStage({
    required this.name,
    required this.durationSeconds,
    required this.color,
    required this.sound,
  });

  factory _BackupStage.fromJson(Object? value, String path) {
    final json = _asObject(value, path);
    final durationSeconds = _asNonNegativeInt(
      json['durationSeconds'],
      '$path.durationSeconds',
    );
    if (durationSeconds == 0) {
      throw CyclocksBackupFormatException(
        '$path.durationSeconds must be at least 1.',
      );
    }
    return _BackupStage(
      name: _asString(json['name'], '$path.name'),
      durationSeconds: durationSeconds,
      color: _asString(json['color'], '$path.color'),
      sound: _asString(json['sound'], '$path.sound'),
    );
  }

  final String name;
  final int durationSeconds;
  final String color;
  final String sound;
}

Map<String, Object?> _asObject(Object? value, String path) {
  if (value is! Map<String, Object?>) {
    throw CyclocksBackupFormatException('$path must be an object.');
  }
  return value;
}

List<Object?> _asList(Object? value, String path) {
  if (value is! List<Object?>) {
    throw CyclocksBackupFormatException('$path must be a list.');
  }
  return value;
}

String _asString(Object? value, String path) {
  if (value is! String) {
    throw CyclocksBackupFormatException('$path must be text.');
  }
  return value;
}

bool _asBool(Object? value, String path) {
  if (value is! bool) {
    throw CyclocksBackupFormatException('$path must be true or false.');
  }
  return value;
}

int _asNonNegativeInt(Object? value, String path) {
  if (value is! int || value < 0) {
    throw CyclocksBackupFormatException(
      '$path must be a non-negative whole number.',
    );
  }
  return value;
}
