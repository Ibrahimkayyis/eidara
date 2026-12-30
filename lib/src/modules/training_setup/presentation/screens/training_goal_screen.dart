import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:eidara/src/core/l10n/strings.g.dart';
import 'package:eidara/src/core/router/app_router.gr.dart';
import 'package:eidara/src/core/theme/app_colors.dart';
import 'package:eidara/src/core/theme/app_spacing.dart';
import 'package:eidara/src/core/theme/app_text_styles.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_goal.dart';
import 'package:eidara/src/modules/training_setup/domain/repositories/training_setup_repository.dart';
import 'package:eidara/src/modules/training_setup/presentation/cubit/training_goal_cubit.dart';
import 'package:eidara/src/modules/training_setup/presentation/cubit/training_goal_state.dart';
import 'package:eidara/src/modules/training_setup/presentation/widgets/training_goal_card.dart';
import 'package:eidara/src/shared/widgets/onboarding_top_bar.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

/// Training goal selection screen (`SCR-006`, `F3`, `UF-04`).
///
/// Matches `SCR-006 · Goal (Light)` and `SCR-006 · Goal (Dark)` using
/// design tokens from `DESIGN.md`.
@RoutePage()
class TrainingGoalScreen extends StatelessWidget {
  const TrainingGoalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TrainingGoalCubit.fromRepository(
        context.read<TrainingSetupRepository>(),
      ),
      child: const TrainingGoalView(),
    );
  }
}

class TrainingGoalView extends StatelessWidget {
  const TrainingGoalView({
    super.key,
    this.onBack,
    this.onCompleted,
    this.onSkipped,
  });

  static const int currentStep = 2;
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
      unawaited(router.replace(const OnboardingProfileRoute()));
    }
  }

  void _handleNext(
    BuildContext context, {
    required bool skipped,
    TrainingGoal? selectedGoal,
  }) {
    if (skipped && onSkipped != null) {
      onSkipped!();
      return;
    }
    if (!skipped && onCompleted != null) {
      onCompleted!();
      return;
    }
    if (!skipped && selectedGoal == TrainingGoal.custom) {
      unawaited(context.router.push(const WeeklyScheduleRoute()));
      return;
    }
    unawaited(context.router.push(const ExperienceLevelRoute()));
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
      child: BlocConsumer<TrainingGoalCubit, TrainingGoalState>(
        listenWhen: (previous, current) =>
            previous.isCompleted != current.isCompleted ||
            previous.isSkipped != current.isSkipped,
        listener: (context, state) {
          if (state.isCompleted) {
            final selectedGoal = state.selectedGoal;
            context.read<TrainingGoalCubit>().resetNavigationFlags();
            _handleNext(context, skipped: false, selectedGoal: selectedGoal);
          } else if (state.isSkipped) {
            context.read<TrainingGoalCubit>().resetNavigationFlags();
            _handleNext(context, skipped: true);
          }
        },
        builder: (context, state) {
          final cubit = context.read<TrainingGoalCubit>();
          final isSubmitting = state.isSubmitting;
          final canContinue = !isSubmitting && state.selectedGoal != null;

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
                            t.onboarding.stepTrainingDirection(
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
                            t.onboarding.goal.title,
                            style: AppTextStyles.displayCampaignMobile.copyWith(
                              color: colors.onSurface,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            t.onboarding.goal.subtitle,
                            style: AppTextStyles.bodyMd.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                          SizedBox(height: AppSpacing.lg.h),

                          // Inline error banner
                          if (state.errorMessage case final message?) ...[
                            _GoalErrorBanner(message: message),
                            const SizedBox(height: AppSpacing.md),
                          ],

                          // 3 goal selection cards
                          TrainingGoalCard(
                            title: t.onboarding.goal.bulkingTitle,
                            description: t.onboarding.goal.bulkingDescription,
                            tag: t.onboarding.goal.bulkingTag,
                            isSelected:
                                state.selectedGoal == TrainingGoal.bulking,
                            enabled: !isSubmitting,
                            onTap: () => cubit.selectGoal(TrainingGoal.bulking),
                          ),
                          const SizedBox(height: AppSpacing.md),
                          TrainingGoalCard(
                            title: t.onboarding.goal.cuttingTitle,
                            description: t.onboarding.goal.cuttingDescription,
                            tag: t.onboarding.goal.cuttingTag,
                            isSelected:
                                state.selectedGoal == TrainingGoal.cutting,
                            enabled: !isSubmitting,
                            onTap: () => cubit.selectGoal(TrainingGoal.cutting),
                          ),
                          const SizedBox(height: AppSpacing.md),
                          TrainingGoalCard(
                            title: t.onboarding.goal.customTitle,
                            description: t.onboarding.goal.customDescription,
                            tag: t.onboarding.goal.customTag,
                            isSelected:
                                state.selectedGoal == TrainingGoal.custom,
                            enabled: !isSubmitting,
                            onTap: () => cubit.selectGoal(TrainingGoal.custom),
                          ),

                          const Spacer(),
                          const SizedBox(height: AppSpacing.lg),

                          // Primary CTA (disabled until a goal is selected)
                          SizedBox(
                            width: double.infinity,
                            child: FilledButton(
                              onPressed: canContinue
                                  ? () => unawaited(cubit.submit())
                                  : null,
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
                                  : Text(t.onboarding.continueAction),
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

class _GoalErrorBanner extends StatelessWidget {
  const _GoalErrorBanner({required this.message});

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
