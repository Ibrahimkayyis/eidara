import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:eidara/src/core/l10n/strings.g.dart';
import 'package:eidara/src/core/router/app_router.gr.dart';
import 'package:eidara/src/core/theme/app_colors.dart';
import 'package:eidara/src/core/theme/app_spacing.dart';
import 'package:eidara/src/core/theme/app_text_styles.dart';
import 'package:eidara/src/modules/auth/domain/repositories/auth_repository.dart';
import 'package:eidara/src/modules/auth/presentation/cubit/auth_cubit.dart';
import 'package:eidara/src/modules/auth/presentation/cubit/auth_state.dart';
import 'package:eidara/src/shared/widgets/theme_language_bar.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

@RoutePage()
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthCubit(context.read<AuthRepository>()),
      child: const _LoginView(),
    );
  }
}

class _LoginView extends StatefulWidget {
  const _LoginView();

  @override
  State<_LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<_LoginView> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _isRegisterMode = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submitEmail(BuildContext context) {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final cubit = context.read<AuthCubit>();
    if (_isRegisterMode) {
      unawaited(
        cubit.registerWithEmail(
          email: _emailController.text,
          password: _passwordController.text,
        ),
      );
    } else {
      unawaited(
        cubit.signInWithEmail(
          email: _emailController.text,
          password: _passwordController.text,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final showAppleButton =
        defaultTargetPlatform == TargetPlatform.iOS ||
        defaultTargetPlatform == TargetPlatform.macOS;

    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthAuthenticated) {
          unawaited(context.router.replace(const SkeletonHomeRoute()));
        }
      },
      builder: (context, state) {
        final isLoading = state is AuthLoading;

        return Scaffold(
          appBar: AppBar(title: Text(t.app.name.toUpperCase())),
          body: SafeArea(
            child: ListView(
              padding: EdgeInsets.all(AppSpacing.xl.w),
              children: [
                Container(
                  color: colors.primary,
                  padding: EdgeInsets.all(AppSpacing.xl.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        t.app.tagline,
                        style: AppTextStyles.displayCampaignMobile.copyWith(
                          color: colors.onPrimary,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Text(
                        t.app.subtitle,
                        style: AppTextStyles.bodyMd.copyWith(
                          color: AppColors.stone,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
                Text(t.auth.title, style: theme.textTheme.headlineLarge),
                const SizedBox(height: AppSpacing.sm),
                Text(t.auth.subtitle, style: theme.textTheme.bodySmall),
                const SizedBox(height: AppSpacing.lg),
                if (state is AuthError) ...[
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.sale),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.error_outline, color: AppColors.sale),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: Text(
                            state.message,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: AppColors.sale,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                ],
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        autofillHints: const [AutofillHints.email],
                        decoration: InputDecoration(
                          labelText: t.auth.emailLabel,
                          hintText: t.auth.emailHint,
                        ),
                        validator: (value) {
                          final trimmed = value?.trim() ?? '';
                          if (trimmed.isEmpty || !trimmed.contains('@')) {
                            return t.auth.invalidEmail;
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: AppSpacing.md),
                      TextFormField(
                        controller: _passwordController,
                        obscureText: _obscurePassword,
                        autofillHints: const [AutofillHints.password],
                        decoration: InputDecoration(
                          labelText: t.auth.passwordLabel,
                          hintText: t.auth.passwordHint,
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                _obscurePassword = !_obscurePassword;
                              });
                            },
                            icon: Icon(
                              _obscurePassword
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                            ),
                          ),
                        ),
                        validator: (value) {
                          if ((value ?? '').length < 6) {
                            return t.auth.invalidPassword;
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: isLoading
                              ? null
                              : () => _submitEmail(context),
                          child: Text(
                            isLoading
                                ? t.common.loading
                                : (_isRegisterMode
                                      ? t.auth.register
                                      : t.auth.signIn),
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      TextButton(
                        onPressed: isLoading
                            ? null
                            : () {
                                setState(() {
                                  _isRegisterMode = !_isRegisterMode;
                                });
                              },
                        child: Text(
                          _isRegisterMode
                              ? t.auth.switchToSignIn
                              : t.auth.switchToRegister,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                const Divider(),
                const SizedBox(height: AppSpacing.md),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: isLoading
                        ? null
                        : () => context.read<AuthCubit>().signInWithGoogle(),
                    icon: const Icon(Icons.login),
                    label: Text(t.auth.continueWithGoogle),
                  ),
                ),
                if (showAppleButton) ...[
                  const SizedBox(height: AppSpacing.sm),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: isLoading
                          ? null
                          : () => context.read<AuthCubit>().signInWithApple(),
                      icon: const Icon(Icons.apple),
                      label: Text(t.auth.continueWithApple),
                    ),
                  ),
                ],
                const SizedBox(height: AppSpacing.section),
                const Divider(),
                const SizedBox(height: AppSpacing.lg),
                const ThemeLanguageBar(),
              ],
            ),
          ),
        );
      },
    );
  }
}
