import 'package:injectable/injectable.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Stores lightweight device preferences only (never workouts or sets).
@lazySingleton
class PreferencesService {
  const PreferencesService(this._prefs);

  final SharedPreferences _prefs;

  static const String _themeModeKey = 'eidara_theme_mode';
  static const String _localeKey = 'eidara_locale_code';

  ThemeMode getThemeMode() {
    final value = _prefs.getString(_themeModeKey);
    return switch (value) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  Future<bool> setThemeMode(ThemeMode mode) {
    final serialized = switch (mode) {
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'system',
    };
    return _prefs.setString(_themeModeKey, serialized);
  }

  String getLocaleCode() => _prefs.getString(_localeKey) ?? 'id';

  Future<bool> setLocaleCode(String code) => _prefs.setString(_localeKey, code);
}
