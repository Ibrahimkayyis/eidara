import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:eidara/src/core/l10n/strings.g.dart';
import 'package:eidara/src/core/router/app_router.gr.dart';
import 'package:eidara/src/core/theme/app_colors.dart';
import 'package:eidara/src/core/theme/app_spacing.dart';
import 'package:eidara/src/core/theme/app_text_styles.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/experience_level.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/recommended_split.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_goal.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_weekday.dart';
import 'package:eidara/src/modules/training_setup/domain/repositories/training_setup_repository.dart';
import 'package:eidara/src/modules/training_setup/presentation/cubit/weekly_schedule_cubit.dart';
import 'package:eidara/src/modules/training_setup/presentation/cubit/weekly_schedule_state.dart';
import 'package:eidara/src/modules/training_setup/presentation/widgets/custom_frequency_stepper.dart';
import 'package:eidara/src/modules/training_setup/presentation/widgets/recommended_split_card.dart';
import 'package:eidara/src/modules/training_setup/presentation/widgets/training_day_selector.dart';
import 'package:eidara/src/modules/training_setup/presentation/widgets/weekly_preset_selector.dart';
import 'package:eidara/src/shared/widgets/onboarding_top_bar.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

/// Weekly schedule selection screen (`SCR-008`, `F3`, `F5`, `UF-04`).
///
/// Matches `SCR-008 · Weekly Schedule (Light)` and
/// `SCR-008 · Weekly Schedule (Dark)` using design tokens from `DESIGN.md`.
@RoutePage()
class WeeklyScheduleScreen extends StatelessWidget {
  const WeeklyScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final cubit = WeeklyScheduleCubit.fromRepository(
          context.read<TrainingSetupRepository>(),
        );
        unawaited(cubit.loadInitialContext());
        return cubit;
      },
      child: const WeeklyScheduleView(),
    );
  }
}

class WeeklyScheduleView extends StatelessWidget {
  const WeeklyScheduleView({
    super.key,
    this.onBack,
    this.onCompleted,
    this.onSkipped,
  });

  static const int currentStep = 4;
  static const int totalSteps = 5;

  /// Optional navigation overrides for widget tests.
  final VoidCallback? onBack;
  final VoidCallback? onCompleted;
  final VoidCallback? onSkipped;

  void _handleBack(BuildContext context) {
    if (onBack != null) {
      onBack!();
      return;
    }
    final router = context.router;
    if (router.canPop()) {
      unawaited(router.maybePop());
    } else {
      unawaited(router.replace(const ExperienceLevelRoute()));
    }
  }

  void _handleNext(BuildContext context, {required bool skipped}) {
    if (skipped && onSkipped != null) {
      onSkipped!();
      return;
    }
    if (!skipped && onCompleted != null) {
      onCompleted!();
      return;
    }
    unawaited(context.router.push(const ProgramPreviewRoute()));
  }

  String _shortDayLabel(Translations t, TrainingWeekday day) {
    return switch (day) {
      TrainingWeekday.monday => t.onboarding.schedule.dayShort.mon,
      TrainingWeekday.tuesday => t.onboarding.schedule.dayShort.tue,
      TrainingWeekday.wednesday => t.onboarding.schedule.dayShort.wed,
      TrainingWeekday.thursday => t.onboarding.schedule.dayShort.thu,
      TrainingWeekday.friday => t.onboarding.schedule.dayShort.fri,
      TrainingWeekday.saturday => t.onboarding.schedule.dayShort.sat,
      TrainingWeekday.sunday => t.onboarding.schedule.dayShort.sun,
    };
  }

  String _fullDayLabel(Translations t, TrainingWeekday day) {
    return switch (day) {
      TrainingWeekday.monday => t.onboarding.schedule.dayFull.mon,
      TrainingWeekday.tuesday => t.onboarding.schedule.dayFull.tue,
      TrainingWeekday.wednesday => t.onboarding.schedule.dayFull.wed,
      TrainingWeekday.thursday => t.onboarding.schedule.dayFull.thu,
      TrainingWeekday.friday => t.onboarding.schedule.dayFull.fri,
      TrainingWeekday.saturday => t.onboarding.schedule.dayFull.sat,
      TrainingWeekday.sunday => t.onboarding.schedule.dayFull.sun,
    };
  }

  String _splitName(Translations t, RecommendedSplitType splitType) {
    return switch (splitType) {
      RecommendedSplitType.oneDayFullBody =>
        t.onboarding.schedule.splits.oneDayFullBody,
      RecommendedSplitType.twoDayFullBody =>
        t.onboarding.schedule.splits.twoDayFullBody,
      RecommendedSplitType.threeDayFullBody =>
        t.onboarding.schedule.splits.threeDayFullBody,
      RecommendedSplitType.fourDayUpperLower =>
        t.onboarding.schedule.splits.fourDayUpperLower,
      RecommendedSplitType.fiveDayUpperLowerPpl =>
        t.onboarding.schedule.splits.fiveDayUpperLowerPpl,
      RecommendedSplitType.sixDayPpl => t.onboarding.schedule.splits.sixDayPpl,
      RecommendedSplitType.sevenDayPplActiveRecovery =>
        t.onboarding.schedule.splits.sevenDayPplActiveRecovery,
    };
  }

  String _splitDescription(Translations t, RecommendedSplit split) {
    final goal = split.goal;
    final level = split.level;
    if (goal == TrainingGoal.custom) {
      return t.onboarding.schedule.splitDescriptionCustom;
    }
    if (goal != null && level != null) {
      final goalLabel = switch (goal) {
        TrainingGoal.bulking => t.onboarding.schedule.goalLower.bulking,
        TrainingGoal.cutting => t.onboarding.schedule.goalLower.cutting,
        TrainingGoal.custom => '',
      };
      final levelLabel = switch (level) {
        ExperienceLevel.beginner => t.onboarding.schedule.levelLower.beginner,
        ExperienceLevel.intermediate =>
          t.onboarding.schedule.levelLower.intermediate,
        ExperienceLevel.advanced => t.onboarding.schedule.levelLower.advanced,
      };
      return t.onboarding.schedule.splitDescriptionWithContext(
        level: levelLabel,
        goal: goalLabel,
      );
    }
    return t.onboarding.schedule.splitDescriptionFallback;
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    final overlayStyle = SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
      statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
      systemNavigationBarColor: theme.scaffoldBackgroundColor,
      systemNavigationBarIconBrightness: isDark
          ? Brightness.light
          : Brightness.dark,
    );

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: overlayStyle,
      child: BlocConsumer<WeeklyScheduleCubit, WeeklyScheduleState>(
        listenWhen: (previous, current) =>
            previous.isCompleted != current.isCompleted ||
            previous.isSkipped != current.isSkipped,
        listener: (context, state) {
          if (state.isCompleted) {
            context.read<WeeklyScheduleCubit>().resetNavigationFlags();
            _handleNext(context, skipped: false);
          } else if (state.isSkipped) {
            context.read<WeeklyScheduleCubit>().resetNavigationFlags();
            _handleNext(context, skipped: true);
          }
        },
        builder: (context, state) {
          final cubit = context.read<WeeklyScheduleCubit>();
          final isSubmitting = state.isSubmitting;
          final recommendedSplit = cubit.recommendedSplit;
          final primaryLabel = state.goal == TrainingGoal.custom
              ? t.onboarding.continueAction
              : t.onboarding.schedule.generatePlan;

          return Scaffold(
            body: SafeArea(
              child: CustomScrollView(
                slivers: [
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(
                        AppSpacing.xl.w,
                        AppSpacing.sm.h,
                        AppSpacing.xl.w,
                        AppSpacing.lg.h,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Top bar: back button + 5-step bar + Skip
                          OnboardingTopBar(
                            currentStep: currentStep,
                            totalSteps: totalSteps,
                            logoSemanticsLabel: t.splash.logoSemantics,
                            skipLabel: t.onboarding.skip,
                            onBack: isSubmitting
                                ? null
                                : () => _handleBack(context),
                            onSkip: isSubmitting
                                ? null
                                : () => unawaited(cubit.skip()),
                          ),
                          SizedBox(height: AppSpacing.md.h),

                          // Step eyebrow & editorial header
                          Text(
                            t.onboarding.stepWeeklySchedule(
                              current: currentStep,
                              total: totalSteps,
                            ),
                            style: AppTextStyles.captionSm.copyWith(
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.6,
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            t.onboarding.schedule.title,
                            style: AppTextStyles.displayCampaignMobile.copyWith(
                              color: colors.onSurface,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            t.onboarding.schedule.subtitle,
                            style: AppTextStyles.bodyMd.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                          SizedBox(height: AppSpacing.lg.h),

                          // Inline error banner
                          if (state.errorMessage case final message?) ...[
                            _ScheduleErrorBanner(message: message),
                            const SizedBox(height: AppSpacing.md),
                          ],

                          // Quick presets + custom stepper
                          Text(
                            t.onboarding.schedule.quickPresetsLabel,
                            style: AppTextStyles.fieldLabel.copyWith(
                              color: colors.onSurface,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          WeeklyPresetSelector(
                            selectedTarget: state.weeklyTarget,
                            labelBuilder: (days) =>
                                t.onboarding.schedule.presetDays(days: days),
                            enabled: !isSubmitting,
                            onSelect: cubit.selectPreset,
                          ),
                          const SizedBox(height: AppSpacing.md),
                          CustomFrequencyStepper(
                            label: t.onboarding.schedule.customLabel,
                            valueLabel: t.onboarding.schedule.perWeekValue(
                              days: state.weeklyTarget,
                            ),
                            weeklyTarget: state.weeklyTarget,
                            decreaseSemanticsLabel:
                                t.onboarding.schedule.decreaseDaysSemantics,
                            increaseSemanticsLabel:
                                t.onboarding.schedule.increaseDaysSemantics,
                            enabled: !isSubmitting,
                            onDecrement: cubit.decrementTarget,
                            onIncrement: cubit.incrementTarget,
                          ),
                          SizedBox(height: AppSpacing.xl.h),

                          // Training days selector (Mon–Sun)
                          Text(
                            t.onboarding.schedule.trainingDaysLabel(
                              count: state.selectedDays.length,
                            ),
                            style: AppTextStyles.fieldLabel.copyWith(
                              color: colors.onSurface,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          TrainingDaySelector(
                            selectedDays: state.selectedDays,
                            shortLabelBuilder: (day) => _shortDayLabel(t, day),
                            fullLabelBuilder: (day) => _fullDayLabel(t, day),
                            enabled: !isSubmitting,
                            onToggle: cubit.toggleDay,
                          ),
                          SizedBox(height: AppSpacing.xl.h),

                          // Recommended split callout (sharp 0px surface)
                          RecommendedSplitCard(
                            title: t.onboarding.schedule.recommendedSplitPrefix(
                              split: _splitName(t, recommendedSplit.splitType),
                            ),
                            description: _splitDescription(t, recommendedSplit),
                          ),

                          const Spacer(),
                          const SizedBox(height: AppSpacing.lg),

                          // Primary CTA
                          SizedBox(
                            width: double.infinity,
                            child: FilledButton(
                              onPressed: isSubmitting
                                  ? null
                                  : () => unawaited(cubit.submit()),
                              child: isSubmitting
                                  ? Row(
                                      mainAxisSize: MainAxisSize.min,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        SizedBox(
                                          width: AppSpacing.lg,
                                          height: AppSpacing.lg,
                                          child: CircularProgressIndicator(
                                            strokeWidth: AppSpacing.xxs,
                                            color: colors.onPrimary,
                                          ),
                                        ),
                                        const SizedBox(width: AppSpacing.sm),
                                        Flexible(child: Text(t.common.loading)),
                                      ],
                                    )
                                  : Text(primaryLabel),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ScheduleErrorBanner extends StatelessWidget {
  const _ScheduleErrorBanner({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(border: Border.all(color: AppColors.sale)),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(
              Icons.error_outline,
              color: AppColors.sale,
              size: AppSpacing.lg,
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(
                message,
                style: AppTextStyles.captionMd.copyWith(color: AppColors.sale),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
