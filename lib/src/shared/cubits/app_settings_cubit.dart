import 'package:eidara/src/core/l10n/strings.g.dart';
import 'package:eidara/src/core/storage/preferences/preferences_service.dart';
import 'package:eidara/src/shared/cubits/app_settings_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:material_ui/material_ui.dart';

/// Global app-scoped Cubit for theme mode (system/light/dark) and locale (id/en).
@lazySingleton
class AppSettingsCubit extends Cubit<AppSettingsState> {
  AppSettingsCubit(this._preferences)
    : super(
        AppSettingsState(
          themeMode: _preferences.getThemeMode(),
          locale: _parseLocale(_preferences.getLocaleCode()),
        ),
      );

  final PreferencesService _preferences;

  void syncLocaleOnStartup() {
    LocaleSettings.setLocaleSync(state.locale);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    await _preferences.setThemeMode(mode);
    emit(state.copyWith(themeMode: mode));
  }

  Future<void> setLocale(AppLocale locale) async {
    await _preferences.setLocaleCode(locale.languageCode);
    LocaleSettings.setLocaleSync(locale);
    emit(state.copyWith(locale: locale));
  }

  static AppLocale _parseLocale(String code) {
    return switch (code.toLowerCase()) {
      'en' => AppLocale.en,
      _ => AppLocale.id,
    };
  }
}
