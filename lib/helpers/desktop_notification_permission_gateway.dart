import 'package:cyclocks/helpers/cyclock_notification_service.dart';

class DesktopNotificationPermissionSnapshot {
  const DesktopNotificationPermissionSnapshot({
    required this.platformName,
    required this.notificationsAllowed,
    required this.canRequestPermission,
    required this.systemManaged,
  });

  final String platformName;
  final bool notificationsAllowed;
  final bool canRequestPermission;
  final bool systemManaged;
}

abstract interface class DesktopNotificationPermissionGateway {
  bool get isSupported;

  Future<DesktopNotificationPermissionSnapshot> loadPermissionStatus();

  Future<void> requestPermission();
}

class DesktopSystemNotificationPermissionGateway
    implements DesktopNotificationPermissionGateway {
  DesktopSystemNotificationPermissionGateway({
    CyclockNotificationService? notifications,
  }) : _notifications = notifications ?? cyclockNotificationService;

  final CyclockNotificationService _notifications;

  @override
  bool get isSupported => _notifications.isDesktopPlatform;

  @override
  Future<DesktopNotificationPermissionSnapshot> loadPermissionStatus() async {
    final platformName = _notifications.desktopPlatformName;
    if (platformName == null) {
      throw StateError('Desktop notification permissions are not supported');
    }

    return DesktopNotificationPermissionSnapshot(
      platformName: platformName,
      notificationsAllowed: await _notifications
          .areDesktopVisualNotificationsAvailable(),
      canRequestPermission:
          _notifications.canRequestDesktopNotificationPermission,
      systemManaged: !_notifications.canRequestDesktopNotificationPermission,
    );
  }

  @override
  Future<void> requestPermission() async {
    await _notifications.requestDesktopNotificationPermission();
  }
}
