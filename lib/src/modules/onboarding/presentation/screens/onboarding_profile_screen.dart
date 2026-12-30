import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:eidara/src/core/l10n/strings.g.dart';
import 'package:eidara/src/core/router/app_router.gr.dart';
import 'package:eidara/src/core/theme/app_colors.dart';
import 'package:eidara/src/core/theme/app_spacing.dart';
import 'package:eidara/src/core/theme/app_text_styles.dart';
import 'package:eidara/src/modules/onboarding/domain/entities/onboarding_profile.dart';
import 'package:eidara/src/modules/onboarding/domain/repositories/onboarding_profile_repository.dart';
import 'package:eidara/src/modules/onboarding/domain/services/profile_validator.dart';
import 'package:eidara/src/modules/onboarding/presentation/cubit/onboarding_profile_cubit.dart';
import 'package:eidara/src/modules/onboarding/presentation/cubit/onboarding_profile_state.dart';
import 'package:eidara/src/modules/onboarding/presentation/widgets/onboarding_choice_pill.dart';
import 'package:eidara/src/modules/onboarding/presentation/widgets/onboarding_numeric_field.dart';
import 'package:eidara/src/modules/onboarding/presentation/widgets/onboarding_segmented_toggle.dart';
import 'package:eidara/src/shared/widgets/onboarding_top_bar.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

/// Optional onboarding profile screen (`SCR-005`, `FR-007`–`FR-011`, `UF-03`).
///
/// Matches `SCR-005 · Profile (Light)` and `SCR-005 · Profile (Dark)` using
/// design tokens from `DESIGN.md`.
@RoutePage()
class OnboardingProfileScreen extends StatelessWidget {
  const OnboardingProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => OnboardingProfileCubit.fromRepository(
        context.read<OnboardingProfileRepository>(),
      ),
      child: const OnboardingProfileView(),
    );
  }
}

class OnboardingProfileView extends StatefulWidget {
  const OnboardingProfileView({super.key, this.onCompleted, this.onSkipped});

  static const int currentStep = 1;
  static const int totalSteps = 5;

  /// Optional navigation overrides for widget tests.
  final VoidCallback? onCompleted;
  final VoidCallback? onSkipped;

  @override
  State<OnboardingProfileView> createState() => _OnboardingProfileViewState();
}

class _OnboardingProfileViewState extends State<OnboardingProfileView> {
  final _heightController = TextEditingController();
  final _weightController = TextEditingController();
  final _heightFocusNode = FocusNode();
  final _weightFocusNode = FocusNode();

  @override
  void dispose() {
    _heightController.dispose();
    _weightController.dispose();
    _heightFocusNode.dispose();
    _weightFocusNode.dispose();
    super.dispose();
  }

  void _syncControllerText(TextEditingController controller, String value) {
    if (controller.text == value) return;
    controller.value = TextEditingValue(
      text: value,
      selection: TextSelection.collapsed(offset: value.length),
    );
  }

  void _navigateNext(BuildContext context, {required bool skipped}) {
    if (skipped && widget.onSkipped != null) {
      widget.onSkipped!();
      return;
    }
    if (!skipped && widget.onCompleted != null) {
      widget.onCompleted!();
      return;
    }
    unawaited(context.router.push(const TrainingGoalRoute()));
  }

  String? _resolveHeightError(
    Translations t,
    ProfileFieldError? error,
    MeasurementUnit unit,
  ) {
    return switch (error) {
      null => null,
      ProfileFieldError.invalidNumber => t.onboarding.profile.invalidNumber,
      ProfileFieldError.outOfRange =>
        unit == MeasurementUnit.metric
            ? t.onboarding.profile.heightOutOfRangeMetric
            : t.onboarding.profile.heightOutOfRangeImperial,
    };
  }

  String? _resolveWeightError(
    Translations t,
    ProfileFieldError? error,
    MeasurementUnit unit,
  ) {
    return switch (error) {
      null => null,
      ProfileFieldError.invalidNumber => t.onboarding.profile.invalidNumber,
      ProfileFieldError.outOfRange =>
        unit == MeasurementUnit.metric
            ? t.onboarding.profile.weightOutOfRangeMetric
            : t.onboarding.profile.weightOutOfRangeImperial,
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
      child: BlocConsumer<OnboardingProfileCubit, OnboardingProfileState>(
        listenWhen: (previous, current) =>
            previous.unit != current.unit ||
            previous.isCompleted != current.isCompleted ||
            previous.isSkipped != current.isSkipped,
        listener: (context, state) {
          _syncControllerText(_heightController, state.heightInput);
          _syncControllerText(_weightController, state.weightInput);

          if (state.isCompleted) {
            context.read<OnboardingProfileCubit>().resetNavigationFlags();
            _navigateNext(context, skipped: false);
          } else if (state.isSkipped) {
            context.read<OnboardingProfileCubit>().resetNavigationFlags();
            _navigateNext(context, skipped: true);
          }
        },
        builder: (context, state) {
          final cubit = context.read<OnboardingProfileCubit>();
          final isSubmitting = state.isSubmitting;
          final isMetric = state.unit == MeasurementUnit.metric;

          return GestureDetector(
            onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
            behavior: HitTestBehavior.translucent,
            child: Scaffold(
              body: SafeArea(
                child: CustomScrollView(
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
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
                            // Top navigation bar: logo + 5-step bar + Skip
                            OnboardingTopBar(
                              currentStep: OnboardingProfileView.currentStep,
                              totalSteps: OnboardingProfileView.totalSteps,
                              logoSemanticsLabel: t.splash.logoSemantics,
                              skipLabel: t.onboarding.skip,
                              onSkip: isSubmitting
                                  ? null
                                  : () => unawaited(cubit.skip()),
                            ),
                            SizedBox(height: AppSpacing.md.h),

                            // Step eyebrow & editorial header
                            Text(
                              t.onboarding.stepOptional(
                                current: OnboardingProfileView.currentStep,
                                total: OnboardingProfileView.totalSteps,
                              ),
                              style: AppTextStyles.captionSm.copyWith(
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.6,
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              t.onboarding.profile.title,
                              style: AppTextStyles.displayCampaignMobile
                                  .copyWith(color: colors.onSurface),
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              t.onboarding.profile.subtitle,
                              style: AppTextStyles.bodyMd.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                            SizedBox(height: AppSpacing.lg.h),

                            // Inline error banner
                            if (state.errorMessage case final message?) ...[
                              _OnboardingErrorBanner(message: message),
                              const SizedBox(height: AppSpacing.lg),
                            ],

                            // Units segmented toggle
                            Text(
                              t.onboarding.profile.unitsLabel,
                              style: AppTextStyles.fieldLabel.copyWith(
                                color: colors.onSurface,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            OnboardingSegmentedToggle<MeasurementUnit>(
                              firstValue: MeasurementUnit.metric,
                              firstLabel: t.onboarding.profile.metricOption,
                              secondValue: MeasurementUnit.imperial,
                              secondLabel: t.onboarding.profile.imperialOption,
                              selectedValue: state.unit,
                              enabled: !isSubmitting,
                              onChanged: cubit.selectUnit,
                            ),
                            SizedBox(height: AppSpacing.lg.h),

                            // Gender selector (3 equal pills)
                            Text(
                              t.onboarding.profile.genderLabel,
                              style: AppTextStyles.fieldLabel.copyWith(
                                color: colors.onSurface,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            Row(
                              children: [
                                Expanded(
                                  child: OnboardingChoicePill(
                                    label: t.onboarding.profile.genderMale,
                                    isSelected:
                                        state.gender == ProfileGender.male,
                                    enabled: !isSubmitting,
                                    onTap: () =>
                                        cubit.selectGender(ProfileGender.male),
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.sm),
                                Expanded(
                                  child: OnboardingChoicePill(
                                    label: t.onboarding.profile.genderFemale,
                                    isSelected:
                                        state.gender == ProfileGender.female,
                                    enabled: !isSubmitting,
                                    onTap: () => cubit.selectGender(
                                      ProfileGender.female,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.sm),
                                Expanded(
                                  child: OnboardingChoicePill(
                                    label: t.onboarding.profile.genderSkip,
                                    isSelected:
                                        state.gender == ProfileGender.skip,
                                    isMutedWhenUnselected: true,
                                    enabled: !isSubmitting,
                                    onTap: () =>
                                        cubit.selectGender(ProfileGender.skip),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: AppSpacing.lg.h),

                            // Height (Optional) — single decimal pill, no placeholder
                            OnboardingNumericField(
                              label: t.onboarding.profile.heightLabel,
                              unitLabel: isMetric
                                  ? t.onboarding.profile.unitCm
                                  : t.onboarding.profile.unitFt,
                              controller: _heightController,
                              focusNode: _heightFocusNode,
                              textInputAction: TextInputAction.next,
                              errorText: _resolveHeightError(
                                t,
                                state.heightError,
                                state.unit,
                              ),
                              enabled: !isSubmitting,
                              onChanged: cubit.updateHeightInput,
                              onSubmitted: (_) =>
                                  _weightFocusNode.requestFocus(),
                            ),
                            SizedBox(height: AppSpacing.lg.h),

                            // Weight (Optional) — single decimal pill, no placeholder
                            OnboardingNumericField(
                              label: t.onboarding.profile.weightLabel,
                              unitLabel: isMetric
                                  ? t.onboarding.profile.unitKg
                                  : t.onboarding.profile.unitLbs,
                              controller: _weightController,
                              focusNode: _weightFocusNode,
                              textInputAction: TextInputAction.done,
                              errorText: _resolveWeightError(
                                t,
                                state.weightError,
                                state.unit,
                              ),
                              enabled: !isSubmitting,
                              onChanged: cubit.updateWeightInput,
                              onSubmitted: (_) {
                                FocusManager.instance.primaryFocus?.unfocus();
                                unawaited(cubit.submit());
                              },
                            ),

                            const Spacer(),
                            const SizedBox(height: AppSpacing.lg),

                            // Privacy note & primary CTA
                            Center(
                              child: Text(
                                t.onboarding.profile.privacyNote,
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
                                onPressed: isSubmitting
                                    ? null
                                    : () {
                                        FocusManager.instance.primaryFocus
                                            ?.unfocus();
                                        unawaited(cubit.submit());
                                      },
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
                                          Flexible(
                                            child: Text(t.common.loading),
                                          ),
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
            ),
          );
        },
      ),
    );
  }
}

class _OnboardingErrorBanner extends StatelessWidget {
  const _OnboardingErrorBanner({required this.message});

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
