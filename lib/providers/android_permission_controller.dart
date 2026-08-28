import 'package:cyclocks/data/database.dart';
import 'package:cyclocks/helpers/android_permission_gateway.dart';
import 'package:flutter/foundation.dart';

class AndroidPermissionController extends ChangeNotifier {
  AndroidPermissionController({
    required AppDatabase database,
    AndroidPermissionGateway? gateway,
  }) : _database = database,
       _gateway = gateway ?? AndroidSystemPermissionGateway();

  final AppDatabase _database;
  final AndroidPermissionGateway _gateway;

  AndroidPermissionSnapshot? _snapshot;
  bool? _overlayPermissionRequestAccepted;
  bool _isRefreshing = false;
  Object? _lastError;

  bool get isSupported => _gateway.isSupported;
  bool get isRefreshing => _isRefreshing;
  bool? get notificationsGranted => _snapshot?.notificationsGranted;
  bool? get overlayGranted => _snapshot?.overlayGranted;
  bool? get exactAlarmsGranted => _snapshot?.exactAlarmsGranted;
  bool? get overlayPermissionRequestAccepted =>
      _overlayPermissionRequestAccepted;
  Object? get lastError => _lastError;

  bool get shouldPromptForOverlayPermission =>
      isSupported &&
      overlayGranted == false &&
      overlayPermissionRequestAccepted != false;

  Future<void> initialize() => refresh();

  Future<void> refresh() async {
    if (!isSupported) return;

    _isRefreshing = true;
    _lastError = null;
    notifyListeners();
    try {
      final results = await Future.wait<Object?>([
        _gateway.loadPermissionStatus(),
        _database.appSettingsDao.getAndroidOverlayPermissionRequestAccepted(),
      ]);
      _snapshot = results[0]! as AndroidPermissionSnapshot;
      _overlayPermissionRequestAccepted = results[1] as bool?;
    } catch (error) {
      _lastError = error;
    } finally {
      _isRefreshing = false;
      notifyListeners();
    }
  }

  Future<void> recordOverlayPermissionResponse({required bool accepted}) async {
    await _database.appSettingsDao.setAndroidOverlayPermissionRequestAccepted(
      accepted,
    );
    _overlayPermissionRequestAccepted = accepted;
    notifyListeners();
  }

  Future<void> openOverlayPermissionSettings() {
    return _gateway.openOverlayPermissionSettings();
  }

  Future<void> openNotificationPermissionSettings() {
    return _gateway.openNotificationPermissionSettings();
  }
}
