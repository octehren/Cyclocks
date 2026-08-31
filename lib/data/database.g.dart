// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
mixin _$CyclocksDaoMixin on DatabaseAccessor<AppDatabase> {
  $CyclocksTable get cyclocks => attachedDatabase.cyclocks;
  CyclocksDaoManager get managers => CyclocksDaoManager(this);
}

class CyclocksDaoManager {
  final _$CyclocksDaoMixin _db;
  CyclocksDaoManager(this._db);
  $$CyclocksTableTableManager get cyclocks =>
      $$CyclocksTableTableManager(_db.attachedDatabase, _db.cyclocks);
}

mixin _$CyclesDaoMixin on DatabaseAccessor<AppDatabase> {
  $CyclocksTable get cyclocks => attachedDatabase.cyclocks;
  $CyclesTable get cycles => attachedDatabase.cycles;
  CyclesDaoManager get managers => CyclesDaoManager(this);
}

class CyclesDaoManager {
  final _$CyclesDaoMixin _db;
  CyclesDaoManager(this._db);
  $$CyclocksTableTableManager get cyclocks =>
      $$CyclocksTableTableManager(_db.attachedDatabase, _db.cyclocks);
  $$CyclesTableTableManager get cycles =>
      $$CyclesTableTableManager(_db.attachedDatabase, _db.cycles);
}

mixin _$TimerStagesDaoMixin on DatabaseAccessor<AppDatabase> {
  $CyclocksTable get cyclocks => attachedDatabase.cyclocks;
  $CyclesTable get cycles => attachedDatabase.cycles;
  $TimerStagesTable get timerStages => attachedDatabase.timerStages;
  TimerStagesDaoManager get managers => TimerStagesDaoManager(this);
}

class TimerStagesDaoManager {
  final _$TimerStagesDaoMixin _db;
  TimerStagesDaoManager(this._db);
  $$CyclocksTableTableManager get cyclocks =>
      $$CyclocksTableTableManager(_db.attachedDatabase, _db.cyclocks);
  $$CyclesTableTableManager get cycles =>
      $$CyclesTableTableManager(_db.attachedDatabase, _db.cycles);
  $$TimerStagesTableTableManager get timerStages =>
      $$TimerStagesTableTableManager(_db.attachedDatabase, _db.timerStages);
}

mixin _$AppSettingsDaoMixin on DatabaseAccessor<AppDatabase> {
  $AppSettingsTable get appSettings => attachedDatabase.appSettings;
  AppSettingsDaoManager get managers => AppSettingsDaoManager(this);
}

class AppSettingsDaoManager {
  final _$AppSettingsDaoMixin _db;
  AppSettingsDaoManager(this._db);
  $$AppSettingsTableTableManager get appSettings =>
      $$AppSettingsTableTableManager(_db.attachedDatabase, _db.appSettings);
}

class $CyclocksTable extends Cyclocks with TableInfo<$CyclocksTable, Cyclock> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CyclocksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastEditedAtMeta = const VerificationMeta(
    'lastEditedAt',
  );
  @override
  late final GeneratedColumn<int> lastEditedAt = GeneratedColumn<int>(
    'last_edited_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _colorPaletteMeta = const VerificationMeta(
    'colorPalette',
  );
  @override
  late final GeneratedColumn<String> colorPalette = GeneratedColumn<String>(
    'color_palette',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _iconMeta = const VerificationMeta('icon');
  @override
  late final GeneratedColumn<String> icon = GeneratedColumn<String>(
    'icon',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('timer'),
  );
  static const VerificationMeta _completionCueMeta = const VerificationMeta(
    'completionCue',
  );
  @override
  late final GeneratedColumn<String> completionCue = GeneratedColumn<String>(
    'completion_cue',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('completion_cues/longbell.wav'),
  );
  static const VerificationMeta _hasFuseMeta = const VerificationMeta(
    'hasFuse',
  );
  @override
  late final GeneratedColumn<bool> hasFuse = GeneratedColumn<bool>(
    'has_fuse',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("has_fuse" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _fuseDurationMeta = const VerificationMeta(
    'fuseDuration',
  );
  @override
  late final GeneratedColumn<int> fuseDuration = GeneratedColumn<int>(
    'fuse_duration',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(10),
  );
  static const VerificationMeta _fuseSoundMeta = const VerificationMeta(
    'fuseSound',
  );
  @override
  late final GeneratedColumn<String> fuseSound = GeneratedColumn<String>(
    'fuse_sound',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('fuses/fuseburn.wav'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    lastEditedAt,
    colorPalette,
    icon,
    completionCue,
    hasFuse,
    fuseDuration,
    fuseSound,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cyclocks';
  @override
  VerificationContext validateIntegrity(
    Insertable<Cyclock> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('last_edited_at')) {
      context.handle(
        _lastEditedAtMeta,
        lastEditedAt.isAcceptableOrUnknown(
          data['last_edited_at']!,
          _lastEditedAtMeta,
        ),
      );
    }
    if (data.containsKey('color_palette')) {
      context.handle(
        _colorPaletteMeta,
        colorPalette.isAcceptableOrUnknown(
          data['color_palette']!,
          _colorPaletteMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_colorPaletteMeta);
    }
    if (data.containsKey('icon')) {
      context.handle(
        _iconMeta,
        icon.isAcceptableOrUnknown(data['icon']!, _iconMeta),
      );
    }
    if (data.containsKey('completion_cue')) {
      context.handle(
        _completionCueMeta,
        completionCue.isAcceptableOrUnknown(
          data['completion_cue']!,
          _completionCueMeta,
        ),
      );
    }
    if (data.containsKey('has_fuse')) {
      context.handle(
        _hasFuseMeta,
        hasFuse.isAcceptableOrUnknown(data['has_fuse']!, _hasFuseMeta),
      );
    }
    if (data.containsKey('fuse_duration')) {
      context.handle(
        _fuseDurationMeta,
        fuseDuration.isAcceptableOrUnknown(
          data['fuse_duration']!,
          _fuseDurationMeta,
        ),
      );
    }
    if (data.containsKey('fuse_sound')) {
      context.handle(
        _fuseSoundMeta,
        fuseSound.isAcceptableOrUnknown(data['fuse_sound']!, _fuseSoundMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Cyclock map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Cyclock(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      lastEditedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_edited_at'],
      )!,
      colorPalette: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color_palette'],
      )!,
      icon: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon'],
      )!,
      completionCue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}completion_cue'],
      )!,
      hasFuse: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_fuse'],
      )!,
      fuseDuration: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fuse_duration'],
      )!,
      fuseSound: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fuse_sound'],
      )!,
    );
  }

  @override
  $CyclocksTable createAlias(String alias) {
    return $CyclocksTable(attachedDatabase, alias);
  }
}

class Cyclock extends DataClass implements Insertable<Cyclock> {
  final int id;
  final String name;
  final int lastEditedAt;
  final String colorPalette;
  final String icon;
  final String completionCue;
  final bool hasFuse;
  final int fuseDuration;
  final String fuseSound;
  const Cyclock({
    required this.id,
    required this.name,
    required this.lastEditedAt,
    required this.colorPalette,
    required this.icon,
    required this.completionCue,
    required this.hasFuse,
    required this.fuseDuration,
    required this.fuseSound,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['last_edited_at'] = Variable<int>(lastEditedAt);
    map['color_palette'] = Variable<String>(colorPalette);
    map['icon'] = Variable<String>(icon);
    map['completion_cue'] = Variable<String>(completionCue);
    map['has_fuse'] = Variable<bool>(hasFuse);
    map['fuse_duration'] = Variable<int>(fuseDuration);
    map['fuse_sound'] = Variable<String>(fuseSound);
    return map;
  }

  CyclocksCompanion toCompanion(bool nullToAbsent) {
    return CyclocksCompanion(
      id: Value(id),
      name: Value(name),
      lastEditedAt: Value(lastEditedAt),
      colorPalette: Value(colorPalette),
      icon: Value(icon),
      completionCue: Value(completionCue),
      hasFuse: Value(hasFuse),
      fuseDuration: Value(fuseDuration),
      fuseSound: Value(fuseSound),
    );
  }

  factory Cyclock.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Cyclock(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      lastEditedAt: serializer.fromJson<int>(json['lastEditedAt']),
      colorPalette: serializer.fromJson<String>(json['colorPalette']),
      icon: serializer.fromJson<String>(json['icon']),
      completionCue: serializer.fromJson<String>(json['completionCue']),
      hasFuse: serializer.fromJson<bool>(json['hasFuse']),
      fuseDuration: serializer.fromJson<int>(json['fuseDuration']),
      fuseSound: serializer.fromJson<String>(json['fuseSound']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'lastEditedAt': serializer.toJson<int>(lastEditedAt),
      'colorPalette': serializer.toJson<String>(colorPalette),
      'icon': serializer.toJson<String>(icon),
      'completionCue': serializer.toJson<String>(completionCue),
      'hasFuse': serializer.toJson<bool>(hasFuse),
      'fuseDuration': serializer.toJson<int>(fuseDuration),
      'fuseSound': serializer.toJson<String>(fuseSound),
    };
  }

  Cyclock copyWith({
    int? id,
    String? name,
    int? lastEditedAt,
    String? colorPalette,
    String? icon,
    String? completionCue,
    bool? hasFuse,
    int? fuseDuration,
    String? fuseSound,
  }) => Cyclock(
    id: id ?? this.id,
    name: name ?? this.name,
    lastEditedAt: lastEditedAt ?? this.lastEditedAt,
    colorPalette: colorPalette ?? this.colorPalette,
    icon: icon ?? this.icon,
    completionCue: completionCue ?? this.completionCue,
    hasFuse: hasFuse ?? this.hasFuse,
    fuseDuration: fuseDuration ?? this.fuseDuration,
    fuseSound: fuseSound ?? this.fuseSound,
  );
  Cyclock copyWithCompanion(CyclocksCompanion data) {
    return Cyclock(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      lastEditedAt: data.lastEditedAt.present
          ? data.lastEditedAt.value
          : this.lastEditedAt,
      colorPalette: data.colorPalette.present
          ? data.colorPalette.value
          : this.colorPalette,
      icon: data.icon.present ? data.icon.value : this.icon,
      completionCue: data.completionCue.present
          ? data.completionCue.value
          : this.completionCue,
      hasFuse: data.hasFuse.present ? data.hasFuse.value : this.hasFuse,
      fuseDuration: data.fuseDuration.present
          ? data.fuseDuration.value
          : this.fuseDuration,
      fuseSound: data.fuseSound.present ? data.fuseSound.value : this.fuseSound,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Cyclock(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('lastEditedAt: $lastEditedAt, ')
          ..write('colorPalette: $colorPalette, ')
          ..write('icon: $icon, ')
          ..write('completionCue: $completionCue, ')
          ..write('hasFuse: $hasFuse, ')
          ..write('fuseDuration: $fuseDuration, ')
          ..write('fuseSound: $fuseSound')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    lastEditedAt,
    colorPalette,
    icon,
    completionCue,
    hasFuse,
    fuseDuration,
    fuseSound,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Cyclock &&
          other.id == this.id &&
          other.name == this.name &&
          other.lastEditedAt == this.lastEditedAt &&
          other.colorPalette == this.colorPalette &&
          other.icon == this.icon &&
          other.completionCue == this.completionCue &&
          other.hasFuse == this.hasFuse &&
          other.fuseDuration == this.fuseDuration &&
          other.fuseSound == this.fuseSound);
}

class CyclocksCompanion extends UpdateCompanion<Cyclock> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> lastEditedAt;
  final Value<String> colorPalette;
  final Value<String> icon;
  final Value<String> completionCue;
  final Value<bool> hasFuse;
  final Value<int> fuseDuration;
  final Value<String> fuseSound;
  const CyclocksCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.lastEditedAt = const Value.absent(),
    this.colorPalette = const Value.absent(),
    this.icon = const Value.absent(),
    this.completionCue = const Value.absent(),
    this.hasFuse = const Value.absent(),
    this.fuseDuration = const Value.absent(),
    this.fuseSound = const Value.absent(),
  });
  CyclocksCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.lastEditedAt = const Value.absent(),
    required String colorPalette,
    this.icon = const Value.absent(),
    this.completionCue = const Value.absent(),
    this.hasFuse = const Value.absent(),
    this.fuseDuration = const Value.absent(),
    this.fuseSound = const Value.absent(),
  }) : name = Value(name),
       colorPalette = Value(colorPalette);
  static Insertable<Cyclock> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? lastEditedAt,
    Expression<String>? colorPalette,
    Expression<String>? icon,
    Expression<String>? completionCue,
    Expression<bool>? hasFuse,
    Expression<int>? fuseDuration,
    Expression<String>? fuseSound,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (lastEditedAt != null) 'last_edited_at': lastEditedAt,
      if (colorPalette != null) 'color_palette': colorPalette,
      if (icon != null) 'icon': icon,
      if (completionCue != null) 'completion_cue': completionCue,
      if (hasFuse != null) 'has_fuse': hasFuse,
      if (fuseDuration != null) 'fuse_duration': fuseDuration,
      if (fuseSound != null) 'fuse_sound': fuseSound,
    });
  }

  CyclocksCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int>? lastEditedAt,
    Value<String>? colorPalette,
    Value<String>? icon,
    Value<String>? completionCue,
    Value<bool>? hasFuse,
    Value<int>? fuseDuration,
    Value<String>? fuseSound,
  }) {
    return CyclocksCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      lastEditedAt: lastEditedAt ?? this.lastEditedAt,
      colorPalette: colorPalette ?? this.colorPalette,
      icon: icon ?? this.icon,
      completionCue: completionCue ?? this.completionCue,
      hasFuse: hasFuse ?? this.hasFuse,
      fuseDuration: fuseDuration ?? this.fuseDuration,
      fuseSound: fuseSound ?? this.fuseSound,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (lastEditedAt.present) {
      map['last_edited_at'] = Variable<int>(lastEditedAt.value);
    }
    if (colorPalette.present) {
      map['color_palette'] = Variable<String>(colorPalette.value);
    }
    if (icon.present) {
      map['icon'] = Variable<String>(icon.value);
    }
    if (completionCue.present) {
      map['completion_cue'] = Variable<String>(completionCue.value);
    }
    if (hasFuse.present) {
      map['has_fuse'] = Variable<bool>(hasFuse.value);
    }
    if (fuseDuration.present) {
      map['fuse_duration'] = Variable<int>(fuseDuration.value);
    }
    if (fuseSound.present) {
      map['fuse_sound'] = Variable<String>(fuseSound.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CyclocksCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('lastEditedAt: $lastEditedAt, ')
          ..write('colorPalette: $colorPalette, ')
          ..write('icon: $icon, ')
          ..write('completionCue: $completionCue, ')
          ..write('hasFuse: $hasFuse, ')
          ..write('fuseDuration: $fuseDuration, ')
          ..write('fuseSound: $fuseSound')
          ..write(')'))
        .toString();
  }
}

class $CyclesTable extends Cycles with TableInfo<$CyclesTable, Cycle> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CyclesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _cyclockIdMeta = const VerificationMeta(
    'cyclockId',
  );
  @override
  late final GeneratedColumn<int> cyclockId = GeneratedColumn<int>(
    'cyclock_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES cyclocks (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _orderIndexMeta = const VerificationMeta(
    'orderIndex',
  );
  @override
  late final GeneratedColumn<int> orderIndex = GeneratedColumn<int>(
    'order_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Cycle'),
  );
  static const VerificationMeta _repeatCountMeta = const VerificationMeta(
    'repeatCount',
  );
  @override
  late final GeneratedColumn<int> repeatCount = GeneratedColumn<int>(
    'repeat_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _backgroundColorMeta = const VerificationMeta(
    'backgroundColor',
  );
  @override
  late final GeneratedColumn<String> backgroundColor = GeneratedColumn<String>(
    'background_color',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('blue'),
  );
  static const VerificationMeta _hasInterCycleFuseMeta = const VerificationMeta(
    'hasInterCycleFuse',
  );
  @override
  late final GeneratedColumn<bool> hasInterCycleFuse = GeneratedColumn<bool>(
    'has_inter_cycle_fuse',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("has_inter_cycle_fuse" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _interCycleFuseDurationMeta =
      const VerificationMeta('interCycleFuseDuration');
  @override
  late final GeneratedColumn<int> interCycleFuseDuration = GeneratedColumn<int>(
    'inter_cycle_fuse_duration',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(10),
  );
  static const VerificationMeta _interCycleFuseSoundMeta =
      const VerificationMeta('interCycleFuseSound');
  @override
  late final GeneratedColumn<String> interCycleFuseSound =
      GeneratedColumn<String>(
        'inter_cycle_fuse_sound',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('fuses/fuseburn.wav'),
      );
  static const VerificationMeta _fuseAfterLastLoopMeta = const VerificationMeta(
    'fuseAfterLastLoop',
  );
  @override
  late final GeneratedColumn<bool> fuseAfterLastLoop = GeneratedColumn<bool>(
    'fuse_after_last_loop',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("fuse_after_last_loop" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    cyclockId,
    orderIndex,
    name,
    repeatCount,
    backgroundColor,
    hasInterCycleFuse,
    interCycleFuseDuration,
    interCycleFuseSound,
    fuseAfterLastLoop,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cycles';
  @override
  VerificationContext validateIntegrity(
    Insertable<Cycle> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('cyclock_id')) {
      context.handle(
        _cyclockIdMeta,
        cyclockId.isAcceptableOrUnknown(data['cyclock_id']!, _cyclockIdMeta),
      );
    } else if (isInserting) {
      context.missing(_cyclockIdMeta);
    }
    if (data.containsKey('order_index')) {
      context.handle(
        _orderIndexMeta,
        orderIndex.isAcceptableOrUnknown(data['order_index']!, _orderIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_orderIndexMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    }
    if (data.containsKey('repeat_count')) {
      context.handle(
        _repeatCountMeta,
        repeatCount.isAcceptableOrUnknown(
          data['repeat_count']!,
          _repeatCountMeta,
        ),
      );
    }
    if (data.containsKey('background_color')) {
      context.handle(
        _backgroundColorMeta,
        backgroundColor.isAcceptableOrUnknown(
          data['background_color']!,
          _backgroundColorMeta,
        ),
      );
    }
    if (data.containsKey('has_inter_cycle_fuse')) {
      context.handle(
        _hasInterCycleFuseMeta,
        hasInterCycleFuse.isAcceptableOrUnknown(
          data['has_inter_cycle_fuse']!,
          _hasInterCycleFuseMeta,
        ),
      );
    }
    if (data.containsKey('inter_cycle_fuse_duration')) {
      context.handle(
        _interCycleFuseDurationMeta,
        interCycleFuseDuration.isAcceptableOrUnknown(
          data['inter_cycle_fuse_duration']!,
          _interCycleFuseDurationMeta,
        ),
      );
    }
    if (data.containsKey('inter_cycle_fuse_sound')) {
      context.handle(
        _interCycleFuseSoundMeta,
        interCycleFuseSound.isAcceptableOrUnknown(
          data['inter_cycle_fuse_sound']!,
          _interCycleFuseSoundMeta,
        ),
      );
    }
    if (data.containsKey('fuse_after_last_loop')) {
      context.handle(
        _fuseAfterLastLoopMeta,
        fuseAfterLastLoop.isAcceptableOrUnknown(
          data['fuse_after_last_loop']!,
          _fuseAfterLastLoopMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Cycle map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Cycle(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      cyclockId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cyclock_id'],
      )!,
      orderIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}order_index'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      repeatCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}repeat_count'],
      )!,
      backgroundColor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}background_color'],
      )!,
      hasInterCycleFuse: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_inter_cycle_fuse'],
      )!,
      interCycleFuseDuration: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}inter_cycle_fuse_duration'],
      )!,
      interCycleFuseSound: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}inter_cycle_fuse_sound'],
      )!,
      fuseAfterLastLoop: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}fuse_after_last_loop'],
      )!,
    );
  }

  @override
  $CyclesTable createAlias(String alias) {
    return $CyclesTable(attachedDatabase, alias);
  }
}

class Cycle extends DataClass implements Insertable<Cycle> {
  final int id;
  final int cyclockId;
  final int orderIndex;
  final String name;
  final int repeatCount;
  final String backgroundColor;
  final bool hasInterCycleFuse;
  final int interCycleFuseDuration;
  final String interCycleFuseSound;
  final bool fuseAfterLastLoop;
  const Cycle({
    required this.id,
    required this.cyclockId,
    required this.orderIndex,
    required this.name,
    required this.repeatCount,
    required this.backgroundColor,
    required this.hasInterCycleFuse,
    required this.interCycleFuseDuration,
    required this.interCycleFuseSound,
    required this.fuseAfterLastLoop,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['cyclock_id'] = Variable<int>(cyclockId);
    map['order_index'] = Variable<int>(orderIndex);
    map['name'] = Variable<String>(name);
    map['repeat_count'] = Variable<int>(repeatCount);
    map['background_color'] = Variable<String>(backgroundColor);
    map['has_inter_cycle_fuse'] = Variable<bool>(hasInterCycleFuse);
    map['inter_cycle_fuse_duration'] = Variable<int>(interCycleFuseDuration);
    map['inter_cycle_fuse_sound'] = Variable<String>(interCycleFuseSound);
    map['fuse_after_last_loop'] = Variable<bool>(fuseAfterLastLoop);
    return map;
  }

  CyclesCompanion toCompanion(bool nullToAbsent) {
    return CyclesCompanion(
      id: Value(id),
      cyclockId: Value(cyclockId),
      orderIndex: Value(orderIndex),
      name: Value(name),
      repeatCount: Value(repeatCount),
      backgroundColor: Value(backgroundColor),
      hasInterCycleFuse: Value(hasInterCycleFuse),
      interCycleFuseDuration: Value(interCycleFuseDuration),
      interCycleFuseSound: Value(interCycleFuseSound),
      fuseAfterLastLoop: Value(fuseAfterLastLoop),
    );
  }

  factory Cycle.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Cycle(
      id: serializer.fromJson<int>(json['id']),
      cyclockId: serializer.fromJson<int>(json['cyclockId']),
      orderIndex: serializer.fromJson<int>(json['orderIndex']),
      name: serializer.fromJson<String>(json['name']),
      repeatCount: serializer.fromJson<int>(json['repeatCount']),
      backgroundColor: serializer.fromJson<String>(json['backgroundColor']),
      hasInterCycleFuse: serializer.fromJson<bool>(json['hasInterCycleFuse']),
      interCycleFuseDuration: serializer.fromJson<int>(
        json['interCycleFuseDuration'],
      ),
      interCycleFuseSound: serializer.fromJson<String>(
        json['interCycleFuseSound'],
      ),
      fuseAfterLastLoop: serializer.fromJson<bool>(json['fuseAfterLastLoop']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'cyclockId': serializer.toJson<int>(cyclockId),
      'orderIndex': serializer.toJson<int>(orderIndex),
      'name': serializer.toJson<String>(name),
      'repeatCount': serializer.toJson<int>(repeatCount),
      'backgroundColor': serializer.toJson<String>(backgroundColor),
      'hasInterCycleFuse': serializer.toJson<bool>(hasInterCycleFuse),
      'interCycleFuseDuration': serializer.toJson<int>(interCycleFuseDuration),
      'interCycleFuseSound': serializer.toJson<String>(interCycleFuseSound),
      'fuseAfterLastLoop': serializer.toJson<bool>(fuseAfterLastLoop),
    };
  }

  Cycle copyWith({
    int? id,
    int? cyclockId,
    int? orderIndex,
    String? name,
    int? repeatCount,
    String? backgroundColor,
    bool? hasInterCycleFuse,
    int? interCycleFuseDuration,
    String? interCycleFuseSound,
    bool? fuseAfterLastLoop,
  }) => Cycle(
    id: id ?? this.id,
    cyclockId: cyclockId ?? this.cyclockId,
    orderIndex: orderIndex ?? this.orderIndex,
    name: name ?? this.name,
    repeatCount: repeatCount ?? this.repeatCount,
    backgroundColor: backgroundColor ?? this.backgroundColor,
    hasInterCycleFuse: hasInterCycleFuse ?? this.hasInterCycleFuse,
    interCycleFuseDuration:
        interCycleFuseDuration ?? this.interCycleFuseDuration,
    interCycleFuseSound: interCycleFuseSound ?? this.interCycleFuseSound,
    fuseAfterLastLoop: fuseAfterLastLoop ?? this.fuseAfterLastLoop,
  );
  Cycle copyWithCompanion(CyclesCompanion data) {
    return Cycle(
      id: data.id.present ? data.id.value : this.id,
      cyclockId: data.cyclockId.present ? data.cyclockId.value : this.cyclockId,
      orderIndex: data.orderIndex.present
          ? data.orderIndex.value
          : this.orderIndex,
      name: data.name.present ? data.name.value : this.name,
      repeatCount: data.repeatCount.present
          ? data.repeatCount.value
          : this.repeatCount,
      backgroundColor: data.backgroundColor.present
          ? data.backgroundColor.value
          : this.backgroundColor,
      hasInterCycleFuse: data.hasInterCycleFuse.present
          ? data.hasInterCycleFuse.value
          : this.hasInterCycleFuse,
      interCycleFuseDuration: data.interCycleFuseDuration.present
          ? data.interCycleFuseDuration.value
          : this.interCycleFuseDuration,
      interCycleFuseSound: data.interCycleFuseSound.present
          ? data.interCycleFuseSound.value
          : this.interCycleFuseSound,
      fuseAfterLastLoop: data.fuseAfterLastLoop.present
          ? data.fuseAfterLastLoop.value
          : this.fuseAfterLastLoop,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Cycle(')
          ..write('id: $id, ')
          ..write('cyclockId: $cyclockId, ')
          ..write('orderIndex: $orderIndex, ')
          ..write('name: $name, ')
          ..write('repeatCount: $repeatCount, ')
          ..write('backgroundColor: $backgroundColor, ')
          ..write('hasInterCycleFuse: $hasInterCycleFuse, ')
          ..write('interCycleFuseDuration: $interCycleFuseDuration, ')
          ..write('interCycleFuseSound: $interCycleFuseSound, ')
          ..write('fuseAfterLastLoop: $fuseAfterLastLoop')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    cyclockId,
    orderIndex,
    name,
    repeatCount,
    backgroundColor,
    hasInterCycleFuse,
    interCycleFuseDuration,
    interCycleFuseSound,
    fuseAfterLastLoop,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Cycle &&
          other.id == this.id &&
          other.cyclockId == this.cyclockId &&
          other.orderIndex == this.orderIndex &&
          other.name == this.name &&
          other.repeatCount == this.repeatCount &&
          other.backgroundColor == this.backgroundColor &&
          other.hasInterCycleFuse == this.hasInterCycleFuse &&
          other.interCycleFuseDuration == this.interCycleFuseDuration &&
          other.interCycleFuseSound == this.interCycleFuseSound &&
          other.fuseAfterLastLoop == this.fuseAfterLastLoop);
}

class CyclesCompanion extends UpdateCompanion<Cycle> {
  final Value<int> id;
  final Value<int> cyclockId;
  final Value<int> orderIndex;
  final Value<String> name;
  final Value<int> repeatCount;
  final Value<String> backgroundColor;
  final Value<bool> hasInterCycleFuse;
  final Value<int> interCycleFuseDuration;
  final Value<String> interCycleFuseSound;
  final Value<bool> fuseAfterLastLoop;
  const CyclesCompanion({
    this.id = const Value.absent(),
    this.cyclockId = const Value.absent(),
    this.orderIndex = const Value.absent(),
    this.name = const Value.absent(),
    this.repeatCount = const Value.absent(),
    this.backgroundColor = const Value.absent(),
    this.hasInterCycleFuse = const Value.absent(),
    this.interCycleFuseDuration = const Value.absent(),
    this.interCycleFuseSound = const Value.absent(),
    this.fuseAfterLastLoop = const Value.absent(),
  });
  CyclesCompanion.insert({
    this.id = const Value.absent(),
    required int cyclockId,
    required int orderIndex,
    this.name = const Value.absent(),
    this.repeatCount = const Value.absent(),
    this.backgroundColor = const Value.absent(),
    this.hasInterCycleFuse = const Value.absent(),
    this.interCycleFuseDuration = const Value.absent(),
    this.interCycleFuseSound = const Value.absent(),
    this.fuseAfterLastLoop = const Value.absent(),
  }) : cyclockId = Value(cyclockId),
       orderIndex = Value(orderIndex);
  static Insertable<Cycle> custom({
    Expression<int>? id,
    Expression<int>? cyclockId,
    Expression<int>? orderIndex,
    Expression<String>? name,
    Expression<int>? repeatCount,
    Expression<String>? backgroundColor,
    Expression<bool>? hasInterCycleFuse,
    Expression<int>? interCycleFuseDuration,
    Expression<String>? interCycleFuseSound,
    Expression<bool>? fuseAfterLastLoop,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (cyclockId != null) 'cyclock_id': cyclockId,
      if (orderIndex != null) 'order_index': orderIndex,
      if (name != null) 'name': name,
      if (repeatCount != null) 'repeat_count': repeatCount,
      if (backgroundColor != null) 'background_color': backgroundColor,
      if (hasInterCycleFuse != null) 'has_inter_cycle_fuse': hasInterCycleFuse,
      if (interCycleFuseDuration != null)
        'inter_cycle_fuse_duration': interCycleFuseDuration,
      if (interCycleFuseSound != null)
        'inter_cycle_fuse_sound': interCycleFuseSound,
      if (fuseAfterLastLoop != null) 'fuse_after_last_loop': fuseAfterLastLoop,
    });
  }

  CyclesCompanion copyWith({
    Value<int>? id,
    Value<int>? cyclockId,
    Value<int>? orderIndex,
    Value<String>? name,
    Value<int>? repeatCount,
    Value<String>? backgroundColor,
    Value<bool>? hasInterCycleFuse,
    Value<int>? interCycleFuseDuration,
    Value<String>? interCycleFuseSound,
    Value<bool>? fuseAfterLastLoop,
  }) {
    return CyclesCompanion(
      id: id ?? this.id,
      cyclockId: cyclockId ?? this.cyclockId,
      orderIndex: orderIndex ?? this.orderIndex,
      name: name ?? this.name,
      repeatCount: repeatCount ?? this.repeatCount,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      hasInterCycleFuse: hasInterCycleFuse ?? this.hasInterCycleFuse,
      interCycleFuseDuration:
          interCycleFuseDuration ?? this.interCycleFuseDuration,
      interCycleFuseSound: interCycleFuseSound ?? this.interCycleFuseSound,
      fuseAfterLastLoop: fuseAfterLastLoop ?? this.fuseAfterLastLoop,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (cyclockId.present) {
      map['cyclock_id'] = Variable<int>(cyclockId.value);
    }
    if (orderIndex.present) {
      map['order_index'] = Variable<int>(orderIndex.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (repeatCount.present) {
      map['repeat_count'] = Variable<int>(repeatCount.value);
    }
    if (backgroundColor.present) {
      map['background_color'] = Variable<String>(backgroundColor.value);
    }
    if (hasInterCycleFuse.present) {
      map['has_inter_cycle_fuse'] = Variable<bool>(hasInterCycleFuse.value);
    }
    if (interCycleFuseDuration.present) {
      map['inter_cycle_fuse_duration'] = Variable<int>(
        interCycleFuseDuration.value,
      );
    }
    if (interCycleFuseSound.present) {
      map['inter_cycle_fuse_sound'] = Variable<String>(
        interCycleFuseSound.value,
      );
    }
    if (fuseAfterLastLoop.present) {
      map['fuse_after_last_loop'] = Variable<bool>(fuseAfterLastLoop.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CyclesCompanion(')
          ..write('id: $id, ')
          ..write('cyclockId: $cyclockId, ')
          ..write('orderIndex: $orderIndex, ')
          ..write('name: $name, ')
          ..write('repeatCount: $repeatCount, ')
          ..write('backgroundColor: $backgroundColor, ')
          ..write('hasInterCycleFuse: $hasInterCycleFuse, ')
          ..write('interCycleFuseDuration: $interCycleFuseDuration, ')
          ..write('interCycleFuseSound: $interCycleFuseSound, ')
          ..write('fuseAfterLastLoop: $fuseAfterLastLoop')
          ..write(')'))
        .toString();
  }
}

class $TimerStagesTable extends TimerStages
    with TableInfo<$TimerStagesTable, TimerStage> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TimerStagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _cycleIdMeta = const VerificationMeta(
    'cycleId',
  );
  @override
  late final GeneratedColumn<int> cycleId = GeneratedColumn<int>(
    'cycle_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES cycles (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _orderIndexMeta = const VerificationMeta(
    'orderIndex',
  );
  @override
  late final GeneratedColumn<int> orderIndex = GeneratedColumn<int>(
    'order_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _durationSecondsMeta = const VerificationMeta(
    'durationSeconds',
  );
  @override
  late final GeneratedColumn<int> durationSeconds = GeneratedColumn<int>(
    'duration_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<String> color = GeneratedColumn<String>(
    'color',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _soundMeta = const VerificationMeta('sound');
  @override
  late final GeneratedColumn<String> sound = GeneratedColumn<String>(
    'sound',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    cycleId,
    orderIndex,
    name,
    durationSeconds,
    color,
    sound,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'timer_stages';
  @override
  VerificationContext validateIntegrity(
    Insertable<TimerStage> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('cycle_id')) {
      context.handle(
        _cycleIdMeta,
        cycleId.isAcceptableOrUnknown(data['cycle_id']!, _cycleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_cycleIdMeta);
    }
    if (data.containsKey('order_index')) {
      context.handle(
        _orderIndexMeta,
        orderIndex.isAcceptableOrUnknown(data['order_index']!, _orderIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_orderIndexMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('duration_seconds')) {
      context.handle(
        _durationSecondsMeta,
        durationSeconds.isAcceptableOrUnknown(
          data['duration_seconds']!,
          _durationSecondsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_durationSecondsMeta);
    }
    if (data.containsKey('color')) {
      context.handle(
        _colorMeta,
        color.isAcceptableOrUnknown(data['color']!, _colorMeta),
      );
    } else if (isInserting) {
      context.missing(_colorMeta);
    }
    if (data.containsKey('sound')) {
      context.handle(
        _soundMeta,
        sound.isAcceptableOrUnknown(data['sound']!, _soundMeta),
      );
    } else if (isInserting) {
      context.missing(_soundMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TimerStage map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TimerStage(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      cycleId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cycle_id'],
      )!,
      orderIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}order_index'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      durationSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_seconds'],
      )!,
      color: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color'],
      )!,
      sound: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sound'],
      )!,
    );
  }

  @override
  $TimerStagesTable createAlias(String alias) {
    return $TimerStagesTable(attachedDatabase, alias);
  }
}

class TimerStage extends DataClass implements Insertable<TimerStage> {
  final int id;
  final int cycleId;
  final int orderIndex;
  final String name;
  final int durationSeconds;
  final String color;
  final String sound;
  const TimerStage({
    required this.id,
    required this.cycleId,
    required this.orderIndex,
    required this.name,
    required this.durationSeconds,
    required this.color,
    required this.sound,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['cycle_id'] = Variable<int>(cycleId);
    map['order_index'] = Variable<int>(orderIndex);
    map['name'] = Variable<String>(name);
    map['duration_seconds'] = Variable<int>(durationSeconds);
    map['color'] = Variable<String>(color);
    map['sound'] = Variable<String>(sound);
    return map;
  }

  TimerStagesCompanion toCompanion(bool nullToAbsent) {
    return TimerStagesCompanion(
      id: Value(id),
      cycleId: Value(cycleId),
      orderIndex: Value(orderIndex),
      name: Value(name),
      durationSeconds: Value(durationSeconds),
      color: Value(color),
      sound: Value(sound),
    );
  }

  factory TimerStage.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TimerStage(
      id: serializer.fromJson<int>(json['id']),
      cycleId: serializer.fromJson<int>(json['cycleId']),
      orderIndex: serializer.fromJson<int>(json['orderIndex']),
      name: serializer.fromJson<String>(json['name']),
      durationSeconds: serializer.fromJson<int>(json['durationSeconds']),
      color: serializer.fromJson<String>(json['color']),
      sound: serializer.fromJson<String>(json['sound']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'cycleId': serializer.toJson<int>(cycleId),
      'orderIndex': serializer.toJson<int>(orderIndex),
      'name': serializer.toJson<String>(name),
      'durationSeconds': serializer.toJson<int>(durationSeconds),
      'color': serializer.toJson<String>(color),
      'sound': serializer.toJson<String>(sound),
    };
  }

  TimerStage copyWith({
    int? id,
    int? cycleId,
    int? orderIndex,
    String? name,
    int? durationSeconds,
    String? color,
    String? sound,
  }) => TimerStage(
    id: id ?? this.id,
    cycleId: cycleId ?? this.cycleId,
    orderIndex: orderIndex ?? this.orderIndex,
    name: name ?? this.name,
    durationSeconds: durationSeconds ?? this.durationSeconds,
    color: color ?? this.color,
    sound: sound ?? this.sound,
  );
  TimerStage copyWithCompanion(TimerStagesCompanion data) {
    return TimerStage(
      id: data.id.present ? data.id.value : this.id,
      cycleId: data.cycleId.present ? data.cycleId.value : this.cycleId,
      orderIndex: data.orderIndex.present
          ? data.orderIndex.value
          : this.orderIndex,
      name: data.name.present ? data.name.value : this.name,
      durationSeconds: data.durationSeconds.present
          ? data.durationSeconds.value
          : this.durationSeconds,
      color: data.color.present ? data.color.value : this.color,
      sound: data.sound.present ? data.sound.value : this.sound,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TimerStage(')
          ..write('id: $id, ')
          ..write('cycleId: $cycleId, ')
          ..write('orderIndex: $orderIndex, ')
          ..write('name: $name, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('color: $color, ')
          ..write('sound: $sound')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, cycleId, orderIndex, name, durationSeconds, color, sound);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TimerStage &&
          other.id == this.id &&
          other.cycleId == this.cycleId &&
          other.orderIndex == this.orderIndex &&
          other.name == this.name &&
          other.durationSeconds == this.durationSeconds &&
          other.color == this.color &&
          other.sound == this.sound);
}

class TimerStagesCompanion extends UpdateCompanion<TimerStage> {
  final Value<int> id;
  final Value<int> cycleId;
  final Value<int> orderIndex;
  final Value<String> name;
  final Value<int> durationSeconds;
  final Value<String> color;
  final Value<String> sound;
  const TimerStagesCompanion({
    this.id = const Value.absent(),
    this.cycleId = const Value.absent(),
    this.orderIndex = const Value.absent(),
    this.name = const Value.absent(),
    this.durationSeconds = const Value.absent(),
    this.color = const Value.absent(),
    this.sound = const Value.absent(),
  });
  TimerStagesCompanion.insert({
    this.id = const Value.absent(),
    required int cycleId,
    required int orderIndex,
    required String name,
    required int durationSeconds,
    required String color,
    required String sound,
  }) : cycleId = Value(cycleId),
       orderIndex = Value(orderIndex),
       name = Value(name),
       durationSeconds = Value(durationSeconds),
       color = Value(color),
       sound = Value(sound);
  static Insertable<TimerStage> custom({
    Expression<int>? id,
    Expression<int>? cycleId,
    Expression<int>? orderIndex,
    Expression<String>? name,
    Expression<int>? durationSeconds,
    Expression<String>? color,
    Expression<String>? sound,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (cycleId != null) 'cycle_id': cycleId,
      if (orderIndex != null) 'order_index': orderIndex,
      if (name != null) 'name': name,
      if (durationSeconds != null) 'duration_seconds': durationSeconds,
      if (color != null) 'color': color,
      if (sound != null) 'sound': sound,
    });
  }

  TimerStagesCompanion copyWith({
    Value<int>? id,
    Value<int>? cycleId,
    Value<int>? orderIndex,
    Value<String>? name,
    Value<int>? durationSeconds,
    Value<String>? color,
    Value<String>? sound,
  }) {
    return TimerStagesCompanion(
      id: id ?? this.id,
      cycleId: cycleId ?? this.cycleId,
      orderIndex: orderIndex ?? this.orderIndex,
      name: name ?? this.name,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      color: color ?? this.color,
      sound: sound ?? this.sound,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (cycleId.present) {
      map['cycle_id'] = Variable<int>(cycleId.value);
    }
    if (orderIndex.present) {
      map['order_index'] = Variable<int>(orderIndex.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (durationSeconds.present) {
      map['duration_seconds'] = Variable<int>(durationSeconds.value);
    }
    if (color.present) {
      map['color'] = Variable<String>(color.value);
    }
    if (sound.present) {
      map['sound'] = Variable<String>(sound.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TimerStagesCompanion(')
          ..write('id: $id, ')
          ..write('cycleId: $cycleId, ')
          ..write('orderIndex: $orderIndex, ')
          ..write('name: $name, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('color: $color, ')
          ..write('sound: $sound')
          ..write(')'))
        .toString();
  }
}

class $AppSettingsTable extends AppSettings
    with TableInfo<$AppSettingsTable, AppSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _boolValueMeta = const VerificationMeta(
    'boolValue',
  );
  @override
  late final GeneratedColumn<bool> boolValue = GeneratedColumn<bool>(
    'bool_value',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("bool_value" IN (0, 1))',
    ),
  );
  static const VerificationMeta _textValueMeta = const VerificationMeta(
    'textValue',
  );
  @override
  late final GeneratedColumn<String> textValue = GeneratedColumn<String>(
    'text_value',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [name, boolValue, textValue];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppSetting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('bool_value')) {
      context.handle(
        _boolValueMeta,
        boolValue.isAcceptableOrUnknown(data['bool_value']!, _boolValueMeta),
      );
    }
    if (data.containsKey('text_value')) {
      context.handle(
        _textValueMeta,
        textValue.isAcceptableOrUnknown(data['text_value']!, _textValueMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {name};
  @override
  AppSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSetting(
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      boolValue: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}bool_value'],
      ),
      textValue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}text_value'],
      ),
    );
  }

  @override
  $AppSettingsTable createAlias(String alias) {
    return $AppSettingsTable(attachedDatabase, alias);
  }
}

class AppSetting extends DataClass implements Insertable<AppSetting> {
  final String name;
  final bool? boolValue;
  final String? textValue;
  const AppSetting({required this.name, this.boolValue, this.textValue});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || boolValue != null) {
      map['bool_value'] = Variable<bool>(boolValue);
    }
    if (!nullToAbsent || textValue != null) {
      map['text_value'] = Variable<String>(textValue);
    }
    return map;
  }

  AppSettingsCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsCompanion(
      name: Value(name),
      boolValue: boolValue == null && nullToAbsent
          ? const Value.absent()
          : Value(boolValue),
      textValue: textValue == null && nullToAbsent
          ? const Value.absent()
          : Value(textValue),
    );
  }

  factory AppSetting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSetting(
      name: serializer.fromJson<String>(json['name']),
      boolValue: serializer.fromJson<bool?>(json['boolValue']),
      textValue: serializer.fromJson<String?>(json['textValue']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'name': serializer.toJson<String>(name),
      'boolValue': serializer.toJson<bool?>(boolValue),
      'textValue': serializer.toJson<String?>(textValue),
    };
  }

  AppSetting copyWith({
    String? name,
    Value<bool?> boolValue = const Value.absent(),
    Value<String?> textValue = const Value.absent(),
  }) => AppSetting(
    name: name ?? this.name,
    boolValue: boolValue.present ? boolValue.value : this.boolValue,
    textValue: textValue.present ? textValue.value : this.textValue,
  );
  AppSetting copyWithCompanion(AppSettingsCompanion data) {
    return AppSetting(
      name: data.name.present ? data.name.value : this.name,
      boolValue: data.boolValue.present ? data.boolValue.value : this.boolValue,
      textValue: data.textValue.present ? data.textValue.value : this.textValue,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSetting(')
          ..write('name: $name, ')
          ..write('boolValue: $boolValue, ')
          ..write('textValue: $textValue')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(name, boolValue, textValue);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSetting &&
          other.name == this.name &&
          other.boolValue == this.boolValue &&
          other.textValue == this.textValue);
}

class AppSettingsCompanion extends UpdateCompanion<AppSetting> {
  final Value<String> name;
  final Value<bool?> boolValue;
  final Value<String?> textValue;
  final Value<int> rowid;
  const AppSettingsCompanion({
    this.name = const Value.absent(),
    this.boolValue = const Value.absent(),
    this.textValue = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppSettingsCompanion.insert({
    required String name,
    this.boolValue = const Value.absent(),
    this.textValue = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : name = Value(name);
  static Insertable<AppSetting> custom({
    Expression<String>? name,
    Expression<bool>? boolValue,
    Expression<String>? textValue,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (name != null) 'name': name,
      if (boolValue != null) 'bool_value': boolValue,
      if (textValue != null) 'text_value': textValue,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppSettingsCompanion copyWith({
    Value<String>? name,
    Value<bool?>? boolValue,
    Value<String?>? textValue,
    Value<int>? rowid,
  }) {
    return AppSettingsCompanion(
      name: name ?? this.name,
      boolValue: boolValue ?? this.boolValue,
      textValue: textValue ?? this.textValue,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (boolValue.present) {
      map['bool_value'] = Variable<bool>(boolValue.value);
    }
    if (textValue.present) {
      map['text_value'] = Variable<String>(textValue.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsCompanion(')
          ..write('name: $name, ')
          ..write('boolValue: $boolValue, ')
          ..write('textValue: $textValue, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CyclocksTable cyclocks = $CyclocksTable(this);
  late final $CyclesTable cycles = $CyclesTable(this);
  late final $TimerStagesTable timerStages = $TimerStagesTable(this);
  late final $AppSettingsTable appSettings = $AppSettingsTable(this);
  late final CyclocksDao cyclocksDao = CyclocksDao(this as AppDatabase);
  late final CyclesDao cyclesDao = CyclesDao(this as AppDatabase);
  late final TimerStagesDao timerStagesDao = TimerStagesDao(
    this as AppDatabase,
  );
  late final AppSettingsDao appSettingsDao = AppSettingsDao(
    this as AppDatabase,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    cyclocks,
    cycles,
    timerStages,
    appSettings,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'cyclocks',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('cycles', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'cycles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('timer_stages', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$CyclocksTableCreateCompanionBuilder =
    CyclocksCompanion Function({
      Value<int> id,
      required String name,
      Value<int> lastEditedAt,
      required String colorPalette,
      Value<String> icon,
      Value<String> completionCue,
      Value<bool> hasFuse,
      Value<int> fuseDuration,
      Value<String> fuseSound,
    });
typedef $$CyclocksTableUpdateCompanionBuilder =
    CyclocksCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<int> lastEditedAt,
      Value<String> colorPalette,
      Value<String> icon,
      Value<String> completionCue,
      Value<bool> hasFuse,
      Value<int> fuseDuration,
      Value<String> fuseSound,
    });

final class $$CyclocksTableReferences
    extends BaseReferences<_$AppDatabase, $CyclocksTable, Cyclock> {
  $$CyclocksTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$CyclesTable, List<Cycle>> _cyclesRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.cycles,
    aliasName: 'cyclocks__id__cycles__cyclock_id',
  );

  $$CyclesTableProcessedTableManager get cyclesRefs {
    final manager = $$CyclesTableTableManager(
      $_db,
      $_db.cycles,
    ).filter((f) => f.cyclockId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_cyclesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CyclocksTableFilterComposer
    extends Composer<_$AppDatabase, $CyclocksTable> {
  $$CyclocksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastEditedAt => $composableBuilder(
    column: $table.lastEditedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get colorPalette => $composableBuilder(
    column: $table.colorPalette,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get completionCue => $composableBuilder(
    column: $table.completionCue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasFuse => $composableBuilder(
    column: $table.hasFuse,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fuseDuration => $composableBuilder(
    column: $table.fuseDuration,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fuseSound => $composableBuilder(
    column: $table.fuseSound,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> cyclesRefs(
    Expression<bool> Function($$CyclesTableFilterComposer f) f,
  ) {
    final $$CyclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.cycles,
      getReferencedColumn: (t) => t.cyclockId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CyclesTableFilterComposer(
            $db: $db,
            $table: $db.cycles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CyclocksTableOrderingComposer
    extends Composer<_$AppDatabase, $CyclocksTable> {
  $$CyclocksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastEditedAt => $composableBuilder(
    column: $table.lastEditedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get colorPalette => $composableBuilder(
    column: $table.colorPalette,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get completionCue => $composableBuilder(
    column: $table.completionCue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasFuse => $composableBuilder(
    column: $table.hasFuse,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fuseDuration => $composableBuilder(
    column: $table.fuseDuration,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fuseSound => $composableBuilder(
    column: $table.fuseSound,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CyclocksTableAnnotationComposer
    extends Composer<_$AppDatabase, $CyclocksTable> {
  $$CyclocksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get lastEditedAt => $composableBuilder(
    column: $table.lastEditedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get colorPalette => $composableBuilder(
    column: $table.colorPalette,
    builder: (column) => column,
  );

  GeneratedColumn<String> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);

  GeneratedColumn<String> get completionCue => $composableBuilder(
    column: $table.completionCue,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hasFuse =>
      $composableBuilder(column: $table.hasFuse, builder: (column) => column);

  GeneratedColumn<int> get fuseDuration => $composableBuilder(
    column: $table.fuseDuration,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fuseSound =>
      $composableBuilder(column: $table.fuseSound, builder: (column) => column);

  Expression<T> cyclesRefs<T extends Object>(
    Expression<T> Function($$CyclesTableAnnotationComposer a) f,
  ) {
    final $$CyclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.cycles,
      getReferencedColumn: (t) => t.cyclockId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CyclesTableAnnotationComposer(
            $db: $db,
            $table: $db.cycles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CyclocksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CyclocksTable,
          Cyclock,
          $$CyclocksTableFilterComposer,
          $$CyclocksTableOrderingComposer,
          $$CyclocksTableAnnotationComposer,
          $$CyclocksTableCreateCompanionBuilder,
          $$CyclocksTableUpdateCompanionBuilder,
          (Cyclock, $$CyclocksTableReferences),
          Cyclock,
          PrefetchHooks Function({bool cyclesRefs})
        > {
  $$CyclocksTableTableManager(_$AppDatabase db, $CyclocksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CyclocksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CyclocksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CyclocksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> lastEditedAt = const Value.absent(),
                Value<String> colorPalette = const Value.absent(),
                Value<String> icon = const Value.absent(),
                Value<String> completionCue = const Value.absent(),
                Value<bool> hasFuse = const Value.absent(),
                Value<int> fuseDuration = const Value.absent(),
                Value<String> fuseSound = const Value.absent(),
              }) => CyclocksCompanion(
                id: id,
                name: name,
                lastEditedAt: lastEditedAt,
                colorPalette: colorPalette,
                icon: icon,
                completionCue: completionCue,
                hasFuse: hasFuse,
                fuseDuration: fuseDuration,
                fuseSound: fuseSound,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<int> lastEditedAt = const Value.absent(),
                required String colorPalette,
                Value<String> icon = const Value.absent(),
                Value<String> completionCue = const Value.absent(),
                Value<bool> hasFuse = const Value.absent(),
                Value<int> fuseDuration = const Value.absent(),
                Value<String> fuseSound = const Value.absent(),
              }) => CyclocksCompanion.insert(
                id: id,
                name: name,
                lastEditedAt: lastEditedAt,
                colorPalette: colorPalette,
                icon: icon,
                completionCue: completionCue,
                hasFuse: hasFuse,
                fuseDuration: fuseDuration,
                fuseSound: fuseSound,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$CyclocksTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({cyclesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (cyclesRefs) db.cycles],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (cyclesRefs)
                    await $_getPrefetchedData<Cyclock, $CyclocksTable, Cycle>(
                      currentTable: table,
                      referencedTable: $$CyclocksTableReferences
                          ._cyclesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$CyclocksTableReferences(db, table, p0).cyclesRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.cyclockId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$CyclocksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CyclocksTable,
      Cyclock,
      $$CyclocksTableFilterComposer,
      $$CyclocksTableOrderingComposer,
      $$CyclocksTableAnnotationComposer,
      $$CyclocksTableCreateCompanionBuilder,
      $$CyclocksTableUpdateCompanionBuilder,
      (Cyclock, $$CyclocksTableReferences),
      Cyclock,
      PrefetchHooks Function({bool cyclesRefs})
    >;
typedef $$CyclesTableCreateCompanionBuilder =
    CyclesCompanion Function({
      Value<int> id,
      required int cyclockId,
      required int orderIndex,
      Value<String> name,
      Value<int> repeatCount,
      Value<String> backgroundColor,
      Value<bool> hasInterCycleFuse,
      Value<int> interCycleFuseDuration,
      Value<String> interCycleFuseSound,
      Value<bool> fuseAfterLastLoop,
    });
typedef $$CyclesTableUpdateCompanionBuilder =
    CyclesCompanion Function({
      Value<int> id,
      Value<int> cyclockId,
      Value<int> orderIndex,
      Value<String> name,
      Value<int> repeatCount,
      Value<String> backgroundColor,
      Value<bool> hasInterCycleFuse,
      Value<int> interCycleFuseDuration,
      Value<String> interCycleFuseSound,
      Value<bool> fuseAfterLastLoop,
    });

final class $$CyclesTableReferences
    extends BaseReferences<_$AppDatabase, $CyclesTable, Cycle> {
  $$CyclesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CyclocksTable _cyclockIdTable(_$AppDatabase db) =>
      db.cyclocks.createAlias('cycles__cyclock_id__cyclocks__id');

  $$CyclocksTableProcessedTableManager get cyclockId {
    final $_column = $_itemColumn<int>('cyclock_id')!;

    final manager = $$CyclocksTableTableManager(
      $_db,
      $_db.cyclocks,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_cyclockIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$TimerStagesTable, List<TimerStage>>
  _timerStagesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.timerStages,
    aliasName: 'cycles__id__timer_stages__cycle_id',
  );

  $$TimerStagesTableProcessedTableManager get timerStagesRefs {
    final manager = $$TimerStagesTableTableManager(
      $_db,
      $_db.timerStages,
    ).filter((f) => f.cycleId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_timerStagesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CyclesTableFilterComposer
    extends Composer<_$AppDatabase, $CyclesTable> {
  $$CyclesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get orderIndex => $composableBuilder(
    column: $table.orderIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get repeatCount => $composableBuilder(
    column: $table.repeatCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get backgroundColor => $composableBuilder(
    column: $table.backgroundColor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasInterCycleFuse => $composableBuilder(
    column: $table.hasInterCycleFuse,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get interCycleFuseDuration => $composableBuilder(
    column: $table.interCycleFuseDuration,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get interCycleFuseSound => $composableBuilder(
    column: $table.interCycleFuseSound,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get fuseAfterLastLoop => $composableBuilder(
    column: $table.fuseAfterLastLoop,
    builder: (column) => ColumnFilters(column),
  );

  $$CyclocksTableFilterComposer get cyclockId {
    final $$CyclocksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cyclockId,
      referencedTable: $db.cyclocks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CyclocksTableFilterComposer(
            $db: $db,
            $table: $db.cyclocks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> timerStagesRefs(
    Expression<bool> Function($$TimerStagesTableFilterComposer f) f,
  ) {
    final $$TimerStagesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.timerStages,
      getReferencedColumn: (t) => t.cycleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TimerStagesTableFilterComposer(
            $db: $db,
            $table: $db.timerStages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CyclesTableOrderingComposer
    extends Composer<_$AppDatabase, $CyclesTable> {
  $$CyclesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get orderIndex => $composableBuilder(
    column: $table.orderIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get repeatCount => $composableBuilder(
    column: $table.repeatCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get backgroundColor => $composableBuilder(
    column: $table.backgroundColor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasInterCycleFuse => $composableBuilder(
    column: $table.hasInterCycleFuse,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get interCycleFuseDuration => $composableBuilder(
    column: $table.interCycleFuseDuration,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get interCycleFuseSound => $composableBuilder(
    column: $table.interCycleFuseSound,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get fuseAfterLastLoop => $composableBuilder(
    column: $table.fuseAfterLastLoop,
    builder: (column) => ColumnOrderings(column),
  );

  $$CyclocksTableOrderingComposer get cyclockId {
    final $$CyclocksTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cyclockId,
      referencedTable: $db.cyclocks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CyclocksTableOrderingComposer(
            $db: $db,
            $table: $db.cyclocks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CyclesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CyclesTable> {
  $$CyclesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get orderIndex => $composableBuilder(
    column: $table.orderIndex,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get repeatCount => $composableBuilder(
    column: $table.repeatCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get backgroundColor => $composableBuilder(
    column: $table.backgroundColor,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hasInterCycleFuse => $composableBuilder(
    column: $table.hasInterCycleFuse,
    builder: (column) => column,
  );

  GeneratedColumn<int> get interCycleFuseDuration => $composableBuilder(
    column: $table.interCycleFuseDuration,
    builder: (column) => column,
  );

  GeneratedColumn<String> get interCycleFuseSound => $composableBuilder(
    column: $table.interCycleFuseSound,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get fuseAfterLastLoop => $composableBuilder(
    column: $table.fuseAfterLastLoop,
    builder: (column) => column,
  );

  $$CyclocksTableAnnotationComposer get cyclockId {
    final $$CyclocksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cyclockId,
      referencedTable: $db.cyclocks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CyclocksTableAnnotationComposer(
            $db: $db,
            $table: $db.cyclocks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> timerStagesRefs<T extends Object>(
    Expression<T> Function($$TimerStagesTableAnnotationComposer a) f,
  ) {
    final $$TimerStagesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.timerStages,
      getReferencedColumn: (t) => t.cycleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TimerStagesTableAnnotationComposer(
            $db: $db,
            $table: $db.timerStages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CyclesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CyclesTable,
          Cycle,
          $$CyclesTableFilterComposer,
          $$CyclesTableOrderingComposer,
          $$CyclesTableAnnotationComposer,
          $$CyclesTableCreateCompanionBuilder,
          $$CyclesTableUpdateCompanionBuilder,
          (Cycle, $$CyclesTableReferences),
          Cycle,
          PrefetchHooks Function({bool cyclockId, bool timerStagesRefs})
        > {
  $$CyclesTableTableManager(_$AppDatabase db, $CyclesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CyclesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CyclesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CyclesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> cyclockId = const Value.absent(),
                Value<int> orderIndex = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> repeatCount = const Value.absent(),
                Value<String> backgroundColor = const Value.absent(),
                Value<bool> hasInterCycleFuse = const Value.absent(),
                Value<int> interCycleFuseDuration = const Value.absent(),
                Value<String> interCycleFuseSound = const Value.absent(),
                Value<bool> fuseAfterLastLoop = const Value.absent(),
              }) => CyclesCompanion(
                id: id,
                cyclockId: cyclockId,
                orderIndex: orderIndex,
                name: name,
                repeatCount: repeatCount,
                backgroundColor: backgroundColor,
                hasInterCycleFuse: hasInterCycleFuse,
                interCycleFuseDuration: interCycleFuseDuration,
                interCycleFuseSound: interCycleFuseSound,
                fuseAfterLastLoop: fuseAfterLastLoop,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int cyclockId,
                required int orderIndex,
                Value<String> name = const Value.absent(),
                Value<int> repeatCount = const Value.absent(),
                Value<String> backgroundColor = const Value.absent(),
                Value<bool> hasInterCycleFuse = const Value.absent(),
                Value<int> interCycleFuseDuration = const Value.absent(),
                Value<String> interCycleFuseSound = const Value.absent(),
                Value<bool> fuseAfterLastLoop = const Value.absent(),
              }) => CyclesCompanion.insert(
                id: id,
                cyclockId: cyclockId,
                orderIndex: orderIndex,
                name: name,
                repeatCount: repeatCount,
                backgroundColor: backgroundColor,
                hasInterCycleFuse: hasInterCycleFuse,
                interCycleFuseDuration: interCycleFuseDuration,
                interCycleFuseSound: interCycleFuseSound,
                fuseAfterLastLoop: fuseAfterLastLoop,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$CyclesTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback:
              ({cyclockId = false, timerStagesRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (timerStagesRefs) db.timerStages,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (cyclockId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.cyclockId,
                                    referencedTable: $$CyclesTableReferences
                                        ._cyclockIdTable(db),
                                    referencedColumn: $$CyclesTableReferences
                                        ._cyclockIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (timerStagesRefs)
                        await $_getPrefetchedData<
                          Cycle,
                          $CyclesTable,
                          TimerStage
                        >(
                          currentTable: table,
                          referencedTable: $$CyclesTableReferences
                              ._timerStagesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CyclesTableReferences(
                                db,
                                table,
                                p0,
                              ).timerStagesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.cycleId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$CyclesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CyclesTable,
      Cycle,
      $$CyclesTableFilterComposer,
      $$CyclesTableOrderingComposer,
      $$CyclesTableAnnotationComposer,
      $$CyclesTableCreateCompanionBuilder,
      $$CyclesTableUpdateCompanionBuilder,
      (Cycle, $$CyclesTableReferences),
      Cycle,
      PrefetchHooks Function({bool cyclockId, bool timerStagesRefs})
    >;
typedef $$TimerStagesTableCreateCompanionBuilder =
    TimerStagesCompanion Function({
      Value<int> id,
      required int cycleId,
      required int orderIndex,
      required String name,
      required int durationSeconds,
      required String color,
      required String sound,
    });
typedef $$TimerStagesTableUpdateCompanionBuilder =
    TimerStagesCompanion Function({
      Value<int> id,
      Value<int> cycleId,
      Value<int> orderIndex,
      Value<String> name,
      Value<int> durationSeconds,
      Value<String> color,
      Value<String> sound,
    });

final class $$TimerStagesTableReferences
    extends BaseReferences<_$AppDatabase, $TimerStagesTable, TimerStage> {
  $$TimerStagesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CyclesTable _cycleIdTable(_$AppDatabase db) =>
      db.cycles.createAlias('timer_stages__cycle_id__cycles__id');

  $$CyclesTableProcessedTableManager get cycleId {
    final $_column = $_itemColumn<int>('cycle_id')!;

    final manager = $$CyclesTableTableManager(
      $_db,
      $_db.cycles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_cycleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TimerStagesTableFilterComposer
    extends Composer<_$AppDatabase, $TimerStagesTable> {
  $$TimerStagesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get orderIndex => $composableBuilder(
    column: $table.orderIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sound => $composableBuilder(
    column: $table.sound,
    builder: (column) => ColumnFilters(column),
  );

  $$CyclesTableFilterComposer get cycleId {
    final $$CyclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cycleId,
      referencedTable: $db.cycles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CyclesTableFilterComposer(
            $db: $db,
            $table: $db.cycles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TimerStagesTableOrderingComposer
    extends Composer<_$AppDatabase, $TimerStagesTable> {
  $$TimerStagesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get orderIndex => $composableBuilder(
    column: $table.orderIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sound => $composableBuilder(
    column: $table.sound,
    builder: (column) => ColumnOrderings(column),
  );

  $$CyclesTableOrderingComposer get cycleId {
    final $$CyclesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cycleId,
      referencedTable: $db.cycles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CyclesTableOrderingComposer(
            $db: $db,
            $table: $db.cycles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TimerStagesTableAnnotationComposer
    extends Composer<_$AppDatabase, $TimerStagesTable> {
  $$TimerStagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get orderIndex => $composableBuilder(
    column: $table.orderIndex,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<String> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<String> get sound =>
      $composableBuilder(column: $table.sound, builder: (column) => column);

  $$CyclesTableAnnotationComposer get cycleId {
    final $$CyclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cycleId,
      referencedTable: $db.cycles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CyclesTableAnnotationComposer(
            $db: $db,
            $table: $db.cycles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TimerStagesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TimerStagesTable,
          TimerStage,
          $$TimerStagesTableFilterComposer,
          $$TimerStagesTableOrderingComposer,
          $$TimerStagesTableAnnotationComposer,
          $$TimerStagesTableCreateCompanionBuilder,
          $$TimerStagesTableUpdateCompanionBuilder,
          (TimerStage, $$TimerStagesTableReferences),
          TimerStage,
          PrefetchHooks Function({bool cycleId})
        > {
  $$TimerStagesTableTableManager(_$AppDatabase db, $TimerStagesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TimerStagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TimerStagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TimerStagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> cycleId = const Value.absent(),
                Value<int> orderIndex = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> durationSeconds = const Value.absent(),
                Value<String> color = const Value.absent(),
                Value<String> sound = const Value.absent(),
              }) => TimerStagesCompanion(
                id: id,
                cycleId: cycleId,
                orderIndex: orderIndex,
                name: name,
                durationSeconds: durationSeconds,
                color: color,
                sound: sound,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int cycleId,
                required int orderIndex,
                required String name,
                required int durationSeconds,
                required String color,
                required String sound,
              }) => TimerStagesCompanion.insert(
                id: id,
                cycleId: cycleId,
                orderIndex: orderIndex,
                name: name,
                durationSeconds: durationSeconds,
                color: color,
                sound: sound,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$TimerStagesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({cycleId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (cycleId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.cycleId,
                                referencedTable: $$TimerStagesTableReferences
                                    ._cycleIdTable(db),
                                referencedColumn: $$TimerStagesTableReferences
                                    ._cycleIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$TimerStagesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TimerStagesTable,
      TimerStage,
      $$TimerStagesTableFilterComposer,
      $$TimerStagesTableOrderingComposer,
      $$TimerStagesTableAnnotationComposer,
      $$TimerStagesTableCreateCompanionBuilder,
      $$TimerStagesTableUpdateCompanionBuilder,
      (TimerStage, $$TimerStagesTableReferences),
      TimerStage,
      PrefetchHooks Function({bool cycleId})
    >;
typedef $$AppSettingsTableCreateCompanionBuilder =
    AppSettingsCompanion Function({
      required String name,
      Value<bool?> boolValue,
      Value<String?> textValue,
      Value<int> rowid,
    });
typedef $$AppSettingsTableUpdateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<String> name,
      Value<bool?> boolValue,
      Value<String?> textValue,
      Value<int> rowid,
    });

class $$AppSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get boolValue => $composableBuilder(
    column: $table.boolValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get textValue => $composableBuilder(
    column: $table.textValue,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get boolValue => $composableBuilder(
    column: $table.boolValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get textValue => $composableBuilder(
    column: $table.textValue,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<bool> get boolValue =>
      $composableBuilder(column: $table.boolValue, builder: (column) => column);

  GeneratedColumn<String> get textValue =>
      $composableBuilder(column: $table.textValue, builder: (column) => column);
}

class $$AppSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppSettingsTable,
          AppSetting,
          $$AppSettingsTableFilterComposer,
          $$AppSettingsTableOrderingComposer,
          $$AppSettingsTableAnnotationComposer,
          $$AppSettingsTableCreateCompanionBuilder,
          $$AppSettingsTableUpdateCompanionBuilder,
          (
            AppSetting,
            BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>,
          ),
          AppSetting,
          PrefetchHooks Function()
        > {
  $$AppSettingsTableTableManager(_$AppDatabase db, $AppSettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> name = const Value.absent(),
                Value<bool?> boolValue = const Value.absent(),
                Value<String?> textValue = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AppSettingsCompanion(
                name: name,
                boolValue: boolValue,
                textValue: textValue,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String name,
                Value<bool?> boolValue = const Value.absent(),
                Value<String?> textValue = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AppSettingsCompanion.insert(
                name: name,
                boolValue: boolValue,
                textValue: textValue,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppSettingsTable,
      AppSetting,
      $$AppSettingsTableFilterComposer,
      $$AppSettingsTableOrderingComposer,
      $$AppSettingsTableAnnotationComposer,
      $$AppSettingsTableCreateCompanionBuilder,
      $$AppSettingsTableUpdateCompanionBuilder,
      (
        AppSetting,
        BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>,
      ),
      AppSetting,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CyclocksTableTableManager get cyclocks =>
      $$CyclocksTableTableManager(_db, _db.cyclocks);
  $$CyclesTableTableManager get cycles =>
      $$CyclesTableTableManager(_db, _db.cycles);
  $$TimerStagesTableTableManager get timerStages =>
      $$TimerStagesTableTableManager(_db, _db.timerStages);
  $$AppSettingsTableTableManager get appSettings =>
      $$AppSettingsTableTableManager(_db, _db.appSettings);
}
