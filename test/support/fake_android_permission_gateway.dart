import 'package:cyclocks/helpers/android_permission_gateway.dart';

class FakeAndroidPermissionGateway implements AndroidPermissionGateway {
  FakeAndroidPermissionGateway({
    this.supported = true,
    this.snapshot = const AndroidPermissionSnapshot(
      notificationsGranted: true,
      overlayGranted: false,
      exactAlarmsGranted: true,
    ),
  });

  final bool supported;
  AndroidPermissionSnapshot snapshot;
  int loadCount = 0;
  int openNotificationSettingsCount = 0;
  int openOverlaySettingsCount = 0;

  @override
  bool get isSupported => supported;

  @override
  Future<AndroidPermissionSnapshot> loadPermissionStatus() async {
    loadCount++;
    return snapshot;
  }

  @override
  Future<void> openNotificationPermissionSettings() async {
    openNotificationSettingsCount++;
  }

  @override
  Future<void> openOverlayPermissionSettings() async {
    openOverlaySettingsCount++;
  }
}
