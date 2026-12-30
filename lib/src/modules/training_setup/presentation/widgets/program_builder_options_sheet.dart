import 'package:eidara/src/core/l10n/strings.g.dart';
import 'package:eidara/src/core/theme/app_colors.dart';
import 'package:eidara/src/core/theme/app_spacing.dart';
import 'package:eidara/src/core/theme/app_text_styles.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_weekday.dart';
import 'package:eidara/src/modules/training_setup/presentation/widgets/sheet_action_buttons.dart';
import 'package:material_ui/material_ui.dart';

/// Actions available from the `...` options bottom sheet on
/// `SCR-013 · Program Builder`.
enum ProgramBuilderOptionAction {
  renameSession,
  duplicateSession,
  recalculateLoads,
  resetDefaults,
  deleteSession,
  discardChanges,
}

/// Edited session metadata returned by [showRenameSessionSheet].
final class RenameSessionResult {
  const RenameSessionResult({required this.title, required this.weekday});

  final String title;
  final TrainingWeekday weekday;
}

/// Displays the Session & Program Options bottom sheet matching
/// `Bottom Sheet Light_Session_Program_Options.png` and `_dark.png`.
Future<ProgramBuilderOptionAction?> showProgramBuilderOptionsSheet({
  required BuildContext context,
  required String dayTabLabel,
  required String sessionTitle,
  required bool canDuplicate,
  required bool canDelete,
}) {
  return showModalBottomSheet<ProgramBuilderOptionAction>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    builder: (_) => ProgramBuilderOptionsSheet(
      dayTabLabel: dayTabLabel,
      sessionTitle: sessionTitle,
      canDuplicate: canDuplicate,
      canDelete: canDelete,
    ),
  );
}

class ProgramBuilderOptionsSheet extends StatelessWidget {
  const ProgramBuilderOptionsSheet({
    required this.dayTabLabel,
    required this.sessionTitle,
    required this.canDuplicate,
    required this.canDelete,
    super.key,
  });

  static const double _handleWidth = 36;
  static const double _handleHeight = AppSpacing.xs;
  static const double _closeTouchTarget = 44;
  static const double _closeCircleSize = 32;
  static const double _maxHeightFraction = 0.88;

  final String dayTabLabel;
  final String sessionTitle;
  final bool canDuplicate;
  final bool canDelete;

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
    final dividerColor = isDark
        ? AppColors.darkSurfaceElevated
        : AppColors.hairlineSoft;
    final handleColor = isDark ? AppColors.darkHairline : AppColors.hairline;
    final destructiveColor = isDark ? AppColors.saleBright : AppColors.sale;
    final estColor = isDark ? AppColors.successBright : AppColors.success;
    final bottomPadding = MediaQuery.paddingOf(context).bottom;
    final maxHeight = MediaQuery.sizeOf(context).height * _maxHeightFraction;

    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: maxHeight),
      child: Material(
        color: sheetColor,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppRadius.md),
        ),
        clipBehavior: Clip.antiAlias,
        child: SingleChildScrollView(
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

              // Header
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.xl,
                  AppSpacing.xs,
                  AppSpacing.lg,
                  AppSpacing.md,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            t.onboarding.builder.optionsEyebrow,
                            style: AppTextStyles.captionSm.copyWith(
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.4,
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xxs),
                          Text(
                            t.onboarding.builder.optionsSessionHeader(
                              dayTab: dayTabLabel,
                              title: sessionTitle,
                            ),
                            style: AppTextStyles.cardTitle.copyWith(
                              fontWeight: FontWeight.w700,
                              color: colors.onSurface,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Semantics(
                      button: true,
                      label: t.onboarding.builder.closeOptionsSemantics,
                      child: ExcludeSemantics(
                        child: InkWell(
                          customBorder: const CircleBorder(),
                          onTap: () => Navigator.of(context).pop(),
                          child: SizedBox(
                            width: _closeTouchTarget,
                            height: _closeTouchTarget,
                            child: Center(
                              child: Container(
                                width: _closeCircleSize,
                                height: _closeCircleSize,
                                decoration: BoxDecoration(
                                  color: pillColor,
                                  shape: BoxShape.circle,
                                ),
                                alignment: Alignment.center,
                                child: Icon(
                                  Icons.close,
                                  size: AppSpacing.lg,
                                  color: colors.onSurface,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Divider(color: dividerColor, height: 1, thickness: 1),

              _OptionRow(
                title: t.onboarding.builder.renameSessionTitle,
                subtitle: t.onboarding.builder.renameSessionSubtitle,
                trailing: Icon(
                  Icons.chevron_right,
                  size: AppSpacing.lg,
                  color: colors.onSurfaceVariant,
                ),
                onTap: () =>
                    Navigator.of(context)
                        .pop(ProgramBuilderOptionAction.renameSession),
              ),
              _InsetDivider(color: dividerColor),

              _OptionRow(
                title: t.onboarding.builder.duplicateSessionTitle,
                subtitle: t.onboarding.builder.duplicateSessionSubtitle,
                enabled: canDuplicate,
                trailing: Icon(
                  Icons.chevron_right,
                  size: AppSpacing.lg,
                  color: colors.onSurfaceVariant,
                ),
                onTap: () =>
                    Navigator.of(context)
                        .pop(ProgramBuilderOptionAction.duplicateSession),
              ),
              _InsetDivider(color: dividerColor),

              _OptionRow(
                title: t.onboarding.builder.recalculateLoadsTitle,
                subtitle: t.onboarding.builder.recalculateLoadsSubtitle,
                trailing: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm,
                    vertical: AppSpacing.xxs,
                  ),
                  decoration: BoxDecoration(
                    color: pillColor,
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                  ),
                  child: Text(
                    t.onboarding.builder.estBadge,
                    style: AppTextStyles.utilityXs.copyWith(
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.4,
                      color: estColor,
                    ),
                  ),
                ),
                onTap: () =>
                    Navigator.of(context)
                        .pop(ProgramBuilderOptionAction.recalculateLoads),
              ),
              _InsetDivider(color: dividerColor),

              _OptionRow(
                title: t.onboarding.builder.resetDefaultsTitle,
                subtitle: t.onboarding.builder.resetDefaultsSubtitle,
                trailing: Icon(
                  Icons.replay,
                  size: AppSpacing.lg,
                  color: colors.onSurfaceVariant,
                ),
                onTap: () =>
                    Navigator.of(context)
                        .pop(ProgramBuilderOptionAction.resetDefaults),
              ),
              _InsetDivider(color: dividerColor),

              _OptionRow(
                title: t.onboarding.builder.deleteSessionTitle(
                  dayTab: dayTabLabel,
                ),
                subtitle: t.onboarding.builder.deleteSessionSubtitle,
                titleColor: destructiveColor,
                enabled: canDelete,
                trailing: Icon(
                  Icons.close,
                  size: AppSpacing.lg,
                  color: destructiveColor,
                ),
                onTap: () =>
                    Navigator.of(context)
                        .pop(ProgramBuilderOptionAction.deleteSession),
              ),
              _InsetDivider(color: dividerColor),

              _OptionRow(
                title: t.onboarding.builder.discardChangesTitle,
                subtitle: t.onboarding.builder.discardChangesSubtitle,
                titleColor: destructiveColor,
                trailing: Icon(
                  Icons.chevron_right,
                  size: AppSpacing.lg,
                  color: destructiveColor,
                ),
                onTap: () =>
                    Navigator.of(context)
                        .pop(ProgramBuilderOptionAction.discardChanges),
              ),

              // Cancel pill button
              Padding(
                padding: EdgeInsets.fromLTRB(
                  AppSpacing.xl,
                  AppSpacing.lg,
                  AppSpacing.xl,
                  AppSpacing.lg + bottomPadding,
                ),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: pillColor,
                      foregroundColor: colors.onSurface,
                    ),
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text(t.onboarding.builder.cancelAction),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OptionRow extends StatelessWidget {
  const _OptionRow({
    required this.title,
    required this.subtitle,
    required this.trailing,
    required this.onTap,
    this.titleColor,
    this.enabled = true,
  });

  static const double _disabledOpacity = 0.45;

  final String title;
  final String subtitle;
  final Widget trailing;
  final VoidCallback onTap;
  final Color? titleColor;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Semantics(
      button: true,
      enabled: enabled,
      child: Opacity(
        opacity: enabled ? 1 : _disabledOpacity,
        child: InkWell(
          onTap: enabled ? onTap : null,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.xl,
              vertical: AppSpacing.md,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: AppTextStyles.bodyStrong.copyWith(
                          fontWeight: FontWeight.w600,
                          color: titleColor ?? colors.onSurface,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xxs),
                      Text(
                        subtitle,
                        style: AppTextStyles.captionSm.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                trailing,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _InsetDivider extends StatelessWidget {
  const _InsetDivider({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
      child: Divider(color: color, height: 1, thickness: 1),
    );
  }
}

/// Modal bottom sheet allowing the user to rename a session and reassign its
/// training day (`Mon`–`Sun`).
Future<RenameSessionResult?> showRenameSessionSheet({
  required BuildContext context,
  required String initialTitle,
  required TrainingWeekday initialWeekday,
}) {
  return showModalBottomSheet<RenameSessionResult>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    builder: (_) => _RenameSessionSheet(
      initialTitle: initialTitle,
      initialWeekday: initialWeekday,
    ),
  );
}

class _RenameSessionSheet extends StatefulWidget {
  const _RenameSessionSheet({
    required this.initialTitle,
    required this.initialWeekday,
  });

  final String initialTitle;
  final TrainingWeekday initialWeekday;

  @override
  State<_RenameSessionSheet> createState() => _RenameSessionSheetState();
}

class _RenameSessionSheetState extends State<_RenameSessionSheet> {
  late final TextEditingController _titleController;
  late TrainingWeekday _weekday;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.initialTitle);
    _weekday = widget.initialWeekday;
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  String _dayShort(Translations t, TrainingWeekday day) {
    return switch (day) {
      TrainingWeekday.monday => t.onboarding.builder.dayShortTitle.mon,
      TrainingWeekday.tuesday => t.onboarding.builder.dayShortTitle.tue,
      TrainingWeekday.wednesday => t.onboarding.builder.dayShortTitle.wed,
      TrainingWeekday.thursday => t.onboarding.builder.dayShortTitle.thu,
      TrainingWeekday.friday => t.onboarding.builder.dayShortTitle.fri,
      TrainingWeekday.saturday => t.onboarding.builder.dayShortTitle.sat,
      TrainingWeekday.sunday => t.onboarding.builder.dayShortTitle.sun,
    };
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
                  width: ProgramBuilderOptionsSheet._handleWidth,
                  height: ProgramBuilderOptionsSheet._handleHeight,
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
                    t.onboarding.builder.renameSessionTitle,
                    style: AppTextStyles.cardTitle.copyWith(
                      fontWeight: FontWeight.w700,
                      color: colors.onSurface,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Text(
                    t.onboarding.builder.sessionTitleLabel,
                    style: AppTextStyles.fieldLabel.copyWith(
                      color: colors.onSurface,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  TextField(
                    controller: _titleController,
                    textInputAction: TextInputAction.done,
                    decoration: InputDecoration(fillColor: pillColor),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    t.onboarding.builder.assignedDayLabel,
                    style: AppTextStyles.fieldLabel.copyWith(
                      color: colors.onSurface,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.sm,
                    children: [
                      for (final day in TrainingWeekday.values)
                        ChoiceChip(
                          label: Text(_dayShort(t, day)),
                          selected: _weekday == day,
                          onSelected: (_) => setState(() => _weekday = day),
                        ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  SheetActionButtons(
                    cancelLabel: t.onboarding.builder.cancelAction,
                    confirmLabel: t.onboarding.builder.applyChanges,
                    onCancel: () => Navigator.of(context).pop(),
                    onConfirm: () => Navigator.of(context).pop(
                      RenameSessionResult(
                        title: _titleController.text.trim(),
                        weekday: _weekday,
                      ),
                    ),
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
