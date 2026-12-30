import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:eidara/src/core/l10n/strings.g.dart';
import 'package:eidara/src/core/router/app_router.gr.dart';
import 'package:eidara/src/core/theme/app_colors.dart';
import 'package:eidara/src/core/theme/app_spacing.dart';
import 'package:eidara/src/core/theme/app_text_styles.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/experience_level.dart';
import 'package:eidara/src/modules/training_setup/domain/repositories/training_setup_repository.dart';
import 'package:eidara/src/modules/training_setup/presentation/cubit/experience_level_cubit.dart';
import 'package:eidara/src/modules/training_setup/presentation/cubit/experience_level_state.dart';
import 'package:eidara/src/modules/training_setup/presentation/widgets/experience_level_card.dart';
import 'package:eidara/src/shared/widgets/onboarding_top_bar.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

/// Experience level selection screen (`SCR-007`, `F3`, `F5`, `UF-04`).
///
/// Matches `SCR-007 · Experience Level (Light)` and
/// `SCR-007 · Experience Level (Dark)` using design tokens from `DESIGN.md`.
@RoutePage()
class ExperienceLevelScreen extends StatelessWidget {
  const ExperienceLevelScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ExperienceLevelCubit.fromRepository(
        context.read<TrainingSetupRepository>(),
      ),
      child: const ExperienceLevelView(),
    );
  }
}

class ExperienceLevelView extends StatelessWidget {
  const ExperienceLevelView({
    super.key,
    this.onBack,
    this.onCompleted,
    this.onSkipped,
  });

  static const int currentStep = 3;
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
      unawaited(router.replace(const TrainingGoalRoute()));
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
    unawaited(context.router.push(const WeeklyScheduleRoute()));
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
      child: BlocConsumer<ExperienceLevelCubit, ExperienceLevelState>(
        listenWhen: (previous, current) =>
            previous.isCompleted != current.isCompleted ||
            previous.isSkipped != current.isSkipped,
        listener: (context, state) {
          if (state.isCompleted) {
            context.read<ExperienceLevelCubit>().resetNavigationFlags();
            _handleNext(context, skipped: false);
          } else if (state.isSkipped) {
            context.read<ExperienceLevelCubit>().resetNavigationFlags();
            _handleNext(context, skipped: true);
          }
        },
        builder: (context, state) {
          final cubit = context.read<ExperienceLevelCubit>();
          final isSubmitting = state.isSubmitting;
          final canContinue = !isSubmitting && state.selectedLevel != null;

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
                            t.onboarding.stepExperienceLevel(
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
                            t.onboarding.level.title,
                            style: AppTextStyles.displayCampaignMobile.copyWith(
                              color: colors.onSurface,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            t.onboarding.level.subtitle,
                            style: AppTextStyles.bodyMd.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                          SizedBox(height: AppSpacing.lg.h),

                          // Inline error banner
                          if (state.errorMessage case final message?) ...[
                            _LevelErrorBanner(message: message),
                            const SizedBox(height: AppSpacing.md),
                          ],

                          // 3 experience level cards
                          ExperienceLevelCard(
                            title: t.onboarding.level.beginnerTitle,
                            durationSubtitle:
                                t.onboarding.level.beginnerDuration,
                            description: t.onboarding.level.beginnerDescription,
                            isSelected:
                                state.selectedLevel == ExperienceLevel.beginner,
                            enabled: !isSubmitting,
                            onTap: () =>
                                cubit.selectLevel(ExperienceLevel.beginner),
                          ),
                          const SizedBox(height: AppSpacing.md),
                          ExperienceLevelCard(
                            title: t.onboarding.level.intermediateTitle,
                            durationSubtitle:
                                t.onboarding.level.intermediateDuration,
                            description:
                                t.onboarding.level.intermediateDescription,
                            isSelected:
                                state.selectedLevel ==
                                ExperienceLevel.intermediate,
                            enabled: !isSubmitting,
                            onTap: () =>
                                cubit.selectLevel(ExperienceLevel.intermediate),
                          ),
                          const SizedBox(height: AppSpacing.md),
                          ExperienceLevelCard(
                            title: t.onboarding.level.advancedTitle,
                            durationSubtitle:
                                t.onboarding.level.advancedDuration,
                            description: t.onboarding.level.advancedDescription,
                            isSelected:
                                state.selectedLevel == ExperienceLevel.advanced,
                            enabled: !isSubmitting,
                            onTap: () =>
                                cubit.selectLevel(ExperienceLevel.advanced),
                          ),

                          const Spacer(),
                          const SizedBox(height: AppSpacing.lg),

                          // Primary CTA (disabled until a level is selected)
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

class _LevelErrorBanner extends StatelessWidget {
  const _LevelErrorBanner({required this.message});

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
