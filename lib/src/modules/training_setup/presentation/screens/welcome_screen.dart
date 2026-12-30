import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:eidara/gen/assets.gen.dart';
import 'package:eidara/src/core/l10n/strings.g.dart';
import 'package:eidara/src/core/router/app_router.gr.dart';
import 'package:eidara/src/core/theme/app_colors.dart';
import 'package:eidara/src/core/theme/app_spacing.dart';
import 'package:eidara/src/core/theme/app_text_styles.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_goal.dart';
import 'package:eidara/src/modules/training_setup/domain/repositories/training_setup_repository.dart';
import 'package:eidara/src/modules/training_setup/presentation/cubit/welcome_cubit.dart';
import 'package:eidara/src/modules/training_setup/presentation/cubit/welcome_state.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

/// Welcome confirmation screen (`SCR-009b`, `UF-05`, `UF-06`).
///
/// Matches `SCR-009b · Welcome to Eidara (Light)` and
/// `SCR-009b · Welcome to Eidara (Dark)` using design tokens from `DESIGN.md`.
@RoutePage()
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final cubit = WelcomeCubit.fromRepository(
          context.read<TrainingSetupRepository>(),
        );
        unawaited(cubit.loadSummary());
        return cubit;
      },
      child: const WelcomeView(),
    );
  }
}

class WelcomeView extends StatelessWidget {
  const WelcomeView({super.key, this.onGoToDashboard});

  /// Exact logo proportions extracted from
  /// `SCR-009b · Welcome to Eidara (Light/Dark).svg`.
  static const double logoWidth = 76;
  static const double logoHeight = 49.488;
  static const double _stackTextScaleThreshold = 1.35;

  /// Optional navigation override for widget tests.
  final VoidCallback? onGoToDashboard;

  void _handleGoToDashboard(BuildContext context) {
    if (onGoToDashboard != null) {
      onGoToDashboard!();
      return;
    }
    // TODO(UF-05): Route to Dashboard (SCR-010) once SCR-010 is built.
    unawaited(context.router.replaceAll([const SkeletonHomeRoute()]));
  }

  String _goalLabel(Translations t, TrainingGoal? goal) {
    return switch (goal) {
      TrainingGoal.bulking => t.onboarding.preview.goalChip.bulking,
      TrainingGoal.cutting => t.onboarding.preview.goalChip.cutting,
      TrainingGoal.custom => t.onboarding.preview.goalChip.custom,
      null => t.onboarding.welcome.goalFlexible,
    };
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final isLargeText =
        MediaQuery.textScalerOf(context).scale(1) > _stackTextScaleThreshold;

    final overlayStyle = SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
      statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
      systemNavigationBarColor: theme.scaffoldBackgroundColor,
      systemNavigationBarIconBrightness: isDark
          ? Brightness.light
          : Brightness.dark,
    );

    final summaryBackground = isDark
        ? AppColors.darkSurface
        : AppColors.softCloud;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: overlayStyle,
      child: BlocBuilder<WelcomeCubit, WelcomeState>(
        builder: (context, state) {
          final goalLabel = _goalLabel(t, state.goal);
          final targetLabel = t.onboarding.welcome.targetPerWeek(
            days: state.weeklyTarget,
          );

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
                          SizedBox(
                            height: isLargeText
                                ? AppSpacing.xl.h
                                : (AppSpacing.section + AppSpacing.xxl).h,
                          ),

                          // Brand mark
                          Semantics(
                            label: t.splash.logoSemantics,
                            image: true,
                            child:
                                (isDark
                                        ? Assets.images.eidaraLogoWhite
                                        : Assets.images.eidaraLogoBlack)
                                    .svg(
                                      width: logoWidth.w,
                                      height: logoHeight.w,
                                    ),
                          ),
                          SizedBox(height: AppSpacing.xl.h),

                          // Editorial display headline
                          Text(
                            t.onboarding.welcome.title,
                            style: AppTextStyles.displayCampaignMobile.copyWith(
                              color: colors.onSurface,
                            ),
                          ),
                          SizedBox(height: AppSpacing.lg.h),

                          // Supporting subtitle
                          Text(
                            t.onboarding.welcome.subtitle,
                            style: AppTextStyles.bodyMd.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                          SizedBox(height: AppSpacing.xxl.h),

                          // Sharp 0px 2-column summary card
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.xl,
                              vertical: AppSpacing.lg,
                            ),
                            decoration: BoxDecoration(
                              color: summaryBackground,
                              borderRadius: BorderRadius.circular(
                                AppRadius.none,
                              ),
                            ),
                            child: isLargeText
                                ? Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      _SummaryMetric(
                                        label: t.onboarding.welcome.goalLabel,
                                        value: goalLabel,
                                      ),
                                      const SizedBox(height: AppSpacing.md),
                                      _SummaryMetric(
                                        label: t.onboarding.welcome.targetLabel,
                                        value: targetLabel,
                                      ),
                                    ],
                                  )
                                : Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: _SummaryMetric(
                                          label: t.onboarding.welcome.goalLabel,
                                          value: goalLabel,
                                        ),
                                      ),
                                      const SizedBox(width: AppSpacing.lg),
                                      Expanded(
                                        child: _SummaryMetric(
                                          label:
                                              t.onboarding.welcome.targetLabel,
                                          value: targetLabel,
                                        ),
                                      ),
                                    ],
                                  ),
                          ),

                          const Spacer(),
                          SizedBox(height: AppSpacing.xl.h),

                          // Footer helper copy & primary CTA pill
                          Center(
                            child: Text(
                              t.onboarding.welcome.footerNote,
                              textAlign: TextAlign.center,
                              style: AppTextStyles.captionSm.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                          ),
                          const SizedBox(height: AppSpacing.md),
                          SizedBox(
                            width: double.infinity,
                            child: FilledButton(
                              onPressed: () => _handleGoToDashboard(context),
                              child: Text(t.onboarding.welcome.goToDashboard),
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

class _SummaryMetric extends StatelessWidget {
  const _SummaryMetric({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.captionSm.copyWith(
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
            color: colors.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          value,
          style: AppTextStyles.bodyStrong.copyWith(
            fontWeight: FontWeight.w600,
            color: colors.onSurface,
          ),
        ),
      ],
    );
  }
}
