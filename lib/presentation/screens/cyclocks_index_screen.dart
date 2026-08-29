import 'package:flutter/material.dart';
import 'package:cyclocks/data/database.dart';
import 'package:cyclocks/presentation/screens/cyclock_running_screen.dart';
import 'package:cyclocks/presentation/screens/settings_screen.dart';
import 'package:cyclocks/presentation/screens/cyclock_edit_screen.dart';
import 'package:cyclocks/helpers/cyclock_navigation.dart';
import 'package:cyclocks/helpers/cyclock_colors.dart';
import 'package:cyclocks/helpers/cyclock_icons.dart';
import 'package:cyclocks/l10n/l10n.dart';

class CyclocksIndexScreen extends StatefulWidget {
  final AppDatabase database;

  const CyclocksIndexScreen({super.key, required this.database});

  @override
  State<CyclocksIndexScreen> createState() => _CyclocksIndexScreenState();
}

class _CyclocksIndexScreenState extends State<CyclocksIndexScreen> {
  List<Cyclock> _cyclocks = [];
  Map<int, CyclockItemColors> _cyclockColors = {};

  @override
  void initState() {
    super.initState();
    _loadCyclocks();
  }

  Future<void> _loadCyclocks() async {
    final cyclocks = await widget.database.cyclocksDao.getAllCyclocks();

    // Calculate color stats for each cyclock
    final Map<int, CyclockItemColors> colorStats = {};

    for (var cyclock in cyclocks) {
      final cycles = await widget.database.cyclesDao.getCyclesForCyclock(
        cyclock.id,
      );
      final colorNames = <String>[];

      for (var cycle in cycles) {
        colorNames.add(cycle.backgroundColor);

        // Count stage colors
        final stages = await widget.database.timerStagesDao.getStagesForCycle(
          cycle.id,
        );
        for (var stage in stages) {
          colorNames.add(stage.color);
        }
      }
      colorStats[cyclock.id] = cyclockItemColors(colorNames);
    }

    if (mounted) {
      setState(() {
        _cyclocks = cyclocks;
        _cyclockColors = colorStats;
      });
    }
  }

  // Helper to confirm and execute deletion
  Future<void> _confirmDelete(Cyclock cyclock) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.l10n.deleteCyclockQuestion),
        content: Text(context.l10n.deleteCyclockConfirmation(cyclock.name)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(context.l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: Text(context.l10n.delete),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await widget.database.transaction(() async {
        await widget.database.cyclocksDao.deleteCyclock(cyclock);
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.cyclockDeleted(cyclock.name))),
        );
        _loadCyclocks();
      }
    }
  }

  int _getCrossAxisCount(BuildContext context) {
    final orientation = MediaQuery.of(context).orientation;
    final width = MediaQuery.of(context).size.width;

    if (orientation == Orientation.landscape) {
      if (width > 1200) return 4;
      if (width > 800) return 3;
      return 2;
    } else {
      return 3;
    }
  }

  @override
  Widget build(BuildContext context) {
    final crossAxisCount = _getCrossAxisCount(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.appTitle),
        // Use Theme default colors for consistency
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      SettingsScreen(database: widget.database),
                ),
              ).then((_) => _loadCyclocks());
            },
          ),
        ],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 1.0,
        ),
        itemCount: _cyclocks.length + 1,
        itemBuilder: (context, index) {
          if (index == _cyclocks.length) {
            return _buildAddCyclockButton();
          } else {
            final cyclock = _cyclocks[index];
            return _buildCyclockCard(cyclock);
          }
        },
      ),
    );
  }

  Widget _buildCyclockCard(Cyclock cyclock) {
    // Get calculated colors or fallback
    final colors =
        _cyclockColors[cyclock.id] ??
        const CyclockItemColors(
          mainColor: Colors.grey,
          iconBackgroundColor: Colors.blueGrey,
        );
    final cardColor = colors.mainColor;
    final iconBgColor = colors.iconBackgroundColor;
    final textColor = cyclockForegroundColor(cardColor);
    final iconGlyphColor = cyclockForegroundColor(iconBgColor);

    return Card(
      elevation: 4,
      color: cardColor, // 1. Most used color fills the card
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          // 1. Main Action: Tap to Run
          Positioned.fill(
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    settings: const RouteSettings(
                      name: cyclockRunningRouteName,
                    ),
                    builder: (context) => CyclockRunningScreen(
                      database: widget.database,
                      cyclock: cyclock,
                    ),
                  ),
                ).then((_) => _loadCyclocks());
              },
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color:
                            iconBgColor, // 2. Second most used color fills the icon background
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 4,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: CyclockIconGlyph(
                        iconId: cyclock.icon,
                        color: iconGlyphColor,
                        size: 25,
                        semanticLabel: context.l10n.cyclockIconSemantics(
                          cyclock.name,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      cyclock.name,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: textColor, // Ensure text is visible
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // 2. Secondary Action: Top Right Menu
          Positioned(
            top: 0,
            right: 0,
            child: PopupMenuButton<String>(
              icon: Icon(
                Icons.more_vert,
                size: 20,
                color: textColor.withValues(alpha: 0.7),
              ),
              tooltip: context.l10n.options,
              onSelected: (value) {
                if (value == 'edit') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CyclockEditScreen(
                        database: widget.database,
                        cyclock: cyclock,
                      ),
                    ),
                  ).then((_) => _loadCyclocks());
                } else if (value == 'delete') {
                  _confirmDelete(cyclock);
                }
              },
              itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                PopupMenuItem<String>(
                  value: 'edit',
                  child: Row(
                    children: [
                      Icon(Icons.edit, size: 20, color: Colors.grey),
                      SizedBox(width: 12),
                      Text(context.l10n.edit),
                    ],
                  ),
                ),
                PopupMenuItem<String>(
                  value: 'delete',
                  child: Row(
                    children: [
                      const Icon(Icons.delete, size: 20, color: Colors.red),
                      const SizedBox(width: 12),
                      Text(
                        context.l10n.delete,
                        style: const TextStyle(color: Colors.red),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAddCyclockButton() {
    return Card(
      elevation: 4,
      // Use theme surface color for the 'Add' button to distinguish it
      color: Theme.of(context).cardColor,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  CyclockEditScreen(database: widget.database),
            ),
          ).then((_) => _loadCyclocks());
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.add,
              size: 40,
              color:
                  Theme.of(context).iconTheme.color?.withValues(alpha: 0.5) ??
                  Colors.grey,
            ),
            const SizedBox(height: 8),
            Text(
              context.l10n.addCyclock,
              style: TextStyle(
                fontSize: 16,
                color:
                    Theme.of(
                      context,
                    ).textTheme.bodyMedium?.color?.withValues(alpha: 0.7) ??
                    Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
