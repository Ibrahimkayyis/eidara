import 'package:eidara/src/core/l10n/strings.g.dart';
import 'package:eidara/src/core/theme/app_spacing.dart';
import 'package:eidara/src/shared/cubits/app_settings_cubit.dart';
import 'package:eidara/src/shared/cubits/app_settings_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

/// Nike filter-chip selector for instant theme and language switching.
class ThemeLanguageBar extends StatelessWidget {
  const ThemeLanguageBar({super.key});

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final textTheme = Theme.of(context).textTheme;

    return BlocBuilder<AppSettingsCubit, AppSettingsState>(
      builder: (context, state) {
        final cubit = context.read<AppSettingsCubit>();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(t.settings.themeLabel, style: textTheme.bodySmall),
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: [
                ChoiceChip(
                  label: Text(t.settings.themeSystem),
                  selected: state.themeMode == ThemeMode.system,
                  onSelected: (_) => cubit.setThemeMode(ThemeMode.system),
                ),
                ChoiceChip(
                  label: Text(t.settings.themeLight),
                  selected: state.themeMode == ThemeMode.light,
                  onSelected: (_) => cubit.setThemeMode(ThemeMode.light),
                ),
                ChoiceChip(
                  label: Text(t.settings.themeDark),
                  selected: state.themeMode == ThemeMode.dark,
                  onSelected: (_) => cubit.setThemeMode(ThemeMode.dark),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Text(t.settings.languageLabel, style: textTheme.bodySmall),
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: [
                ChoiceChip(
                  label: Text(t.settings.langId),
                  selected: state.locale == AppLocale.id,
                  onSelected: (_) => cubit.setLocale(AppLocale.id),
                ),
                ChoiceChip(
                  label: Text(t.settings.langEn),
                  selected: state.locale == AppLocale.en,
                  onSelected: (_) => cubit.setLocale(AppLocale.en),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
