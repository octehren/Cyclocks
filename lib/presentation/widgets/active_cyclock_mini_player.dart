import 'package:cyclocks/helpers/cyclock_colors.dart';
import 'package:cyclocks/helpers/cyclock_icons.dart';
import 'package:cyclocks/helpers/cyclock_notification_service.dart';
import 'package:cyclocks/l10n/l10n.dart';
import 'package:cyclocks/providers/cyclock_session_controller.dart';
import 'package:flutter/material.dart';

class ActiveCyclockMiniPlayer extends StatelessWidget {
  const ActiveCyclockMiniPlayer({
    super.key,
    required this.session,
    required this.onOpen,
  });

  final CyclockSessionController session;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final cyclock = session.activeCyclock;
    final stage = session.currentStage;
    if (cyclock == null || stage == null || !session.hasActiveCyclock) {
      return const SizedBox.shrink();
    }

    final colorScheme = Theme.of(context).colorScheme;
    final artworkColors =
        session.activeCyclockColors ??
        const CyclockItemColors(
          mainColor: Colors.grey,
          iconBackgroundColor: Colors.blueGrey,
        );
    final artworkForeground = cyclockForegroundColor(
      artworkColors.iconBackgroundColor,
    );
    return SafeArea(
      minimum: const EdgeInsets.fromLTRB(12, 0, 12, 12),
      child: Material(
        key: const Key('activeCyclockMiniPlayer'),
        elevation: 10,
        color: colorScheme.surfaceContainerHigh,
        shadowColor: Colors.black54,
        borderRadius: BorderRadius.circular(18),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onOpen,
          child: SizedBox(
            height: 76,
            child: Row(
              children: [
                Container(
                  key: const Key('activeCyclockArtworkBackground'),
                  width: 76,
                  height: 76,
                  color: artworkColors.mainColor,
                  padding: const EdgeInsets.all(10),
                  child: DecoratedBox(
                    key: const Key('activeCyclockIconBackground'),
                    decoration: BoxDecoration(
                      color: artworkColors.iconBackgroundColor,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: CyclockIconGlyph(
                        key: const Key('activeCyclockIcon'),
                        iconId: cyclock.icon,
                        color: artworkForeground,
                        size: 32,
                        semanticLabel: context.l10n.cyclockIconSemantics(
                          cyclock.name,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        cyclock.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        '${stage.name} · '
                        '${formatNotificationDuration(session.remainingSeconds)}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                Semantics(
                  button: true,
                  label: context.l10n.previousCyclockStep,
                  child: IconButton(
                    key: const Key('previousCyclockStep'),
                    onPressed: session.canGoPrevious
                        ? session.previousStep
                        : null,
                    icon: const Icon(Icons.skip_previous_rounded),
                  ),
                ),
                Semantics(
                  button: true,
                  label: session.isRunning
                      ? context.l10n.pauseCyclock
                      : context.l10n.resumeCyclock,
                  child: IconButton.filled(
                    key: const Key('toggleCyclockPlayback'),
                    onPressed: session.togglePlayPause,
                    icon: Icon(
                      session.isRunning
                          ? Icons.pause_rounded
                          : Icons.play_arrow_rounded,
                    ),
                  ),
                ),
                Semantics(
                  button: true,
                  label: context.l10n.nextCyclockStep,
                  child: IconButton(
                    key: const Key('nextCyclockStep'),
                    onPressed: session.canGoNext ? session.nextStep : null,
                    icon: const Icon(Icons.skip_next_rounded),
                  ),
                ),
                const SizedBox(width: 4),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
