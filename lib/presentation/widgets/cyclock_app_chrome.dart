import 'dart:async';

import 'package:cyclocks/data/database.dart';
import 'package:cyclocks/helpers/android_floating_cyclock_overlay.dart';
import 'package:cyclocks/helpers/cyclock_navigation.dart';
import 'package:cyclocks/presentation/screens/cyclock_running_screen.dart';
import 'package:cyclocks/presentation/widgets/active_cyclock_mini_player.dart';
import 'package:cyclocks/providers/cyclock_session_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CyclockAppChrome extends StatefulWidget {
  const CyclockAppChrome({
    super.key,
    required this.database,
    required this.child,
  });

  final AppDatabase database;
  final Widget child;

  @override
  State<CyclockAppChrome> createState() => _CyclockAppChromeState();
}

class _CyclockAppChromeState extends State<CyclockAppChrome>
    with WidgetsBindingObserver {
  CyclockSessionController? _session;
  StreamSubscription<FloatingCyclockOverlayAction>? _overlayActions;
  AppLifecycleState _lifecycleState = AppLifecycleState.resumed;
  bool _permissionPromptedForSession = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _lifecycleState =
        WidgetsBinding.instance.lifecycleState ?? AppLifecycleState.resumed;
    _overlayActions = androidFloatingCyclockOverlay.actions.listen(
      _handleOverlayAction,
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final nextSession = context.read<CyclockSessionController>();
    if (identical(nextSession, _session)) return;
    _session?.removeListener(_handleSessionChanged);
    _session = nextSession;
    _session!.addListener(_handleSessionChanged);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _lifecycleState = state;
    _syncSystemOverlay();
  }

  void _handleSessionChanged() {
    final session = _session;
    if (session == null) return;

    if (!session.hasActiveCyclock) {
      _permissionPromptedForSession = false;
    } else if (!_permissionPromptedForSession) {
      _permissionPromptedForSession = true;
      unawaited(_offerOverlayPermission());
    }
    _syncSystemOverlay();
  }

  Future<void> _offerOverlayPermission() async {
    if (!androidFloatingCyclockOverlay.isSupported ||
        await androidFloatingCyclockOverlay.hasPermission()) {
      return;
    }

    final dialogContext = cyclockNavigatorKey.currentContext;
    if (dialogContext == null || !dialogContext.mounted) return;
    final allow = await showDialog<bool>(
      context: dialogContext,
      builder: (context) => AlertDialog(
        title: const Text('Enable floating Cyclock control?'),
        content: const Text(
          'Android requires “Display over other apps” access to show the '
          'floating control while Cyclocks is in the background. You can '
          'continue without it and use the notification controls instead.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Not now'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Open settings'),
          ),
        ],
      ),
    );
    if (allow ?? false) {
      await androidFloatingCyclockOverlay.requestPermission();
    }
  }

  void _handleOverlayAction(FloatingCyclockOverlayAction action) {
    final session = _session;
    if (session == null || !session.hasActiveCyclock) return;

    switch (action) {
      case FloatingCyclockOverlayAction.togglePlayPause:
        session.togglePlayPause();
        break;
      case FloatingCyclockOverlayAction.openCyclock:
        _openRunningCyclock();
        break;
    }
  }

  void _syncSystemOverlay() {
    final session = _session;
    if (session == null || !androidFloatingCyclockOverlay.isSupported) return;

    final isOutsideApp =
        _lifecycleState == AppLifecycleState.paused ||
        _lifecycleState == AppLifecycleState.hidden;
    if (isOutsideApp && session.hasActiveCyclock) {
      unawaited(
        androidFloatingCyclockOverlay.show(isRunning: session.isRunning),
      );
    } else {
      unawaited(androidFloatingCyclockOverlay.hide());
    }
  }

  void _openRunningCyclock() {
    final cyclock = _session?.activeCyclock;
    final navigator = cyclockNavigatorKey.currentState;
    if (cyclock == null ||
        navigator == null ||
        cyclockRouteObserver.isRunningCyclockRoute) {
      return;
    }

    navigator.push(
      MaterialPageRoute<void>(
        settings: const RouteSettings(name: cyclockRunningRouteName),
        builder: (_) =>
            CyclockRunningScreen(database: widget.database, cyclock: cyclock),
      ),
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _session?.removeListener(_handleSessionChanged);
    _overlayActions?.cancel();
    unawaited(androidFloatingCyclockOverlay.hide());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        widget.child,
        AnimatedBuilder(
          animation: Listenable.merge([
            context.watch<CyclockSessionController>(),
            cyclockRouteObserver,
          ]),
          builder: (context, _) {
            final session = context.read<CyclockSessionController>();
            if (!session.hasActiveCyclock ||
                cyclockRouteObserver.isRunningCyclockRoute) {
              return const SizedBox.shrink();
            }
            return Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: ActiveCyclockMiniPlayer(
                session: session,
                onOpen: _openRunningCyclock,
              ),
            );
          },
        ),
      ],
    );
  }
}
