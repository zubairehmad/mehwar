import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:mehwar/core/settings/providers/settings_provider.dart';

import '../../settings/models/backend_settings.dart';
import '../repositories/backend_repository.dart';

enum BackendConnectionStatus {
  connected,
  disconnected,
  connecting,
}

class BackendProvider with ChangeNotifier {
  static const backendPollLimit = Duration(seconds: 3);

  BackendException? _lastError;
  Timer? _periodicBackendCheck;
  late BackendSettings _prevSettings;
  late final SettingsProvider _settingsProvider;

  var _status = BackendConnectionStatus.disconnected;

  int _reqId = 0;

  BackendException? get lastError => _lastError;
  BackendConnectionStatus get status => _status;

  BackendProvider(SettingsProvider provider) : _settingsProvider = provider {
    _prevSettings = provider.backendSettings;
    BackendRepository.updateBaseUrl(_prevSettings.baseUrl);
    provider.addListener(_onSettingsUpdated);

    if (!provider.backendSettings.isUnset) {
      _checkHealth();
    }
  }

  @override
  void dispose() {
    ++_reqId;
    _settingsProvider.removeListener(_onSettingsUpdated);
    _periodicBackendCheck?.cancel();
    super.dispose();
  }

  void _onSettingsUpdated() {
    final newBackendSettings = _settingsProvider.backendSettings;
    if (newBackendSettings == _prevSettings) return;

    ++_reqId;
    _periodicBackendCheck?.cancel();
    _periodicBackendCheck = null;

    _prevSettings = newBackendSettings;
    BackendRepository.updateBaseUrl(newBackendSettings.baseUrl);

    // so we show connecting status again
    _status = BackendConnectionStatus.disconnected;
    if (newBackendSettings.isUnset) {
      notifyListeners();
    } else {
      _checkHealth();
    }
  }

  Future<void> _checkHealth() async {
    if (_status == BackendConnectionStatus.connecting) return;

    final id = _reqId;

    _lastError = null;
    if (_status == BackendConnectionStatus.disconnected) {
      _status = BackendConnectionStatus.connecting;
      notifyListeners();
    }

    try {
      await BackendRepository.checkHealth();

      // avoid stale requests to update state.
      if (id != _reqId) return;

      if (_status == BackendConnectionStatus.connecting) {
        _status = BackendConnectionStatus.connected;
      }
      notifyListeners();
    } on BackendException catch (e) {
      if (id != _reqId) return;

      _lastError = e;
      _status = BackendConnectionStatus.disconnected;
      notifyListeners();
    }

    _periodicBackendCheck = Timer(
      backendPollLimit,
      _checkHealth,
    );
  }
}
