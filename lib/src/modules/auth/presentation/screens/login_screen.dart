import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:eidara/gen/assets.gen.dart';
import 'package:eidara/src/core/l10n/strings.g.dart';
import 'package:eidara/src/core/router/app_router.gr.dart';
import 'package:eidara/src/core/theme/app_spacing.dart';
import 'package:eidara/src/core/theme/app_text_styles.dart';
import 'package:eidara/src/modules/auth/domain/repositories/auth_repository.dart';
import 'package:eidara/src/modules/auth/presentation/cubit/auth_cubit.dart';
import 'package:eidara/src/modules/auth/presentation/cubit/auth_state.dart';
import 'package:eidara/src/modules/auth/presentation/utils/auth_error_localizer.dart';
import 'package:eidara/src/modules/auth/presentation/widgets/auth_divider.dart';
import 'package:eidara/src/modules/auth/presentation/widgets/auth_error_banner.dart';
import 'package:eidara/src/modules/auth/presentation/widgets/auth_inline_link.dart';
import 'package:eidara/src/modules/auth/presentation/widgets/auth_social_button.dart';
import 'package:eidara/src/modules/auth/presentation/widgets/auth_text_field.dart';
import 'package:eidara/src/shared/widgets/password_visibility_toggle.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

/// Eidara login screen (`SCR-002`, `Userflow.md` UF-02).
///
/// Matches `SCR-002 · Login (Light)` and `SCR-002 · Login (Dark)` using
/// design tokens from `DESIGN.md`.
@RoutePage()
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          AuthCubit.fromRepository(context.read<AuthRepository>()),
      child: const LoginView(),
    );
  }
}

class LoginView extends StatefulWidget {
  const LoginView({super.key, this.onForgotPassword, this.onCreateAccount});

  /// Exact logo proportions extracted from `SCR-002 · Login (Light/Dark).svg`.
  static const double logoWidth = 44;
  static const double logoHeight = 28.651;

  /// Exact social icon proportions extracted from `ic_google.svg` & `ic_apple.svg`.
  static const double googleIconWidth = 18;
  static const double googleIconHeight = 18.367;
  static const double appleIconWidth = 16;
  static const double appleIconHeight = 19.854;
  static const int minPasswordLength = 8;

  /// Optional override callbacks for `Forgot password?` (`SCR-004`) and
  /// `Create Account` (`SCR-003`).
  final VoidCallback? onForgotPassword;
  final VoidCallback? onCreateAccount;

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  static final RegExp _emailPattern = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');

  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _emailFocusNode = FocusNode();
  final _passwordFocusNode = FocusNode();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    super.dispose();
  }

  void _submit(BuildContext context) {
    FocusManager.instance.primaryFocus?.unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;

    unawaited(
      context.read<AuthCubit>().signInWithEmail(
        email: _emailController.text,
        password: _passwordController.text,
      ),
    );
  }

  void _handleForgotPassword(BuildContext context) {
    if (widget.onForgotPassword != null) {
      widget.onForgotPassword!();
      return;
    }
    unawaited(context.router.push(const ResetPasswordRoute()));
  }

  void _handleCreateAccount(BuildContext context) {
    if (widget.onCreateAccount != null) {
      widget.onCreateAccount!();
      return;
    }
    unawaited(context.router.push(const RegisterRoute()));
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
      child: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthAuthenticated) {
            // TODO(UF-01): Route by users/{uid}.onboardingCompleted once all 5 onboarding steps are complete.
            unawaited(context.router.replace(const OnboardingProfileRoute()));
          }
        },
        builder: (context, state) {
          final isLoading = state is AuthLoading;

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
                          AppSpacing.lg.h,
                          AppSpacing.xl.w,
                          AppSpacing.lg.h,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Top-left brand mark
                            logoAsset.svg(
                              width: LoginView.logoWidth.w,
                              height: LoginView.logoHeight.w,
                              semanticsLabel: t.splash.logoSemantics,
                            ),
                            SizedBox(height: AppSpacing.lg.h),

                            // Editorial header
                            Text(
                              t.auth.title,
                              style: AppTextStyles.displayCampaignMobile
                                  .copyWith(color: colors.onSurface),
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              t.auth.subtitle,
                              style: AppTextStyles.bodyMd.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                            SizedBox(height: AppSpacing.xl.h),

                            // Inline error feedback
                            if (state is AuthError) ...[
                              AuthErrorBanner(
                                message: AuthErrorLocalizer.resolve(
                                  t,
                                  code: state.code,
                                  fallbackMessage: state.message,
                                ),
                              ),
                              const SizedBox(height: AppSpacing.lg),
                            ],

                            // Credentials form
                            Form(
                              key: _formKey,
                              child: AutofillGroup(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    AuthTextField(
                                      label: t.auth.emailLabel,
                                      hintText: t.auth.emailHint,
                                      controller: _emailController,
                                      focusNode: _emailFocusNode,
                                      keyboardType: TextInputType.emailAddress,
                                      textInputAction: TextInputAction.next,
                                      autofillHints: const [
                                        AutofillHints.email,
                                      ],
                                      enabled: !isLoading,
                                      onChanged: (_) => context
                                          .read<AuthCubit>()
                                          .clearError(),
                                      onFieldSubmitted: (_) =>
                                          _passwordFocusNode.requestFocus(),
                                      validator: (value) {
                                        final trimmed = value?.trim() ?? '';
                                        if (!_emailPattern.hasMatch(trimmed)) {
                                          return t.auth.invalidEmail;
                                        }
                                        return null;
                                      },
                                    ),
                                    const SizedBox(height: AppSpacing.lg),
                                    AuthTextField(
                                      label: t.auth.passwordLabel,
                                      hintText: t.auth.passwordHint,
                                      controller: _passwordController,
                                      focusNode: _passwordFocusNode,
                                      textInputAction: TextInputAction.done,
                                      autofillHints: const [
                                        AutofillHints.password,
                                      ],
                                      obscureText: _obscurePassword,
                                      enabled: !isLoading,
                                      suffixIcon: PasswordVisibilityToggle(
                                        obscureText: _obscurePassword,
                                        enabled: !isLoading,
                                        onToggle: () {
                                          setState(() {
                                            _obscurePassword =
                                                !_obscurePassword;
                                          });
                                        },
                                      ),
                                      onChanged: (_) => context
                                          .read<AuthCubit>()
                                          .clearError(),
                                      onFieldSubmitted: (_) => _submit(context),
                                      validator: (value) {
                                        final password = value ?? '';
                                        if (password.isEmpty) {
                                          return t.auth.emptyPassword;
                                        }
                                        if (password.length <
                                            LoginView.minPasswordLength) {
                                          return t.auth.invalidPassword;
                                        }
                                        return null;
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: AppSpacing.xs),

                            // Right-aligned Forgot password link
                            Align(
                              alignment: Alignment.centerRight,
                              child: AuthInlineLink(
                                label: t.auth.forgotPassword,
                                onPressed: isLoading
                                    ? null
                                    : () => _handleForgotPassword(context),
                              ),
                            ),
                            const SizedBox(height: AppSpacing.md),

                            // Primary Sign In CTA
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
                                    : Text(t.auth.signIn),
                              ),
                            ),
                            SizedBox(height: AppSpacing.lg.h),

                            // Divider
                            AuthDivider(label: t.auth.orContinueWith),
                            SizedBox(height: AppSpacing.lg.h),

                            // Social authentication buttons
                            AuthSocialButton(
                              icon: Assets.icons.icGoogle,
                              iconWidth: LoginView.googleIconWidth,
                              iconHeight: LoginView.googleIconHeight,
                              label: t.auth.continueWithGoogle,
                              variant: AuthSocialButtonVariant.filled,
                              onPressed: isLoading
                                  ? null
                                  : () => unawaited(
                                      context
                                          .read<AuthCubit>()
                                          .signInWithGoogle(),
                                    ),
                            ),
                            const SizedBox(height: AppSpacing.md),
                            // TODO(FR-006): Gate Apple Sign-In to iOS before production release.
                            AuthSocialButton(
                              icon: Assets.icons.icApple,
                              iconWidth: LoginView.appleIconWidth,
                              iconHeight: LoginView.appleIconHeight,
                              label: t.auth.continueWithApple,
                              variant: AuthSocialButtonVariant.outlined,
                              onPressed: isLoading
                                  ? null
                                  : () => unawaited(
                                      context
                                          .read<AuthCubit>()
                                          .signInWithApple(),
                                    ),
                            ),

                            const Spacer(),
                            const SizedBox(height: AppSpacing.xl),

                            // Anchored bottom footer
                            Center(
                              child: Wrap(
                                alignment: WrapAlignment.center,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                spacing: AppSpacing.xs,
                                runSpacing: AppSpacing.xs,
                                children: [
                                  Text(
                                    t.auth.newToEidara,
                                    style: AppTextStyles.bodySm.copyWith(
                                      color: colors.onSurfaceVariant,
                                    ),
                                  ),
                                  AuthInlineLink(
                                    label: t.auth.createAccount,
                                    onPressed: isLoading
                                        ? null
                                        : () => _handleCreateAccount(context),
                                  ),
                                ],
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
