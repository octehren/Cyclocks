import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

const String floatingCyclockOverlayChannel =
    'services.sassysoftware.cyclocks/floating_overlay';

enum FloatingCyclockOverlayAction { togglePlayPause, openCyclock }

final AndroidFloatingCyclockOverlay androidFloatingCyclockOverlay =
    AndroidFloatingCyclockOverlay();

class AndroidFloatingCyclockOverlay {
  AndroidFloatingCyclockOverlay({MethodChannel? channel})
    : _channel = channel ?? const MethodChannel(floatingCyclockOverlayChannel) {
    _channel.setMethodCallHandler(_handleNativeAction);
  }

  final MethodChannel _channel;
  final StreamController<FloatingCyclockOverlayAction> _actions =
      StreamController<FloatingCyclockOverlayAction>.broadcast();

  Stream<FloatingCyclockOverlayAction> get actions => _actions.stream;
  bool get isSupported =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  Future<bool> hasPermission() async {
    if (!isSupported) return false;
    return await _channel.invokeMethod<bool>('hasPermission') ?? false;
  }

  Future<void> requestPermission() async {
    if (!isSupported) return;
    await _channel.invokeMethod<void>('requestPermission');
  }

  Future<bool> show({required bool isRunning}) async {
    if (!isSupported) return false;
    return await _channel.invokeMethod<bool>('show', <String, Object>{
          'isRunning': isRunning,
        }) ??
        false;
  }

  Future<void> update({required bool isRunning}) async {
    if (!isSupported) return;
    await _channel.invokeMethod<void>('update', <String, Object>{
      'isRunning': isRunning,
    });
  }

  Future<void> hide() async {
    if (!isSupported) return;
    await _channel.invokeMethod<void>('hide');
  }

  Future<void> _handleNativeAction(MethodCall call) async {
    switch (call.method) {
      case 'togglePlayPause':
        _actions.add(FloatingCyclockOverlayAction.togglePlayPause);
        break;
      case 'openCyclock':
        _actions.add(FloatingCyclockOverlayAction.openCyclock);
        break;
    }
  }
}
