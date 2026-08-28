import 'package:flutter/material.dart';

const String cyclockRunningRouteName = '/cyclock-running';

final GlobalKey<NavigatorState> cyclockNavigatorKey =
    GlobalKey<NavigatorState>();
final CyclockRouteObserver cyclockRouteObserver = CyclockRouteObserver();

class CyclockRouteObserver extends NavigatorObserver with ChangeNotifier {
  bool _isRunningCyclockRoute = false;

  bool get isRunningCyclockRoute => _isRunningCyclockRoute;

  void _update(Route<dynamic>? route) {
    // Dialogs and bottom sheets sit above their owning page. They must not make
    // the app chrome think the user navigated away from the running screen.
    if (route is PopupRoute<dynamic>) return;
    final next = route?.settings.name == cyclockRunningRouteName;
    if (next == _isRunningCyclockRoute) return;
    _isRunningCyclockRoute = next;
    notifyListeners();
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPush(route, previousRoute);
    _update(route);
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPop(route, previousRoute);
    _update(previousRoute);
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didRemove(route, previousRoute);
    _update(previousRoute);
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
    _update(newRoute);
  }
}
