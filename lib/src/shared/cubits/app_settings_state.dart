import 'package:eidara/src/core/l10n/strings.g.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:material_ui/material_ui.dart';

part 'app_settings_state.freezed.dart';

@freezed
abstract class AppSettingsState with _$AppSettingsState {
  const factory AppSettingsState({
    required ThemeMode themeMode,
    required AppLocale locale,
  }) = _AppSettingsState;
}
