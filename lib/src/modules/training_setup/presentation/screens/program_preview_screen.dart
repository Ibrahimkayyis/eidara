import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:eidara/src/core/l10n/strings.g.dart';
import 'package:eidara/src/core/router/app_router.gr.dart';
import 'package:eidara/src/core/theme/app_colors.dart';
import 'package:eidara/src/core/theme/app_spacing.dart';
import 'package:eidara/src/core/theme/app_text_styles.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/experience_level.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/recommended_program.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_goal.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_weekday.dart';
import 'package:eidara/src/modules/training_setup/domain/repositories/training_setup_repository.dart';
import 'package:eidara/src/modules/training_setup/presentation/cubit/program_preview_cubit.dart';
import 'package:eidara/src/modules/training_setup/presentation/cubit/program_preview_state.dart';
import 'package:eidara/src/modules/training_setup/presentation/widgets/program_metadata_chips.dart';
import 'package:eidara/src/modules/training_setup/presentation/widgets/program_session_row.dart';
import 'package:eidara/src/modules/training_setup/presentation/widgets/session_preview_bottom_sheet.dart';
import 'package:eidara/src/shared/widgets/onboarding_top_bar.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

/// Recommended program preview screen (`SCR-009`, `F5`, `UF-05`).
///
/// Matches `SCR-009 · Program Preview (Light)` and
/// `SCR-009 · Program Preview (Dark)` using design tokens from `DESIGN.md`.
@RoutePage()
class ProgramPreviewScreen extends StatelessWidget {
  const ProgramPreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final cubit = ProgramPreviewCubit.fromRepository(
          context.read<TrainingSetupRepository>(),
        );
        unawaited(cubit.loadPreview());
        return cubit;
      },
      child: const ProgramPreviewView(),
    );
  }
}

class ProgramPreviewView extends StatelessWidget {
  const ProgramPreviewView({
    super.key,
    this.onBack,
    this.onStarted,
    this.onCustomize,
    this.onSkipped,
  });

  static const int currentStep = 5;
  static const int totalSteps = 5;

  /// Optional navigation overrides for widget tests.
  final VoidCallback? onBack;
  final VoidCallback? onStarted;
  final VoidCallback? onCustomize;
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
      unawaited(router.replace(const WeeklyScheduleRoute()));
    }
  }

  void _handleOutcome(
    BuildContext context, {
    required ProgramPreviewOutcome outcome,
    required int sessionIndex,
  }) {
    switch (outcome) {
      case ProgramPreviewOutcome.started:
        if (onStarted != null) {
          onStarted!();
          return;
        }
        unawaited(context.router.replaceAll([const WelcomeRoute()]));
      case ProgramPreviewOutcome.customize:
        if (onCustomize != null) {
          onCustomize!();
          return;
        }
        unawaited(
          context.router.push(
            ProgramBuilderRoute(initialSessionIndex: sessionIndex),
          ),
        );
      case ProgramPreviewOutcome.skipped:
        if (onSkipped != null) {
          onSkipped!();
          return;
        }
        unawaited(context.router.replaceAll([const WelcomeRoute()]));
    }
  }

  Future<void> _openSessionSheet(
    BuildContext context, {
    required int index,
    required ProgramSessionPreview session,
    required String sessionLabel,
    required String focusTitle,
  }) async {
    final t = Translations.of(context);
    final cubit = context.read<ProgramPreviewCubit>();
    final shouldCustomize = await showSessionPreviewBottomSheet(
      context: context,
      sessionLabel: sessionLabel,
      focusTitle: focusTitle,
      session: session,
      onGuideTap: (exercise) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(
                t.onboarding.preview.guideComingSoon(name: exercise.name),
              ),
            ),
          );
      },
    );

    if (shouldCustomize == true && context.mounted) {
      await cubit.customizePlan(sessionIndex: index);
    }
  }

  String _dayAbbrev(Translations t, TrainingWeekday day) {
    return switch (day) {
      TrainingWeekday.monday => t.onboarding.preview.dayAbbrev.mon,
      TrainingWeekday.tuesday => t.onboarding.preview.dayAbbrev.tue,
      TrainingWeekday.wednesday => t.onboarding.preview.dayAbbrev.wed,
      TrainingWeekday.thursday => t.onboarding.preview.dayAbbrev.thu,
      TrainingWeekday.friday => t.onboarding.preview.dayAbbrev.fri,
      TrainingWeekday.saturday => t.onboarding.preview.dayAbbrev.sat,
      TrainingWeekday.sunday => t.onboarding.preview.dayAbbrev.sun,
    };
  }

  String _goalLabel(Translations t, TrainingGoal goal) {
    return switch (goal) {
      TrainingGoal.bulking => t.onboarding.preview.goalChip.bulking,
      TrainingGoal.cutting => t.onboarding.preview.goalChip.cutting,
      TrainingGoal.custom => t.onboarding.preview.goalChip.custom,
    };
  }

  String _levelLabel(Translations t, ExperienceLevel level) {
    return switch (level) {
      ExperienceLevel.beginner => t.onboarding.preview.levelChip.beginner,
      ExperienceLevel.intermediate =>
        t.onboarding.preview.levelChip.intermediate,
      ExperienceLevel.advanced => t.onboarding.preview.levelChip.advanced,
    };
  }

  String _programTitle(Translations t, ProgramTitleKey key) {
    return switch (key) {
      ProgramTitleKey.fullBodyFoundation =>
        t.onboarding.preview.titles.fullBodyFoundation,
      ProgramTitleKey.fullBodyEssentials =>
        t.onboarding.preview.titles.fullBodyEssentials,
      ProgramTitleKey.fullBodyConditioning =>
        t.onboarding.preview.titles.fullBodyConditioning,
      ProgramTitleKey.upperLowerStrength =>
        t.onboarding.preview.titles.upperLowerStrength,
      ProgramTitleKey.upperLowerCut =>
        t.onboarding.preview.titles.upperLowerCut,
      ProgramTitleKey.hybridPplSplit =>
        t.onboarding.preview.titles.hybridPplSplit,
      ProgramTitleKey.pushPullLegs => t.onboarding.preview.titles.pushPullLegs,
      ProgramTitleKey.pplActiveRecovery =>
        t.onboarding.preview.titles.pplActiveRecovery,
    };
  }

  String _sessionFocusTitle(Translations t, SessionFocusKey key) {
    return switch (key) {
      SessionFocusKey.fullBodySquatPush =>
        t.onboarding.preview.sessionFocus.fullBodySquatPush,
      SessionFocusKey.fullBodyHingeOverhead =>
        t.onboarding.preview.sessionFocus.fullBodyHingeOverhead,
      SessionFocusKey.fullBodyLegsIncline =>
        t.onboarding.preview.sessionFocus.fullBodyLegsIncline,
      SessionFocusKey.upperStrength =>
        t.onboarding.preview.sessionFocus.upperStrength,
      SessionFocusKey.lowerStrength =>
        t.onboarding.preview.sessionFocus.lowerStrength,
      SessionFocusKey.upperHypertrophy =>
        t.onboarding.preview.sessionFocus.upperHypertrophy,
      SessionFocusKey.lowerHypertrophy =>
        t.onboarding.preview.sessionFocus.lowerHypertrophy,
      SessionFocusKey.pushFocus => t.onboarding.preview.sessionFocus.pushFocus,
      SessionFocusKey.pullFocus => t.onboarding.preview.sessionFocus.pullFocus,
      SessionFocusKey.legsFocus => t.onboarding.preview.sessionFocus.legsFocus,
      SessionFocusKey.activeRecovery =>
        t.onboarding.preview.sessionFocus.activeRecovery,
    };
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
      child: BlocConsumer<ProgramPreviewCubit, ProgramPreviewState>(
        listenWhen: (previous, current) =>
            previous.outcome != current.outcome && current.outcome != null,
        listener: (context, state) {
          final outcome = state.outcome;
          if (outcome == null) return;
          final sessionIndex = state.customizeSessionIndex;
          context.read<ProgramPreviewCubit>().resetNavigationFlags();
          _handleOutcome(context, outcome: outcome, sessionIndex: sessionIndex);
        },
        builder: (context, state) {
          final cubit = context.read<ProgramPreviewCubit>();
          final program = state.program;
          final isSubmitting = state.isSubmitting;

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
                          // Top bar: back button + 5-step bar (complete) + Skip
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

                          // Step eyebrow & editorial campaign title
                          Text(
                            t.onboarding.stepRecommendedProgram(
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
                            _programTitle(t, program.titleKey),
                            style: AppTextStyles.displayCampaignMobile.copyWith(
                              color: colors.onSurface,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.md),

                          // Goal / level / weekly frequency chips
                          ProgramMetadataChips(
                            goalLabel: _goalLabel(t, program.goal),
                            levelLabel: _levelLabel(t, program.level),
                            frequencyLabel: t.onboarding.preview
                                .daysPerWeekChip(days: program.weeklyTarget),
                          ),
                          SizedBox(height: AppSpacing.lg.h),

                          // Inline error banner
                          if (state.errorMessage case final message?) ...[
                            _PreviewErrorBanner(message: message),
                            const SizedBox(height: AppSpacing.md),
                          ],

                          // Session disclosure rows (tap opens Bottom Sheet)
                          for (var i = 0; i < program.sessions.length; i++)
                            Builder(
                              builder: (rowContext) {
                                final session = program.sessions[i];
                                final sessionLabel = t.onboarding.preview
                                    .sessionLabel(
                                      day: _dayAbbrev(t, session.weekday),
                                      letter: session.sessionLetter,
                                    );
                                final focusTitle = _sessionFocusTitle(
                                  t,
                                  session.focusKey,
                                );

                                return ProgramSessionRow(
                                  sessionLabel: sessionLabel,
                                  sessionMeta: t.onboarding.preview.sessionMeta(
                                    count: session.exercises.length,
                                    restSeconds: session.restSeconds,
                                  ),
                                  focusTitle: focusTitle,
                                  exercises: session.exercises,
                                  moreExercisesLabelBuilder: (count) => t
                                      .onboarding
                                      .preview
                                      .moreExercises(count: count),
                                  showTopDivider: i == 0,
                                  enabled: !isSubmitting,
                                  onTap: () => unawaited(
                                    _openSessionSheet(
                                      rowContext,
                                      index: i,
                                      session: session,
                                      sessionLabel: sessionLabel,
                                      focusTitle: focusTitle,
                                    ),
                                  ),
                                );
                              },
                            ),

                          const SizedBox(height: AppSpacing.lg),

                          // Medical disclaimer (UF-05)
                          Text(
                            t.onboarding.preview.disclaimer,
                            style: AppTextStyles.captionSm.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),

                          const Spacer(),
                          const SizedBox(height: AppSpacing.xl),

                          // Primary CTA: Start This Program
                          SizedBox(
                            width: double.infinity,
                            child: FilledButton(
                              onPressed: isSubmitting
                                  ? null
                                  : () => unawaited(cubit.startProgram()),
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
                                  : Text(t.onboarding.preview.startProgram),
                            ),
                          ),
                          const SizedBox(height: AppSpacing.md),

                          // Secondary CTA: Customize This Plan
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: isSubmitting
                                  ? null
                                  : () => unawaited(cubit.customizePlan()),
                              child: Text(t.onboarding.preview.customizePlan),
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

class _PreviewErrorBanner extends StatelessWidget {
  const _PreviewErrorBanner({required this.message});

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
