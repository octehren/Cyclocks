import 'package:cyclocks/helpers/desktop_notification_permission_gateway.dart';

class FakeDesktopNotificationPermissionGateway
    implements DesktopNotificationPermissionGateway {
  FakeDesktopNotificationPermissionGateway({
    this.supported = true,
    this.snapshot = const DesktopNotificationPermissionSnapshot(
      platformName: 'Linux',
      notificationsAllowed: true,
      canRequestPermission: false,
      systemManaged: true,
    ),
    this.snapshotAfterRequest,
  });

  final bool supported;
  DesktopNotificationPermissionSnapshot snapshot;
  final DesktopNotificationPermissionSnapshot? snapshotAfterRequest;
  int loadCount = 0;
  int requestCount = 0;

  @override
  bool get isSupported => supported;

  @override
  Future<DesktopNotificationPermissionSnapshot> loadPermissionStatus() async {
    loadCount++;
    return snapshot;
  }

  @override
  Future<void> requestPermission() async {
    requestCount++;
    if (snapshotAfterRequest != null) snapshot = snapshotAfterRequest!;
  }
}
