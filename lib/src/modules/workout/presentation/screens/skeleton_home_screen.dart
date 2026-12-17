import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:eidara/src/core/config/app_flavor.dart';
import 'package:eidara/src/core/l10n/strings.g.dart';
import 'package:eidara/src/core/notifications/notification_scheduler.dart';
import 'package:eidara/src/core/router/app_router.gr.dart';
import 'package:eidara/src/core/theme/app_colors.dart';
import 'package:eidara/src/core/theme/app_spacing.dart';
import 'package:eidara/src/modules/auth/domain/repositories/auth_repository.dart';
import 'package:eidara/src/modules/auth/presentation/cubit/auth_cubit.dart';
import 'package:eidara/src/modules/auth/presentation/cubit/auth_state.dart';
import 'package:eidara/src/modules/workout/domain/repositories/skeleton_diagnostics_repository.dart';
import 'package:eidara/src/modules/workout/presentation/cubit/skeleton_diagnostics_cubit.dart';
import 'package:eidara/src/modules/workout/presentation/cubit/skeleton_diagnostics_state.dart';
import 'package:eidara/src/shared/widgets/theme_language_bar.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shimmer/shimmer.dart';

@RoutePage()
class SkeletonHomeScreen extends StatelessWidget {
  const SkeletonHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              AuthCubit.fromRepository(context.read<AuthRepository>()),
        ),
        BlocProvider(
          create: (context) {
            final cubit = SkeletonDiagnosticsCubit(
              context.read<SkeletonDiagnosticsRepository>(),
              context.read<AuthRepository>(),
              context.read<NotificationScheduler>(),
            );
            unawaited(cubit.loadHiveSummary());
            return cubit;
          },
        ),
      ],
      child: const _SkeletonHomeView(),
    );
  }
}

class _SkeletonHomeView extends StatefulWidget {
  const _SkeletonHomeView();

  @override
  State<_SkeletonHomeView> createState() => _SkeletonHomeViewState();
}

class _SkeletonHomeViewState extends State<_SkeletonHomeView>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      context.read<SkeletonDiagnosticsCubit>().recomputeTimerFromTimestamp();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final flavorConfig = context.read<FlavorConfig>();
    final user = context.read<AuthRepository>().currentUser;

    return BlocListener<AuthCubit, AuthState>(
      listener: (context, authState) {
        if (authState is AuthUnauthenticated) {
          unawaited(context.router.replace(const LoginRoute()));
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Row(
            children: [
              Text(t.app.name.toUpperCase()),
              const SizedBox(width: AppSpacing.sm),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: AppSpacing.xxs,
                ),
                color: colors.primary,
                child: Text(
                  flavorConfig.flavor.isDev
                      ? t.common.devBadge
                      : t.common.prodBadge,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colors.onPrimary,
                  ),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => context.read<AuthCubit>().signOut(),
              child: Text(t.common.logout),
            ),
          ],
        ),
        body: SafeArea(
          child:
              BlocBuilder<SkeletonDiagnosticsCubit, SkeletonDiagnosticsState>(
                builder: (context, state) {
                  final cubit = context.read<SkeletonDiagnosticsCubit>();

                  return ListView(
                    padding: EdgeInsets.all(AppSpacing.xl.w),
                    children: [
                      Text(
                        t.diagnostics.title,
                        style: theme.textTheme.headlineLarge,
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        t.diagnostics.subtitle,
                        style: theme.textTheme.bodySmall,
                      ),
                      if (user?.email != null) ...[
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          t.auth.signedInAs(
                            email: user!.displayName?.isNotEmpty ?? false
                                ? '${user.displayName} (${user.email!})'
                                : user.email!,
                          ),
                          style: theme.textTheme.titleMedium,
                        ),
                      ],
                      if (state.feedbackMessage != null) ...[
                        const SizedBox(height: AppSpacing.md),
                        Container(
                          padding: const EdgeInsets.all(AppSpacing.md),
                          color: colors.surfaceContainerHighest,
                          child: Text(
                            state.feedbackMessage!,
                            style: theme.textTheme.bodyMedium,
                          ),
                        ),
                      ],
                      const SizedBox(height: AppSpacing.xl),
                      const Divider(),
                      const SizedBox(height: AppSpacing.lg),

                      // 1. Theme & Language
                      Text(
                        t.settings.title,
                        style: theme.textTheme.headlineMedium,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      const ThemeLanguageBar(),
                      const SizedBox(height: AppSpacing.xl),
                      const Divider(),
                      const SizedBox(height: AppSpacing.lg),

                      // 2. Shimmer & ScreenUtil
                      Text(
                        t.diagnostics.shimmerTitle,
                        style: theme.textTheme.headlineMedium,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      if (state.showShimmer)
                        Shimmer.fromColors(
                          baseColor: colors.surfaceContainerHighest,
                          highlightColor: AppColors.hairlineSoft,
                          child: Container(
                            width: double.infinity,
                            height: 64.h,
                            color: colors.surfaceContainerHighest,
                          ),
                        )
                      else
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(AppSpacing.lg.w),
                          color: colors.surfaceContainerHighest,
                          child: Text(
                            t.app.tagline.replaceAll('\n', ' '),
                            style: theme.textTheme.titleMedium,
                          ),
                        ),
                      const SizedBox(height: AppSpacing.md),
                      ElevatedButton(
                        onPressed: cubit.toggleShimmer,
                        child: Text(t.diagnostics.shimmerToggle),
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      const Divider(),
                      const SizedBox(height: AppSpacing.lg),

                      // 3. Hive CE Persistence Probe
                      Text(
                        t.diagnostics.hiveTitle,
                        style: theme.textTheme.headlineMedium,
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        t.diagnostics.hiveDescription,
                        style: theme.textTheme.bodySmall,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Text(
                        state.hiveRecordCount == 0
                            ? t.diagnostics.hiveEmpty
                            : t.diagnostics.hiveSaved(
                                count: state.hiveRecordCount,
                                id: state.latestHiveId ?? '-',
                              ),
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: state.hiveRecordCount > 0
                              ? AppColors.success
                              : colors.onSurface,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Wrap(
                        spacing: AppSpacing.sm,
                        runSpacing: AppSpacing.sm,
                        children: [
                          FilledButton(
                            onPressed: state.isBusy
                                ? null
                                : cubit.saveAndFlushHiveRecord,
                            child: Text(t.diagnostics.hiveSave),
                          ),
                          ElevatedButton(
                            onPressed: cubit.loadHiveSummary,
                            child: Text(t.diagnostics.hiveReload),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      const Divider(),
                      const SizedBox(height: AppSpacing.lg),

                      // 4. Firestore Offline Probe
                      Text(
                        t.diagnostics.firestoreTitle,
                        style: theme.textTheme.headlineMedium,
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        t.diagnostics.firestoreDescription,
                        style: theme.textTheme.bodySmall,
                      ),
                      if (state.firestoreStatus != null) ...[
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          t.diagnostics.firestoreStatus(
                            status: state.firestoreStatus!,
                          ),
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: AppColors.info,
                          ),
                        ),
                      ],
                      const SizedBox(height: AppSpacing.md),
                      FilledButton(
                        onPressed: state.isBusy
                            ? null
                            : cubit.writeFirestoreProbe,
                        child: Text(t.diagnostics.firestoreWrite),
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      const Divider(),
                      const SizedBox(height: AppSpacing.lg),

                      // 5. Rest Timer & Local Notification Probe
                      Text(
                        t.diagnostics.timerTitle,
                        style: theme.textTheme.headlineMedium,
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        t.diagnostics.timerDescription,
                        style: theme.textTheme.bodySmall,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Text(
                        state.remainingSeconds > 0
                            ? t.diagnostics.timerRemaining(
                                seconds: state.remainingSeconds,
                              )
                            : t.diagnostics.timerIdle,
                        style: theme.textTheme.headlineSmall,
                      ),
                      if (state.notificationPermissionDenied) ...[
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          t.diagnostics.timerPermissionDenied,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: AppColors.sale,
                          ),
                        ),
                      ],
                      const SizedBox(height: AppSpacing.md),
                      Wrap(
                        spacing: AppSpacing.sm,
                        runSpacing: AppSpacing.sm,
                        children: [
                          FilledButton(
                            onPressed: () => cubit.startRestTimer(
                              durationSeconds: 15,
                              notificationTitle: t.app.name,
                              notificationBody: t.diagnostics.timerDone,
                            ),
                            child: Text(t.diagnostics.timerStart),
                          ),
                          ElevatedButton(
                            onPressed: cubit.cancelRestTimer,
                            child: Text(t.diagnostics.timerCancel),
                          ),
                        ],
                      ),
                      if (flavorConfig.flavor.isDev) ...[
                        const SizedBox(height: AppSpacing.xl),
                        const Divider(),
                        const SizedBox(height: AppSpacing.lg),

                        // 6. Crashlytics Probe (DEV only)
                        Text(
                          t.diagnostics.crashlyticsTitle,
                          style: theme.textTheme.headlineMedium,
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          t.diagnostics.crashlyticsDescription,
                          style: theme.textTheme.bodySmall,
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Wrap(
                          spacing: AppSpacing.sm,
                          runSpacing: AppSpacing.sm,
                          children: [
                            ElevatedButton(
                              onPressed: () => cubit.sendNonFatalCrashlytics(
                                successMessage: t.diagnostics.crashlyticsSent,
                              ),
                              child: Text(t.diagnostics.crashlyticsNonFatal),
                            ),
                            OutlinedButton(
                              onPressed: cubit.triggerTestCrash,
                              child: Text(t.diagnostics.crashlyticsTestCrash),
                            ),
                          ],
                        ),
                      ],
                    ],
                  );
                },
              ),
        ),
      ),
    );
  }
}
