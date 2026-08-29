// ==============================================================================
// FILE: presentation/screens/cyclock_edit_screen.dart
//
// PURPOSE:
// This screen handles the creation and editing of "Cyclocks" (workouts/timers).
// It manages a complex form state including:
// - Global settings (Name, icon, completion cue, Fuse/Warmup)
// - A list of Cycles (Reorderable)
// - A list of Timers per Cycle
// - Audio previewing and selection
// - Database persistence (Insert/Update)
// ==============================================================================

import 'dart:async';
import 'dart:math';

import 'package:audioplayers/audioplayers.dart';
import 'package:cyclocks/data/database.dart';
import 'package:cyclocks/helpers/audio_player_singleton.dart';
import 'package:cyclocks/helpers/cyclock_colors.dart';
import 'package:cyclocks/helpers/cyclock_icons.dart';
import 'package:cyclocks/helpers/sound_helper.dart';
import 'package:cyclocks/l10n/l10n.dart';
import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';

class CyclockEditScreen extends StatefulWidget {
  final AppDatabase database;
  final Random? random;
  // If null, we are creating a new Cyclock. If provided, we are editing.
  final Cyclock? cyclock;

  const CyclockEditScreen({
    super.key,
    required this.database,
    this.cyclock,
    this.random,
  });

  @override
  State<CyclockEditScreen> createState() => _CyclockEditScreenState();
}

class _CyclockEditScreenState extends State<CyclockEditScreen> {
  // ---------------------------------------------------------------------------
  // STATE VARIABLES
  // ---------------------------------------------------------------------------

  // Controllers
  final _nameController = TextEditingController();
  final AudioPlayerSingleton _audioPlayer = AudioPlayerSingleton();

  // Audio Playback State (for Fuse toggle and preview icons)
  PlayerState _playerState = PlayerState.stopped;
  String? _playingSoundFile; // Tracks which specific file is currently playing
  StreamSubscription? _playerStateSubscription;
  StreamSubscription? _playerCompleteSubscription;

  // Form Data: Global Settings
  bool _hasFuse = false;
  int _fuseDuration = 10;
  String _fuseSound = 'fuses/fuseburn.wav';
  String _completionCue = 'completion_cues/longbell.wav';
  String _icon = 'timer';

  // Form Data: The structural hierarchy (List of Cycles -> List of Timers)
  List<CycleForm> _cycles = [];

  // Constant palette for UI selection
  late final Random _random;
  bool _didAddInitialCycle = false;

  List<Color> get _cycleColors =>
      cyclockCycleColorNames.map(cyclockColorFromName).toList();

  // ---------------------------------------------------------------------------
  // LIFECYCLE METHODS
  // ---------------------------------------------------------------------------

  @override
  void initState() {
    super.initState();
    _random = widget.random ?? Random();

    // 1. Setup Audio Listeners to update UI icons when sound starts/stops
    _playerStateSubscription = _audioPlayer.player.onPlayerStateChanged.listen((
      state,
    ) {
      if (mounted) setState(() => _playerState = state);
    });

    _playerCompleteSubscription = _audioPlayer.player.onPlayerComplete.listen((
      _,
    ) {
      if (mounted) setState(() => _playerState = PlayerState.stopped);
    });

    // 2. Load Data if editing, or initialize defaults if creating
    if (widget.cyclock != null) {
      _nameController.text = widget.cyclock!.name;
      _hasFuse = widget.cyclock!.hasFuse;
      _fuseDuration = widget.cyclock!.fuseDuration;
      _fuseSound = SoundHelper.resolveAssetPath(widget.cyclock!.fuseSound);
      _completionCue = SoundHelper.resolveAssetPath(
        widget.cyclock!.completionCue,
      );
      _icon = cyclockIconFromId(widget.cyclock!.icon).id;
      _loadExistingCyclock();
    } else {
      _icon = cyclockIconOptions[_random.nextInt(cyclockIconOptions.length)].id;
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (widget.cyclock == null && !_didAddInitialCycle) {
      _didAddInitialCycle = true;
      _addCycle();
    }
  }

  @override
  void dispose() {
    // Clean up controllers and streams to prevent memory leaks
    _nameController.dispose();
    _playerStateSubscription?.cancel();
    _playerCompleteSubscription?.cancel();
    //_audioPlayer.dispose();
    super.dispose();
  }

  // ---------------------------------------------------------------------------
  // AUDIO LOGIC
  // ---------------------------------------------------------------------------

  // Handles the Play/Pause logic for the Fuse sound in Global Settings
  Future<void> _toggleFuseSound(String assetPath) async {
    // If clicking the button while THIS sound is playing, stop it.
    if (_playerState == PlayerState.playing && _playingSoundFile == assetPath) {
      await _audioPlayer.stop();
    } else {
      // Stop any other sound, setup this one
      await _audioPlayer.stop();
      _playingSoundFile = assetPath;
      await _audioPlayer.playSound(assetPath, loop: true);
    }
  }

  // Plays a short preview of a timer sound (Trigger type)
  Future<void> _previewSound(String assetPath) async {
    try {
      await _audioPlayer.stop();
      _playingSoundFile = assetPath;
      await _audioPlayer.playSound(assetPath, loop: false);
    } catch (e) {
      debugPrint("Error playing sound preview: $e");
    }
  }

  // ---------------------------------------------------------------------------
  // DATA LOADING & PARSING
  // ---------------------------------------------------------------------------

  // Fetches data from Drift DB and populates the local _cycles list
  Future<void> _loadExistingCyclock() async {
    if (widget.cyclock == null) return;

    // 1. Get Cycles
    final dbCycles = await widget.database.cyclesDao.getCyclesForCyclock(
      widget.cyclock!.id,
    );
    List<CycleForm> loadedCycles = [];

    for (var dbCycle in dbCycles) {
      // 2. Get Timers for each Cycle
      final stages = await widget.database.timerStagesDao.getStagesForCycle(
        dbCycle.id,
      );

      // 3. Map DB objects to Form objects
      List<TimerStageForm> formStages = stages.map((s) {
        final totalSeconds = s.durationSeconds <= 0 ? 90 : s.durationSeconds;
        return TimerStageForm(
          name: s.name,
          durationMinutes: (totalSeconds ~/ 60).clamp(0, 90),
          durationSeconds: totalSeconds % 60,
          color: cyclockColorFromName(s.color),
          sound: SoundHelper.resolveAssetPath(s.sound),
        );
      }).toList();

      loadedCycles.add(
        CycleForm(
          name: dbCycle.name,
          repeatCount: dbCycle.repeatCount.clamp(1, 10),
          backgroundColor: cyclockColorFromName(dbCycle.backgroundColor),
          hasInterCycleFuse:
              dbCycle.hasInterCycleFuse && dbCycle.repeatCount >= 2,
          interCycleFuseDuration: dbCycle.interCycleFuseDuration.clamp(2, 60),
          interCycleFuseSound: SoundHelper.resolveAssetPath(
            dbCycle.interCycleFuseSound,
          ),
          fuseAfterLastLoop: dbCycle.fuseAfterLastLoop,
          stages: formStages,
        ),
      );
    }

    setState(() {
      _cycles = loadedCycles;
    });
  }

  // ---------------------------------------------------------------------------
  // FORM MANIPULATION (CRUD on local list)
  // ---------------------------------------------------------------------------

  void _addCycle() {
    setState(() {
      final cycleColor = randomCycleColor(
        _random,
        excluding: _cycles.isEmpty ? null : _cycles.last.backgroundColor,
      );
      final newCycle = CycleForm(
        name: context.l10n.defaultCycleName(_cycles.length + 1),
        repeatCount: 1,
        backgroundColor: cycleColor,
        hasInterCycleFuse: false,
        interCycleFuseDuration: 10,
        interCycleFuseSound: SoundHelper.fuseSounds.first.assetPath,
        fuseAfterLastLoop: false,
        stages: [],
      );
      newCycle.stages.add(
        TimerStageForm(
          name: context.l10n.defaultWorkName,
          durationMinutes: 1,
          durationSeconds: 30,
          color: randomTimerColor(_random, cycleColor),
          sound: SoundHelper.timerSounds.first.assetPath,
        ),
      );
      _cycles.add(newCycle);
    });
  }

  void _addTimerToCycle(int cycleIndex) {
    setState(() {
      final cycle = _cycles[cycleIndex];
      cycle.stages.add(
        TimerStageForm(
          name: context.l10n.defaultTimerName,
          durationMinutes: 1,
          durationSeconds: 30,
          color: randomTimerColor(
            _random,
            cycle.backgroundColor,
            excluding: cycle.stages.isEmpty ? null : cycle.stages.last.color,
          ),
          sound: SoundHelper.timerSounds.first.assetPath,
        ),
      );
    });
  }

  void _selectCycleColor(CycleForm cycle, Color color) {
    setState(() {
      cycle.backgroundColor = color;
      for (final stage in cycle.stages) {
        if (cyclockColorContrast(stage.color, color) < 1.7) {
          stage.color = randomTimerColor(_random, color);
        }
      }
    });
  }

  // ---------------------------------------------------------------------------
  // SAVE LOGIC (Persistence)
  // ---------------------------------------------------------------------------

  Future<void> _saveCyclock() async {
    // 1. Basic Validation
    if (_nameController.text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l10n.enterName)));
      return;
    }
    if (_cycles.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l10n.addAtLeastOneCycle)));
      return;
    }
    if (!SoundHelper.completionCues.any(
      (sound) => sound.assetPath == _completionCue,
    )) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l10n.selectCompletionCue)));
      return;
    }
    if (_cycles.any((c) => c.stages.isEmpty)) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l10n.allCyclesNeedTimers)));
      return;
    }

    // 2. Deep Validation (Duration Limits)
    for (int i = 0; i < _cycles.length; i++) {
      for (int j = 0; j < _cycles[i].stages.length; j++) {
        final stage = _cycles[i].stages[j];
        final totalSeconds =
            (stage.durationMinutes * 60) + stage.durationSeconds;

        if (totalSeconds == 0) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(context.l10n.timerCannotBeZero(stage.name, i + 1)),
              backgroundColor: Colors.red,
            ),
          );
          return;
        }

        if (totalSeconds > 5459) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(context.l10n.timerTooLong(stage.name, i + 1)),
              backgroundColor: Colors.red,
            ),
          );
          return;
        }
      }
    }

    // 3. Prepare Cyclock Data
    final palette = _cycles
        .map((cycle) => cyclockColorName(cycle.backgroundColor))
        .toSet()
        .join(',');

    final companion = CyclocksCompanion(
      name: Value(_nameController.text),
      lastEditedAt: Value(DateTime.now().toUtc().millisecondsSinceEpoch),
      colorPalette: Value(palette),
      icon: Value(_icon),
      completionCue: Value(_completionCue),
      hasFuse: Value(_hasFuse),
      fuseDuration: Value(_fuseDuration),
      fuseSound: Value(_fuseSound),
    );

    await widget.database.transaction(() async {
      // 4. Update or Insert Parent (Cyclock)
      final int cyclockId;
      if (widget.cyclock != null) {
        cyclockId = widget.cyclock!.id;
        await widget.database.cyclocksDao.updateCyclock(
          widget.cyclock!.copyWith(
            name: _nameController.text,
            lastEditedAt: DateTime.now().toUtc().millisecondsSinceEpoch,
            colorPalette: palette,
            icon: _icon,
            completionCue: _completionCue,
            hasFuse: _hasFuse,
            fuseDuration: _fuseDuration,
            fuseSound: _fuseSound,
          ),
        );
        // Cascade delete strategy: wipe children and re-insert
        await widget.database.cyclesDao.deleteCyclesForCyclock(cyclockId);
      } else {
        cyclockId = await widget.database.cyclocksDao.insertCyclock(companion);
      }

      // 5. Insert Children (Cycles & Timers)
      for (int i = 0; i < _cycles.length; i++) {
        final cycleForm = _cycles[i];
        final cycleId = await widget.database.cyclesDao.insertCycle(
          CyclesCompanion(
            cyclockId: Value(cyclockId),
            orderIndex: Value(i),
            name: Value(cycleForm.name),
            repeatCount: Value(cycleForm.repeatCount),
            backgroundColor: Value(cyclockColorName(cycleForm.backgroundColor)),
            hasInterCycleFuse: Value(
              cycleForm.repeatCount >= 2 && cycleForm.hasInterCycleFuse,
            ),
            interCycleFuseDuration: Value(cycleForm.interCycleFuseDuration),
            interCycleFuseSound: Value(cycleForm.interCycleFuseSound),
            fuseAfterLastLoop: Value(cycleForm.fuseAfterLastLoop),
          ),
        );

        for (int j = 0; j < cycleForm.stages.length; j++) {
          final stage = cycleForm.stages[j];
          await widget.database.timerStagesDao.insertTimerStage(
            TimerStagesCompanion(
              cycleId: Value(cycleId),
              orderIndex: Value(j),
              name: Value(stage.name),
              durationSeconds: Value(
                stage.durationMinutes * 60 + stage.durationSeconds,
              ),
              color: Value(cyclockColorName(stage.color)),
              sound: Value(stage.sound),
            ),
          );
        }
      }
    });

    if (mounted) Navigator.pop(context);
  }

  // ---------------------------------------------------------------------------
  // WIDGET BUILDER
  // ---------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;
    final actionBackground = colorScheme.primaryContainer;
    final actionForeground = colorScheme.onPrimaryContainer;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.cyclock == null ? l10n.createCyclock : l10n.editCyclock,
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilledButton.icon(
              key: const Key('saveCyclockButton'),
              style: FilledButton.styleFrom(
                backgroundColor: actionBackground,
                foregroundColor: actionForeground,
              ),
              onPressed: _saveCyclock,
              icon: const Icon(Icons.save),
              label: Text(l10n.save),
            ),
          ),
        ],
      ),
      body: ReorderableListView.builder(
        buildDefaultDragHandles: false,
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 80),
        header: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.cyclockProperties,
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _buildGlobalSettings(),
            const SizedBox(height: 16),
            const Divider(thickness: 2),
            const SizedBox(height: 8),
            Text(
              l10n.cyclesAndTimers,
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
          ],
        ),
        itemCount: _cycles.length,
        onReorder: (oldIndex, newIndex) {
          setState(() {
            if (oldIndex < newIndex) newIndex -= 1;
            final item = _cycles.removeAt(oldIndex);
            _cycles.insert(newIndex, item);
          });
        },
        itemBuilder: (context, index) => _buildCycleCard(index),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: actionBackground,
        foregroundColor: actionForeground,
        onPressed: _addCycle,
        icon: const Icon(Icons.add_circle),
        label: Text(l10n.addCycle),
      ),
    );
  }

  // Helper: Builds the upper form section
  Widget _buildGlobalSettings() {
    final l10n = context.l10n;
    final isPlayingFuse =
        _playerState == PlayerState.playing && _playingSoundFile == _fuseSound;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        TextField(
          key: const Key('cyclockNameField'),
          controller: _nameController,
          decoration: InputDecoration(
            labelText: l10n.cyclockName,
            border: const OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          key: const Key('cyclockIconDropdown'),
          initialValue: _icon,
          decoration: InputDecoration(
            labelText: l10n.cyclockIcon,
            border: const OutlineInputBorder(),
          ),
          items: cyclockIconOptions
              .map(
                (option) => DropdownMenuItem(
                  value: option.id,
                  child: Row(
                    children: [
                      CyclockIconGlyph(iconId: option.id),
                      const SizedBox(width: 12),
                      Text(localizedCyclockIconLabel(l10n, option.id)),
                    ],
                  ),
                ),
              )
              .toList(),
          onChanged: (value) => setState(() => _icon = value!),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: DropdownButtonFormField<String>(
                key: const Key('completionCueDropdown'),
                initialValue: _completionCue,
                decoration: InputDecoration(
                  labelText: l10n.completionCue,
                  helperText: l10n.completionCueHelp,
                  border: const OutlineInputBorder(),
                ),
                items: SoundHelper.completionCues
                    .map(
                      (sound) => DropdownMenuItem(
                        value: sound.assetPath,
                        child: Text(
                          SoundHelper.getLocalizedDisplayName(
                            l10n,
                            sound.assetPath,
                          ),
                        ),
                      ),
                    )
                    .toList(),
                onChanged: (value) => setState(() => _completionCue = value!),
              ),
            ),
            IconButton(
              tooltip: l10n.previewCompletionCue,
              onPressed: () => _previewSound(_completionCue),
              icon: const Icon(Icons.volume_up_rounded),
            ),
          ],
        ),
        SwitchListTile(
          title: Text(l10n.startWithFuse),
          subtitle: Text(
            _hasFuse ? l10n.secondsShort(_fuseDuration) : l10n.off,
          ),
          value: _hasFuse,
          onChanged: (v) => setState(() => _hasFuse = v),
          contentPadding: EdgeInsets.zero,
        ),
        if (_hasFuse) ...[
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.fuseDuration),
                    Slider(
                      min: 2,
                      max: 60,
                      divisions: 58,
                      label: l10n.secondsUnit(_fuseDuration),
                      value: _fuseDuration.toDouble().clamp(2.0, 60.0),
                      onChanged: (v) =>
                          setState(() => _fuseDuration = v.toInt()),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              DropdownButton<String>(
                value: _fuseSound,
                underline: Container(),
                items: SoundHelper.fuseSounds.map((sound) {
                  return DropdownMenuItem(
                    value: sound.assetPath,
                    child: Text(
                      SoundHelper.getLocalizedDisplayName(
                        l10n,
                        sound.assetPath,
                      ),
                    ),
                  );
                }).toList(),
                onChanged: (v) => setState(() => _fuseSound = v!),
              ),
              IconButton(
                icon: Icon(
                  isPlayingFuse
                      ? Icons.pause_circle_filled
                      : Icons.play_circle_fill,
                ),
                color: Theme.of(context).primaryColor,
                onPressed: () => _toggleFuseSound(_fuseSound),
              ),
            ],
          ),
        ],
      ],
    );
  }

  // Helper: Builds an individual Cycle Card (Container for timers)
  Widget _buildCycleCard(int index) {
    final l10n = context.l10n;
    final cycle = _cycles[index];
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Card(
      key: ValueKey(cycle), // Required for reordering
      margin: const EdgeInsets.symmetric(vertical: 8),
      elevation: 4,
      // Visual: Card background tint matches cycle color
      color: cycle.backgroundColor.withValues(alpha: isDark ? 0.15 : 0.1),
      shape: RoundedRectangleBorder(
        side: BorderSide(color: cycle.backgroundColor, width: 3),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                // Custom Reorder Listener applied specifically to this icon
                ReorderableDragStartListener(
                  index: index,
                  child: Container(
                    padding: const EdgeInsets.all(8.0),
                    child: const Icon(Icons.drag_handle, color: Colors.grey),
                  ),
                ),
                Expanded(
                  child: TextFormField(
                    initialValue: cycle.name,
                    decoration: InputDecoration(
                      labelText: l10n.cycleName,
                      isDense: true,
                    ),
                    onChanged: (v) => cycle.name = v,
                  ),
                ),
                const SizedBox(width: 8),
                SizedBox(
                  width: 92,
                  child: DropdownButtonFormField<int>(
                    key: ValueKey('cycleLoops-$index'),
                    initialValue: cycle.repeatCount,
                    decoration: InputDecoration(
                      labelText: l10n.loops,
                      isDense: true,
                    ),
                    items: List.generate(
                      10,
                      (loopIndex) => DropdownMenuItem(
                        value: loopIndex + 1,
                        child: Text('${loopIndex + 1}'),
                      ),
                    ),
                    onChanged: (value) {
                      setState(() {
                        cycle.repeatCount = value!;
                        if (value == 1) {
                          cycle.hasInterCycleFuse = false;
                          cycle.fuseAfterLastLoop = false;
                        }
                      });
                    },
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () => setState(() => _cycles.removeAt(index)),
                ),
              ],
            ),
            const SizedBox(height: 8),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Text(
                    l10n.cycleColor,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  ..._cycleColors.map(
                    (color) => InkWell(
                      onTap: () => _selectCycleColor(cycle, color),
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          color: color,
                          shape: BoxShape.circle,
                          border: cycle.backgroundColor == color
                              ? Border.all(
                                  width: 2,
                                  color: isDark ? Colors.white : Colors.black,
                                )
                              : null,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (cycle.repeatCount >= 2) ...[
              SwitchListTile(
                key: ValueKey('interCycleFuse-$index'),
                title: Text(l10n.interCycleFuse),
                subtitle: Text(l10n.interCycleFuseHelp),
                value: cycle.hasInterCycleFuse,
                contentPadding: EdgeInsets.zero,
                onChanged: (value) =>
                    setState(() => cycle.hasInterCycleFuse = value),
              ),
              if (cycle.hasInterCycleFuse) ...[
                Row(
                  children: [
                    Expanded(
                      child: Slider(
                        min: 2,
                        max: 60,
                        divisions: 58,
                        label: l10n.secondsUnit(cycle.interCycleFuseDuration),
                        value: cycle.interCycleFuseDuration.toDouble(),
                        onChanged: (value) => setState(
                          () => cycle.interCycleFuseDuration = value.toInt(),
                        ),
                      ),
                    ),
                    Text(l10n.secondsUnit(cycle.interCycleFuseDuration)),
                    const SizedBox(width: 8),
                    DropdownButton<String>(
                      value: cycle.interCycleFuseSound,
                      items: SoundHelper.fuseSounds
                          .map(
                            (sound) => DropdownMenuItem(
                              value: sound.assetPath,
                              child: Text(
                                SoundHelper.getLocalizedDisplayName(
                                  l10n,
                                  sound.assetPath,
                                ),
                              ),
                            ),
                          )
                          .toList(),
                      onChanged: (value) =>
                          setState(() => cycle.interCycleFuseSound = value!),
                    ),
                    IconButton(
                      tooltip: l10n.previewInterCycleFuse,
                      onPressed: () =>
                          _toggleFuseSound(cycle.interCycleFuseSound),
                      icon: Icon(
                        _playerState == PlayerState.playing &&
                                _playingSoundFile == cycle.interCycleFuseSound
                            ? Icons.pause_circle_filled
                            : Icons.play_circle_fill,
                      ),
                    ),
                  ],
                ),
                SwitchListTile(
                  key: ValueKey('interCycleFuseAfterLast-$index'),
                  title: Text(l10n.playFuseAfterFinalLoop),
                  subtitle: Text(l10n.playFuseAfterFinalLoopHelp),
                  value: cycle.fuseAfterLastLoop,
                  contentPadding: EdgeInsets.zero,
                  onChanged: (value) =>
                      setState(() => cycle.fuseAfterLastLoop = value),
                ),
              ],
            ],
            const Divider(),

            // Row 3+: Timers list
            ...cycle.stages.asMap().entries.map((entry) {
              return _buildTimerRow(cycle, entry.key, entry.value);
            }),

            // Bottom: Add Timer Button
            Center(
              child: TextButton.icon(
                onPressed: () => _addTimerToCycle(index),
                icon: const Icon(Icons.add),
                label: Text(l10n.addTimer),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper: Builds an individual Timer input row
  Widget _buildTimerRow(CycleForm cycle, int index, TimerStageForm stage) {
    final l10n = context.l10n;
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Theme.of(context).canvasColor,
        border: Border.all(color: Theme.of(context).dividerColor),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          // Row A: Task Name | Min | Sec | Delete
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 4,
                child: TextFormField(
                  initialValue: stage.name,
                  decoration: InputDecoration(
                    labelText: l10n.task,
                    isDense: true,
                    contentPadding: const EdgeInsets.all(12),
                    border: const OutlineInputBorder(),
                  ),
                  onChanged: (v) => stage.name = v,
                ),
              ),
              const SizedBox(width: 8),

              SizedBox(
                width: 88,
                child: DropdownButtonFormField<int>(
                  key: const Key('timerMinutesDropdown'),
                  initialValue: stage.durationMinutes,
                  isExpanded: true,
                  decoration: InputDecoration(
                    labelText: l10n.minutesShort,
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                    border: const OutlineInputBorder(),
                  ),
                  items: List.generate(
                    91,
                    (minute) => DropdownMenuItem(
                      value: minute,
                      enabled: minute != 0 || stage.durationSeconds != 0,
                      child: Text('$minute'),
                    ),
                  ),
                  onChanged: (value) =>
                      setState(() => stage.durationMinutes = value!),
                ),
              ),
              const SizedBox(width: 4),
              SizedBox(
                width: 84,
                child: DropdownButtonFormField<int>(
                  key: const Key('timerSecondsDropdown'),
                  initialValue: stage.durationSeconds,
                  isExpanded: true,
                  decoration: InputDecoration(
                    labelText: l10n.secondsFieldShort,
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                    border: const OutlineInputBorder(),
                  ),
                  items: List.generate(
                    60,
                    (second) => DropdownMenuItem(
                      value: second,
                      enabled: second != 0 || stage.durationMinutes != 0,
                      child: Text('$second'),
                    ),
                  ),
                  onChanged: (value) =>
                      setState(() => stage.durationSeconds = value!),
                ),
              ),

              IconButton(
                icon: const Icon(Icons.close, color: Colors.grey),
                onPressed: () => setState(() => cycle.stages.removeAt(index)),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            ],
          ),
          const SizedBox(height: 8),

          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                Text(
                  l10n.timerColor,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                ...contrastingTimerColors(cycle.backgroundColor).map(
                  (color) => InkWell(
                    onTap: () => setState(() => stage.color = color),
                    child: Container(
                      margin: const EdgeInsets.only(right: 8),
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                        border: stage.color == color
                            ? Border.all(width: 2)
                            : null,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.volume_up, size: 20, color: Colors.grey),
                onPressed: () => _previewSound(stage.sound),
                tooltip: l10n.previewSound,
              ),
              Expanded(
                child: DropdownButtonFormField<String>(
                  initialValue: stage.sound,
                  isDense: true,
                  decoration: InputDecoration(
                    labelText: l10n.timerCue,
                    border: const OutlineInputBorder(),
                  ),
                  items: SoundHelper.timerSounds.map((sound) {
                    return DropdownMenuItem(
                      value: sound.assetPath,
                      child: Text(
                        SoundHelper.getLocalizedDisplayName(
                          l10n,
                          sound.assetPath,
                        ),
                      ),
                    );
                  }).toList(),
                  onChanged: (value) => setState(() => stage.sound = value!),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// HELPER CLASSES (Form Data Models)
// ---------------------------------------------------------------------------

class CycleForm {
  String name;
  int repeatCount;
  Color backgroundColor;
  bool hasInterCycleFuse;
  int interCycleFuseDuration;
  String interCycleFuseSound;
  bool fuseAfterLastLoop;
  List<TimerStageForm> stages;

  CycleForm({
    required this.name,
    required this.repeatCount,
    required this.backgroundColor,
    required this.hasInterCycleFuse,
    required this.interCycleFuseDuration,
    required this.interCycleFuseSound,
    required this.fuseAfterLastLoop,
    required this.stages,
  });
}

class TimerStageForm {
  String name;
  int durationMinutes;
  int durationSeconds;
  Color color;
  String sound;
  TimerStageForm({
    required this.name,
    required this.durationMinutes,
    required this.durationSeconds,
    required this.color,
    required this.sound,
  });
}
