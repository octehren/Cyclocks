import 'package:cyclocks/helpers/desktop_notification_permission_gateway.dart';
import 'package:flutter/foundation.dart';

class DesktopNotificationPermissionController extends ChangeNotifier {
  DesktopNotificationPermissionController({
    DesktopNotificationPermissionGateway? gateway,
  }) : _gateway = gateway ?? DesktopSystemNotificationPermissionGateway();

  final DesktopNotificationPermissionGateway _gateway;

  DesktopNotificationPermissionSnapshot? _snapshot;
  bool _isRefreshing = false;
  Object? _lastError;

  bool get isSupported => _gateway.isSupported;
  bool get isRefreshing => _isRefreshing;
  String? get platformName => _snapshot?.platformName;
  bool? get notificationsAllowed => _snapshot?.notificationsAllowed;
  bool get canRequestPermission => _snapshot?.canRequestPermission ?? false;
  bool get systemManaged => _snapshot?.systemManaged ?? false;
  Object? get lastError => _lastError;

  Future<void> initialize() => refresh();

  Future<void> refresh() async {
    if (!isSupported) return;

    _isRefreshing = true;
    _lastError = null;
    notifyListeners();
    try {
      _snapshot = await _gateway.loadPermissionStatus();
    } catch (error) {
      _lastError = error;
    } finally {
      _isRefreshing = false;
      notifyListeners();
    }
  }

  Future<void> requestPermission() async {
    if (!isSupported || !canRequestPermission) return;

    _isRefreshing = true;
    _lastError = null;
    notifyListeners();
    try {
      await _gateway.requestPermission();
      _snapshot = await _gateway.loadPermissionStatus();
    } catch (error) {
      _lastError = error;
    } finally {
      _isRefreshing = false;
      notifyListeners();
    }
  }
}
