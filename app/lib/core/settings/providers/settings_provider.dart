import 'package:material_ui/material_ui.dart';
import 'package:shad/shad.dart';

import '../models/backend_settings.dart';

class SettingsProvider with ChangeNotifier {
  var _appTheme = ShadThemeMode.system;
  var _backendSettings = const BackendSettings();

  ShadThemeMode get appTheme => _appTheme;
  BackendSettings get backendSettings => _backendSettings;

  void updateAppThemeMode(ShadThemeMode newMode) {
    if (_appTheme == newMode) return;
    _appTheme = newMode;
    notifyListeners();
  }

  void updateBackendSettings(BackendSettings newSettings) {
    if (_backendSettings == newSettings) return;
    _backendSettings = newSettings;
    notifyListeners();
  }
}
