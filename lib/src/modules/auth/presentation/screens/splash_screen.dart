import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:eidara/gen/assets.gen.dart';
import 'package:eidara/src/core/l10n/strings.g.dart';
import 'package:eidara/src/core/router/app_router.gr.dart';
import 'package:eidara/src/core/theme/app_colors.dart';
import 'package:eidara/src/core/theme/app_spacing.dart';
import 'package:eidara/src/core/theme/app_text_styles.dart';
import 'package:eidara/src/modules/auth/domain/repositories/auth_repository.dart';
import 'package:eidara/src/modules/auth/domain/usecases/check_auth_session.dart';
import 'package:eidara/src/modules/auth/presentation/cubit/splash_cubit.dart';
import 'package:eidara/src/modules/auth/presentation/cubit/splash_state.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

/// Eidara launch splash screen (`SCR-001`, `Userflow.md` UF-01).
///
/// Matches `Light Mode (Final)` (`#FFFFFF` canvas, black mark, `#707072` tagline)
/// and `Dark Mode (Final)` (`#111111` canvas, white mark, `#9E9EA0` tagline)
/// using tokens from `DESIGN.md`.
@RoutePage()
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final cubit = SplashCubit(
          CheckAuthSession(context.read<AuthRepository>()),
        );
        unawaited(cubit.initialize());
        return cubit;
      },
      child: const SplashView(),
    );
  }
}

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  /// Exact logo proportions extracted from `Light/Dark Mode (Final).svg` (390×844).
  static const double logoWidth = 96;
  static const double logoHeight = 62.512;

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _logoOpacity;
  late final Animation<double> _logoScale;
  late final Animation<double> _taglineOpacity;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 550),
    );
    _logoOpacity = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0, 0.75, curve: Curves.easeOutCubic),
    );
    _logoScale = Tween<double>(begin: 0.94, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0, 0.85, curve: Curves.easeOutCubic),
      ),
    );
    _taglineOpacity = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.25, 1, curve: Curves.easeOutCubic),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = 1;
    } else if (_controller.status == AnimationStatus.dismissed) {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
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
      child: BlocConsumer<SplashCubit, SplashState>(
        listener: (context, state) {
          switch (state) {
            case SplashAuthenticated():
              unawaited(context.router.replace(const SkeletonHomeRoute()));
            case SplashUnauthenticated():
              unawaited(context.router.replace(const LoginRoute()));
            case SplashLoading() || SplashFailure():
              break;
          }
        },
        builder: (context, state) {
          return Scaffold(
            body: SafeArea(
              child: Column(
                children: [
                  Expanded(
                    child: Center(
                      child: SingleChildScrollView(
                        padding: EdgeInsets.symmetric(
                          horizontal: AppSpacing.xl.w,
                          vertical: AppSpacing.lg.h,
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            FadeTransition(
                              opacity: _logoOpacity,
                              child: ScaleTransition(
                                scale: _logoScale,
                                child: logoAsset.svg(
                                  width: SplashView.logoWidth.w,
                                  height: SplashView.logoHeight.w,
                                  semanticsLabel: t.splash.logoSemantics,
                                ),
                              ),
                            ),
                            if (state is SplashFailure) ...[
                              const SizedBox(height: AppSpacing.xl),
                              _SplashErrorSection(
                                title: t.splash.errorTitle,
                                subtitle: t.splash.errorSubtitle,
                                retryLabel: t.common.retry,
                                onRetry: () => unawaited(
                                  context.read<SplashCubit>().initialize(),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      AppSpacing.xl.w,
                      AppSpacing.sm.h,
                      AppSpacing.xl.w,
                      AppSpacing.lg.h,
                    ),
                    child: FadeTransition(
                      opacity: _taglineOpacity,
                      child: Text(
                        t.app.taglineInline,
                        textAlign: TextAlign.center,
                        style: AppTextStyles.brandTagline.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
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

class _SplashErrorSection extends StatelessWidget {
  const _SplashErrorSection({
    required this.title,
    required this.subtitle,
    required this.retryLabel,
    required this.onRetry,
  });

  final String title;
  final String subtitle;
  final String retryLabel;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(
          Icons.error_outline,
          color: AppColors.sale,
          size: AppSpacing.xl,
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          title,
          textAlign: TextAlign.center,
          style: theme.textTheme.titleMedium,
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodySmall,
        ),
        const SizedBox(height: AppSpacing.lg),
        FilledButton(onPressed: onRetry, child: Text(retryLabel)),
      ],
    );
  }
}
