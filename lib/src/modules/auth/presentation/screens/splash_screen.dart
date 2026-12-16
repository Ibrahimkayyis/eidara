import 'package:auto_route/auto_route.dart';
import 'package:eidara/src/core/l10n/strings.g.dart';
import 'package:eidara/src/core/router/app_router.gr.dart';
import 'package:eidara/src/core/theme/app_colors.dart';
import 'package:eidara/src/core/theme/app_spacing.dart';
import 'package:eidara/src/modules/auth/domain/repositories/auth_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shimmer/shimmer.dart';

@RoutePage()
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _resolveInitialRoute());
  }

  Future<void> _resolveInitialRoute() async {
    if (!mounted) return;
    final user = context.read<AuthRepository>().currentUser;
    if (user != null) {
      await context.router.replace(const SkeletonHomeRoute());
    } else {
      await context.router.replace(const LoginRoute());
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.xl.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(t.app.name.toUpperCase(), style: textTheme.displayLarge),
              const SizedBox(height: AppSpacing.md),
              Shimmer.fromColors(
                baseColor: colors.surfaceContainerHighest,
                highlightColor: AppColors.hairlineSoft,
                child: Container(
                  width: 180.w,
                  height: AppSpacing.lg.h,
                  color: colors.surfaceContainerHighest,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(t.common.loading, style: textTheme.bodySmall),
            ],
          ),
        ),
      ),
    );
  }
}
