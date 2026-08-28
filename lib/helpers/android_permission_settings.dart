import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

const String androidPermissionsChannel =
    'services.sassysoftware.cyclocks/android_permissions';

class AndroidPermissionSettings {
  AndroidPermissionSettings({MethodChannel? channel})
    : _channel = channel ?? const MethodChannel(androidPermissionsChannel);

  final MethodChannel _channel;

  bool get isSupported =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  Future<void> openNotificationPermissionSettings() {
    return _open('openNotificationPermissionSettings');
  }

  Future<void> openOverlayPermissionSettings() {
    return _open('openOverlayPermissionSettings');
  }

  Future<void> _open(String method) async {
    if (!isSupported) return;
    await _channel.invokeMethod<void>(method);
  }
}
