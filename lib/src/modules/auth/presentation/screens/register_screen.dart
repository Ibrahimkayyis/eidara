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
import 'package:eidara/src/shared/widgets/app_circular_back_button.dart';
import 'package:eidara/src/shared/widgets/password_visibility_toggle.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

/// Eidara registration screen (`SCR-003`, `Userflow.md` UF-02).
///
/// Matches `SCR-003 · Register (Light)` and `SCR-003 · Register (Dark)` using
/// design tokens from `DESIGN.md`.
@RoutePage()
class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          AuthCubit.fromRepository(context.read<AuthRepository>()),
      child: const RegisterView(),
    );
  }
}

class RegisterView extends StatefulWidget {
  const RegisterView({super.key, this.onBack, this.onSignIn});

  /// Exact logo proportions extracted from `SCR-003 · Register (Light/Dark).svg`.
  static const double logoWidth = 34;
  static const double logoHeight = 22.14;

  /// Compact social icon proportions extracted from `SCR-003 · Register (Dark).svg`.
  static const double googleIconWidth = 16;
  static const double googleIconHeight = 16.326;
  static const double appleIconWidth = 15;
  static const double appleIconHeight = 18.608;

  static const int minFullNameLength = 2;
  static const int minPasswordLength = 8;

  /// Optional navigation overrides for widget tests.
  final VoidCallback? onBack;
  final VoidCallback? onSignIn;

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  static final RegExp _emailPattern = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');

  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  final _fullNameFocusNode = FocusNode();
  final _emailFocusNode = FocusNode();
  final _passwordFocusNode = FocusNode();
  final _confirmPasswordFocusNode = FocusNode();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _fullNameFocusNode.dispose();
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    _confirmPasswordFocusNode.dispose();
    super.dispose();
  }

  void _submit(BuildContext context) {
    FocusManager.instance.primaryFocus?.unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;

    unawaited(
      context.read<AuthCubit>().registerWithEmail(
        fullName: _fullNameController.text,
        email: _emailController.text,
        password: _passwordController.text,
      ),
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

  void _handleSignIn(BuildContext context) {
    if (widget.onSignIn != null) {
      widget.onSignIn!();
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
      child: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthAuthenticated) {
            // TODO(UF-01): Route by users/{uid}.onboardingCompleted once all 5 onboarding steps are complete.
            unawaited(
              context.router.replaceAll([const OnboardingProfileRoute()]),
            );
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
                          AppSpacing.sm.h,
                          AppSpacing.xl.w,
                          AppSpacing.lg.h,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Top navigation bar: circular back + top-right logo
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                AppCircularBackButton(
                                  onPressed: isLoading
                                      ? null
                                      : () => _handleBack(context),
                                ),
                                logoAsset.svg(
                                  width: RegisterView.logoWidth.w,
                                  height: RegisterView.logoHeight.w,
                                  semanticsLabel: t.splash.logoSemantics,
                                ),
                              ],
                            ),
                            SizedBox(height: AppSpacing.lg.h),

                            // Editorial header
                            Text(
                              t.auth.registerTitle,
                              style: AppTextStyles.displayCampaignMobile
                                  .copyWith(color: colors.onSurface),
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              t.auth.registerSubtitle,
                              style: AppTextStyles.bodyMd.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                            SizedBox(height: AppSpacing.lg.h),

                            // Inline error feedback
                            if (state is AuthError) ...[
                              AuthErrorBanner(
                                message: AuthErrorLocalizer.resolve(
                                  t,
                                  code: state.code,
                                  fallbackMessage: state.message,
                                ),
                              ),
                              const SizedBox(height: AppSpacing.md),
                            ],

                            // Registration form
                            Form(
                              key: _formKey,
                              child: AutofillGroup(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    AuthTextField(
                                      label: t.auth.fullNameLabel,
                                      hintText: t.auth.fullNameHint,
                                      controller: _fullNameController,
                                      focusNode: _fullNameFocusNode,
                                      keyboardType: TextInputType.name,
                                      textCapitalization:
                                          TextCapitalization.words,
                                      textInputAction: TextInputAction.next,
                                      autofillHints: const [AutofillHints.name],
                                      enabled: !isLoading,
                                      onChanged: (_) => context
                                          .read<AuthCubit>()
                                          .clearError(),
                                      onFieldSubmitted: (_) =>
                                          _emailFocusNode.requestFocus(),
                                      validator: (value) {
                                        final trimmed = value?.trim() ?? '';
                                        if (trimmed.length <
                                            RegisterView.minFullNameLength) {
                                          return t.auth.invalidFullName;
                                        }
                                        return null;
                                      },
                                    ),
                                    const SizedBox(height: AppSpacing.md),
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
                                    const SizedBox(height: AppSpacing.md),
                                    AuthTextField(
                                      label: t.auth.passwordLabel,
                                      hintText: t.auth.registerPasswordHint,
                                      controller: _passwordController,
                                      focusNode: _passwordFocusNode,
                                      textInputAction: TextInputAction.next,
                                      autofillHints: const [
                                        AutofillHints.newPassword,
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
                                      onFieldSubmitted: (_) =>
                                          _confirmPasswordFocusNode
                                              .requestFocus(),
                                      validator: (value) {
                                        final password = value ?? '';
                                        if (password.isEmpty) {
                                          return t.auth.emptyPassword;
                                        }
                                        if (password.length <
                                            RegisterView.minPasswordLength) {
                                          return t.auth.invalidPassword;
                                        }
                                        return null;
                                      },
                                    ),
                                    const SizedBox(height: AppSpacing.md),
                                    AuthTextField(
                                      label: t.auth.confirmPasswordLabel,
                                      hintText: t.auth.confirmPasswordHint,
                                      controller: _confirmPasswordController,
                                      focusNode: _confirmPasswordFocusNode,
                                      textInputAction: TextInputAction.done,
                                      autofillHints: const [
                                        AutofillHints.newPassword,
                                      ],
                                      obscureText: _obscureConfirmPassword,
                                      enabled: !isLoading,
                                      suffixIcon: PasswordVisibilityToggle(
                                        obscureText: _obscureConfirmPassword,
                                        enabled: !isLoading,
                                        onToggle: () {
                                          setState(() {
                                            _obscureConfirmPassword =
                                                !_obscureConfirmPassword;
                                          });
                                        },
                                      ),
                                      onChanged: (_) => context
                                          .read<AuthCubit>()
                                          .clearError(),
                                      onFieldSubmitted: (_) => _submit(context),
                                      validator: (value) {
                                        if ((value ?? '') !=
                                            _passwordController.text) {
                                          return t.auth.passwordMismatch;
                                        }
                                        return null;
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(height: AppSpacing.lg.h),

                            // Primary Create Account CTA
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
                                    : Text(t.auth.createAccount),
                              ),
                            ),
                            SizedBox(height: AppSpacing.lg.h),

                            // Divider
                            AuthDivider(label: t.auth.orContinueWith),
                            SizedBox(height: AppSpacing.lg.h),

                            // Side-by-side 2-column Social buttons
                            // TODO(FR-006): Gate Apple Sign-In to iOS before production release.
                            Row(
                              children: [
                                Expanded(
                                  child: AuthSocialButton(
                                    icon: Assets.icons.icGoogle,
                                    iconWidth: RegisterView.googleIconWidth,
                                    iconHeight: RegisterView.googleIconHeight,
                                    label: t.auth.googleShort,
                                    variant: AuthSocialButtonVariant.filled,
                                    compact: true,
                                    onPressed: isLoading
                                        ? null
                                        : () => unawaited(
                                            context
                                                .read<AuthCubit>()
                                                .signInWithGoogle(),
                                          ),
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.md),
                                Expanded(
                                  child: AuthSocialButton(
                                    icon: Assets.icons.icApple,
                                    iconWidth: RegisterView.appleIconWidth,
                                    iconHeight: RegisterView.appleIconHeight,
                                    label: t.auth.appleShort,
                                    variant: AuthSocialButtonVariant.outlined,
                                    compact: true,
                                    onPressed: isLoading
                                        ? null
                                        : () => unawaited(
                                            context
                                                .read<AuthCubit>()
                                                .signInWithApple(),
                                          ),
                                  ),
                                ),
                              ],
                            ),

                            const Spacer(),
                            const SizedBox(height: AppSpacing.lg),

                            // Anchored bottom footer
                            Center(
                              child: Wrap(
                                alignment: WrapAlignment.center,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                spacing: AppSpacing.xs,
                                runSpacing: AppSpacing.xs,
                                children: [
                                  Text(
                                    t.auth.alreadyHaveAccount,
                                    style: AppTextStyles.bodySm.copyWith(
                                      color: colors.onSurfaceVariant,
                                    ),
                                  ),
                                  AuthInlineLink(
                                    label: t.auth.signIn,
                                    onPressed: isLoading
                                        ? null
                                        : () => _handleSignIn(context),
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
