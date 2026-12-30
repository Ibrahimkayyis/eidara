import 'package:eidara/src/core/l10n/strings.g.dart';
import 'package:eidara/src/core/theme/app_colors.dart';
import 'package:eidara/src/core/theme/app_spacing.dart';
import 'package:eidara/src/core/theme/app_text_styles.dart';
import 'package:eidara/src/core/utils/unit_converter.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/custom_program_draft.dart';
import 'package:eidara/src/modules/training_setup/presentation/widgets/sheet_action_buttons.dart';
import 'package:material_ui/material_ui.dart';

/// Edited metric payload returned by [showExerciseMetricEditorSheet].
final class ExerciseMetricEditResult {
  const ExerciseMetricEditResult({
    required this.sets,
    required this.repRange,
    required this.restSeconds,
    this.loadKg,
  });

  final int sets;
  final String repRange;
  final double? loadKg;
  final int restSeconds;
}

Future<ExerciseMetricEditResult?> showExerciseMetricEditorSheet({
  required BuildContext context,
  required EditableProgramExercise exercise,
}) {
  return showModalBottomSheet<ExerciseMetricEditResult>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    builder: (_) => _ExerciseMetricEditorSheet(exercise: exercise),
  );
}

class _ExerciseMetricEditorSheet extends StatefulWidget {
  const _ExerciseMetricEditorSheet({required this.exercise});

  final EditableProgramExercise exercise;

  @override
  State<_ExerciseMetricEditorSheet> createState() =>
      _ExerciseMetricEditorSheetState();
}

class _ExerciseMetricEditorSheetState
    extends State<_ExerciseMetricEditorSheet> {
  static const List<int> _restPresets = [30, 45, 60, 75, 90, 120, 180];
  static const double _handleWidth = 36;
  static const double _handleHeight = AppSpacing.xs;

  late int _sets;
  late int _restSeconds;
  late final TextEditingController _repsController;
  late final TextEditingController _loadController;

  @override
  void initState() {
    super.initState();
    _sets = widget.exercise.sets;
    _restSeconds = widget.exercise.restSeconds;
    _repsController = TextEditingController(text: widget.exercise.repRange);
    _loadController = TextEditingController(
      text: widget.exercise.loadKg == null
          ? ''
          : UnitConverter.formatNumber(widget.exercise.loadKg!),
    );
  }

  @override
  void dispose() {
    _repsController.dispose();
    _loadController.dispose();
    super.dispose();
  }

  void _apply() {
    final parsedLoad = _loadController.text.trim().isEmpty
        ? null
        : UnitConverter.parseDecimal(_loadController.text);
    Navigator.of(context).pop(
      ExerciseMetricEditResult(
        sets: _sets,
        repRange: _repsController.text.trim().isEmpty
            ? widget.exercise.repRange
            : _repsController.text.trim(),
        loadKg: parsedLoad,
        restSeconds: _restSeconds,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final sheetColor = isDark ? AppColors.darkSurface : AppColors.canvas;
    final pillColor = isDark
        ? AppColors.darkSurfaceElevated
        : AppColors.softCloud;
    final handleColor = isDark ? AppColors.darkHairline : AppColors.hairline;
    final bottomInset =
        MediaQuery.viewInsetsOf(context).bottom +
        MediaQuery.paddingOf(context).bottom;

    return SingleChildScrollView(
      child: Material(
        color: sheetColor,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppRadius.md),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Drag handle
            Padding(
              padding: const EdgeInsets.only(
                top: AppSpacing.md,
                bottom: AppSpacing.sm,
              ),
              child: Center(
                child: Container(
                  width: _handleWidth,
                  height: _handleHeight,
                  decoration: BoxDecoration(
                    color: handleColor,
                    borderRadius: BorderRadius.circular(AppRadius.full),
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.xl,
                AppSpacing.xs,
                AppSpacing.xl,
                AppSpacing.lg + bottomInset,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    t.onboarding.builder.editExerciseTitle,
                    style: AppTextStyles.captionSm.copyWith(
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.5,
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xxs),
                  Text(
                    widget.exercise.name,
                    style: AppTextStyles.cardTitle.copyWith(
                      fontWeight: FontWeight.w700,
                      color: colors.onSurface,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),

                  // Sets stepper
                  Text(
                    t.onboarding.builder.setsLabel,
                    style: AppTextStyles.fieldLabel.copyWith(
                      color: colors.onSurface,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                      vertical: AppSpacing.xs,
                    ),
                    decoration: BoxDecoration(
                      color: pillColor,
                      borderRadius: BorderRadius.circular(AppRadius.md),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          onPressed: _sets > 1
                              ? () => setState(() => _sets -= 1)
                              : null,
                          icon: const Icon(Icons.remove),
                        ),
                        Text(
                          '$_sets',
                          style: AppTextStyles.headingLg.copyWith(
                            color: colors.onSurface,
                          ),
                        ),
                        IconButton(
                          onPressed: _sets < 10
                              ? () => setState(() => _sets += 1)
                              : null,
                          icon: const Icon(Icons.add),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),

                  // Reps input
                  Text(
                    t.onboarding.builder.repsLabel,
                    style: AppTextStyles.fieldLabel.copyWith(
                      color: colors.onSurface,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  TextField(
                    controller: _repsController,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(fillColor: pillColor),
                  ),
                  const SizedBox(height: AppSpacing.md),

                  // Starting load input
                  Text(
                    t.onboarding.builder.loadKgLabel,
                    style: AppTextStyles.fieldLabel.copyWith(
                      color: colors.onSurface,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  TextField(
                    controller: _loadController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: InputDecoration(
                      fillColor: pillColor,
                      hintText: t.onboarding.builder.loadOptionalHint,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),

                  // Rest duration chips
                  Text(
                    t.onboarding.builder.restLabel,
                    style: AppTextStyles.fieldLabel.copyWith(
                      color: colors.onSurface,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.sm,
                    children: [
                      for (final preset in _restPresets)
                        ChoiceChip(
                          label: Text('${preset}s'),
                          selected: _restSeconds == preset,
                          onSelected: (_) =>
                              setState(() => _restSeconds = preset),
                        ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xl),

                  SheetActionButtons(
                    cancelLabel: t.onboarding.builder.cancelAction,
                    confirmLabel: t.onboarding.builder.applyChanges,
                    onCancel: () => Navigator.of(context).pop(),
                    onConfirm: _apply,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
