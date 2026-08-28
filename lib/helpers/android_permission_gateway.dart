import 'package:cyclocks/helpers/android_floating_cyclock_overlay.dart';
import 'package:cyclocks/helpers/android_permission_settings.dart';
import 'package:cyclocks/helpers/cyclock_notification_service.dart';

class AndroidPermissionSnapshot {
  const AndroidPermissionSnapshot({
    required this.notificationsGranted,
    required this.overlayGranted,
    required this.exactAlarmsGranted,
  });

  final bool notificationsGranted;
  final bool overlayGranted;
  final bool exactAlarmsGranted;
}

abstract interface class AndroidPermissionGateway {
  bool get isSupported;

  Future<AndroidPermissionSnapshot> loadPermissionStatus();

  Future<void> openNotificationPermissionSettings();

  Future<void> openOverlayPermissionSettings();
}

class AndroidSystemPermissionGateway implements AndroidPermissionGateway {
  AndroidSystemPermissionGateway({
    AndroidFloatingCyclockOverlay? overlay,
    AndroidPermissionSettings? permissionSettings,
    CyclockNotificationService? notifications,
  }) : _overlay = overlay ?? androidFloatingCyclockOverlay,
       _permissionSettings = permissionSettings ?? AndroidPermissionSettings(),
       _notifications = notifications ?? cyclockNotificationService;

  final AndroidFloatingCyclockOverlay _overlay;
  final AndroidPermissionSettings _permissionSettings;
  final CyclockNotificationService _notifications;

  @override
  bool get isSupported => _permissionSettings.isSupported;

  @override
  Future<AndroidPermissionSnapshot> loadPermissionStatus() async {
    final results = await Future.wait<bool>([
      _notifications.areAndroidNotificationsEnabled(),
      _overlay.hasPermission(),
    ]);
    return AndroidPermissionSnapshot(
      notificationsGranted: results[0],
      overlayGranted: results[1],
      exactAlarmsGranted: true,
    );
  }

  @override
  Future<void> openNotificationPermissionSettings() {
    return _permissionSettings.openNotificationPermissionSettings();
  }

  @override
  Future<void> openOverlayPermissionSettings() {
    return _permissionSettings.openOverlayPermissionSettings();
  }
}
