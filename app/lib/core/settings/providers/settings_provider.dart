import 'package:material_ui/material_ui.dart';
import 'package:shad/shad.dart';

import '../models/backend_settings.dart';

enum AppThemeMode {
  system('System', ShadThemeMode.system),
  light('Light', ShadThemeMode.light),
  dark('Dark', ShadThemeMode.dark);

  final String label;
  final ShadThemeMode shadThemeMode;
  const AppThemeMode(this.label, this.shadThemeMode);
}

class SettingsProvider with ChangeNotifier {
  var _appTheme = AppThemeMode.system;
  var _backendSettings = const BackendSettings();

  AppThemeMode get appTheme => _appTheme;
  BackendSettings get backendSettings => _backendSettings;

  void updateAppTheme(AppThemeMode newTheme) {
    if (_appTheme == newTheme) return;
    _appTheme = newTheme;
    notifyListeners();
  }

  void updateBackendSettings(BackendSettings newSettings) {
    if (_backendSettings == newSettings) return;
    _backendSettings = newSettings;
    notifyListeners();
  }
}
