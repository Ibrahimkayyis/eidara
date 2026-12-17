import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:eidara/gen/assets.gen.dart';
import 'package:eidara/src/core/l10n/strings.g.dart';
import 'package:eidara/src/core/router/app_router.gr.dart';
import 'package:eidara/src/core/theme/app_colors.dart';
import 'package:eidara/src/core/theme/app_spacing.dart';
import 'package:eidara/src/core/theme/app_text_styles.dart';
import 'package:eidara/src/modules/auth/domain/repositories/auth_repository.dart';
import 'package:eidara/src/modules/auth/presentation/cubit/reset_password_cubit.dart';
import 'package:eidara/src/modules/auth/presentation/cubit/reset_password_state.dart';
import 'package:eidara/src/modules/auth/presentation/utils/auth_error_localizer.dart';
import 'package:eidara/src/modules/auth/presentation/widgets/auth_error_banner.dart';
import 'package:eidara/src/modules/auth/presentation/widgets/auth_inline_link.dart';
import 'package:eidara/src/modules/auth/presentation/widgets/auth_text_field.dart';
import 'package:eidara/src/shared/widgets/app_circular_back_button.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

/// Eidara reset password screen (`SCR-004`, `FR-003`, `Userflow.md` UF-02).
///
/// Matches `SCR-004 · Reset Password (Light)` and
/// `SCR-004 · Reset Password (Dark)` using design tokens from `DESIGN.md`.
@RoutePage()
class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          ResetPasswordCubit.fromRepository(context.read<AuthRepository>()),
      child: const ResetPasswordView(),
    );
  }
}

class ResetPasswordView extends StatefulWidget {
  const ResetPasswordView({super.key, this.onBack, this.onBackToSignIn});

  /// Exact logo proportions matching `SCR-003` & `SCR-004`.
  static const double logoWidth = 34;
  static const double logoHeight = 22.14;

  /// Optional navigation overrides for widget tests.
  final VoidCallback? onBack;
  final VoidCallback? onBackToSignIn;

  @override
  State<ResetPasswordView> createState() => _ResetPasswordViewState();
}

class _ResetPasswordViewState extends State<ResetPasswordView> {
  static final RegExp _emailPattern = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');

  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _emailFocusNode = FocusNode();

  @override
  void dispose() {
    _emailController.dispose();
    _emailFocusNode.dispose();
    super.dispose();
  }

  void _submit(BuildContext context) {
    FocusManager.instance.primaryFocus?.unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;

    unawaited(
      context.read<ResetPasswordCubit>().sendResetLink(_emailController.text),
    );
  }

  void _navigateBackToLogin(BuildContext context) {
    final router = context.router;
    if (router.canPop()) {
      unawaited(router.maybePop());
    } else {
      unawaited(router.replace(const LoginRoute()));
    }
  }

  void _handleBack(BuildContext context) {
    if (widget.onBack != null) {
      widget.onBack!();
      return;
    }
    _navigateBackToLogin(context);
  }

  void _handleBackToSignIn(BuildContext context) {
    if (widget.onBackToSignIn != null) {
      widget.onBackToSignIn!();
      return;
    }
    _navigateBackToLogin(context);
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

    final logoAsset = isDark
        ? Assets.images.eidaraLogoWhite
        : Assets.images.eidaraLogoBlack;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: overlayStyle,
      child: BlocBuilder<ResetPasswordCubit, ResetPasswordState>(
        builder: (context, state) {
          final isLoading = state.isLoading;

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
                            // Top bar: circular back + top-right logo
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                AppCircularBackButton(
                                  onPressed: isLoading
                                      ? null
                                      : () => _handleBack(context),
                                ),
                                logoAsset.svg(
                                  width: ResetPasswordView.logoWidth.w,
                                  height: ResetPasswordView.logoHeight.w,
                                  semanticsLabel: t.splash.logoSemantics,
                                ),
                              ],
                            ),
                            SizedBox(height: AppSpacing.xl.h),

                            // Editorial header
                            Text(
                              t.auth.resetPasswordTitle,
                              style: AppTextStyles.displayCampaignMobile
                                  .copyWith(color: colors.onSurface),
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            Text(
                              t.auth.resetPasswordSubtitle,
                              style: AppTextStyles.bodyMd.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                            SizedBox(height: AppSpacing.xl.h),

                            // Inline error banner
                            if (state.errorMessage case final message?) ...[
                              AuthErrorBanner(
                                message: AuthErrorLocalizer.resolve(
                                  t,
                                  code: state.errorCode,
                                  fallbackMessage: message,
                                ),
                              ),
                              const SizedBox(height: AppSpacing.lg),
                            ],

                            // Email form
                            Form(
                              key: _formKey,
                              child: AutofillGroup(
                                child: AuthTextField(
                                  label: t.auth.emailLabel,
                                  hintText: t.auth.emailHint,
                                  controller: _emailController,
                                  focusNode: _emailFocusNode,
                                  keyboardType: TextInputType.emailAddress,
                                  textInputAction: TextInputAction.done,
                                  autofillHints: const [AutofillHints.email],
                                  enabled: !isLoading,
                                  onChanged: (_) => context
                                      .read<ResetPasswordCubit>()
                                      .clearError(),
                                  onFieldSubmitted: (_) => _submit(context),
                                  validator: (value) {
                                    final trimmed = value?.trim() ?? '';
                                    if (!_emailPattern.hasMatch(trimmed)) {
                                      return t.auth.invalidEmail;
                                    }
                                    return null;
                                  },
                                ),
                              ),
                            ),
                            SizedBox(height: AppSpacing.xl.h),

                            // Primary CTA
                            SizedBox(
                              width: double.infinity,
                              child: FilledButton(
                                onPressed: isLoading
                                    ? null
                                    : () => _submit(context),
                                child: isLoading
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
                                    : Text(t.auth.sendResetLink),
                              ),
                            ),

                            // Confirmation block (only shown after a reset link is sent)
                            if (state.isSent) ...[
                              SizedBox(height: AppSpacing.xl.h),
                              _ResetLinkSentConfirmation(
                                cooldownSeconds: state.cooldownSeconds,
                                isLoading: isLoading,
                                onResend: () => unawaited(
                                  context
                                      .read<ResetPasswordCubit>()
                                      .resendResetLink(),
                                ),
                              ),
                            ],

                            const Spacer(),
                            const SizedBox(height: AppSpacing.xl),

                            // Anchored bottom link
                            Center(
                              child: AuthInlineLink(
                                label: t.auth.backToSignIn,
                                onPressed: isLoading
                                    ? null
                                    : () => _handleBackToSignIn(context),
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

class _ResetLinkSentConfirmation extends StatelessWidget {
  const _ResetLinkSentConfirmation({
    required this.cooldownSeconds,
    required this.isLoading,
    required this.onResend,
  });

  final int cooldownSeconds;
  final bool isLoading;
  final VoidCallback onResend;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    final badgeBg = isDark ? AppColors.successBright : AppColors.success;
    final badgeCheckColor = isDark ? AppColors.ink : AppColors.onPrimary;

    return SizedBox(
      width: double.infinity,
      child: Column(
        children: [
          // Semantic green confirmation pill
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.sm,
            ),
            decoration: BoxDecoration(
              color: colors.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(AppRadius.lg),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: AppSpacing.lg,
                  height: AppSpacing.lg,
                  decoration: BoxDecoration(
                    color: badgeBg,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Icon(
                    Icons.check,
                    size: AppSpacing.md,
                    color: badgeCheckColor,
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Flexible(
                  child: Text(
                    t.auth.resetLinkSent,
                    style: AppTextStyles.captionMd.copyWith(
                      fontWeight: FontWeight.w600,
                      color: colors.onSurface,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),

          // Non-leaking inbox instruction
          Text(
            t.auth.resetLinkSentDescription,
            textAlign: TextAlign.center,
            style: AppTextStyles.bodySm.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSpacing.md),

          // Resend cooldown or active resend action
          Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: [
              Text(
                t.auth.didntGetIt,
                style: AppTextStyles.bodySm.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              if (cooldownSeconds > 0)
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.xs,
                    vertical: AppSpacing.sm,
                  ),
                  child: Text(
                    t.auth.resendIn(seconds: cooldownSeconds),
                    style: AppTextStyles.linkSm.copyWith(
                      color: colors.onSurfaceVariant,
                      decorationColor: colors.onSurfaceVariant,
                    ),
                  ),
                )
              else
                AuthInlineLink(
                  label: t.auth.resendLink,
                  onPressed: isLoading ? null : onResend,
                ),
            ],
          ),
        ],
      ),
    );
  }
}
