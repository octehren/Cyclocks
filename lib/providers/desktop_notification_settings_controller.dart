import 'package:cyclocks/helpers/cyclock_notification_service.dart';
import 'package:cyclocks/helpers/desktop_notification_settings_store.dart';
import 'package:flutter/foundation.dart';

class DesktopNotificationSettingsController extends ChangeNotifier {
  DesktopNotificationSettingsController({
    DesktopNotificationSettingsStore? store,
    DesktopNotificationTypeConfigurator? configurator,
  }) : _store = store ?? SharedPreferencesDesktopNotificationSettingsStore(),
       _configurator = configurator ?? cyclockNotificationService;

  final DesktopNotificationSettingsStore _store;
  final DesktopNotificationTypeConfigurator _configurator;

  bool _stepChangesEnabled = true;
  bool _cyclockCompletionEnabled = true;
  bool _isLoading = false;
  Object? _lastError;

  bool get stepChangesEnabled => _stepChangesEnabled;
  bool get cyclockCompletionEnabled => _cyclockCompletionEnabled;
  bool get isLoading => _isLoading;
  Object? get lastError => _lastError;

  Future<void> initialize() async {
    _isLoading = true;
    _lastError = null;
    notifyListeners();
    try {
      final snapshot = await _store.load();
      _stepChangesEnabled = snapshot.stepChangesEnabled;
      _cyclockCompletionEnabled = snapshot.cyclockCompletionEnabled;
      _applyConfiguration();
    } catch (error) {
      _lastError = error;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> setStepChangesEnabled(bool enabled) async {
    if (_stepChangesEnabled == enabled) return;
    _stepChangesEnabled = enabled;
    _lastError = null;
    _applyConfiguration();
    notifyListeners();
    try {
      await _store.setStepChangesEnabled(enabled);
    } catch (error) {
      _lastError = error;
      notifyListeners();
    }
  }

  Future<void> setCyclockCompletionEnabled(bool enabled) async {
    if (_cyclockCompletionEnabled == enabled) return;
    _cyclockCompletionEnabled = enabled;
    _lastError = null;
    _applyConfiguration();
    notifyListeners();
    try {
      await _store.setCyclockCompletionEnabled(enabled);
    } catch (error) {
      _lastError = error;
      notifyListeners();
    }
  }

  void _applyConfiguration() {
    _configurator.configureDesktopNotificationTypes(
      stepChangesEnabled: _stepChangesEnabled,
      cyclockCompletionEnabled: _cyclockCompletionEnabled,
    );
  }
}
