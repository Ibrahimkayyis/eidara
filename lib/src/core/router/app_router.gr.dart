// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:auto_route/auto_route.dart' as _i14;
import 'package:collection/collection.dart' as _i16;
import 'package:eidara/src/modules/auth/presentation/screens/login_screen.dart'
    as _i3;
import 'package:eidara/src/modules/auth/presentation/screens/register_screen.dart'
    as _i7;
import 'package:eidara/src/modules/auth/presentation/screens/reset_password_screen.dart'
    as _i8;
import 'package:eidara/src/modules/auth/presentation/screens/splash_screen.dart'
    as _i10;
import 'package:eidara/src/modules/onboarding/presentation/screens/onboarding_profile_screen.dart'
    as _i4;
import 'package:eidara/src/modules/training_setup/presentation/screens/exercise_catalog_picker_screen.dart'
    as _i1;
import 'package:eidara/src/modules/training_setup/presentation/screens/experience_level_screen.dart'
    as _i2;
import 'package:eidara/src/modules/training_setup/presentation/screens/program_builder_screen.dart'
    as _i5;
import 'package:eidara/src/modules/training_setup/presentation/screens/program_preview_screen.dart'
    as _i6;
import 'package:eidara/src/modules/training_setup/presentation/screens/training_goal_screen.dart'
    as _i11;
import 'package:eidara/src/modules/training_setup/presentation/screens/weekly_schedule_screen.dart'
    as _i12;
import 'package:eidara/src/modules/training_setup/presentation/screens/welcome_screen.dart'
    as _i13;
import 'package:eidara/src/modules/workout/presentation/screens/skeleton_home_screen.dart'
    as _i9;
import 'package:material_ui/material_ui.dart' as _i15;

/// generated route for
/// [_i1.ExerciseCatalogPickerScreen]
class ExerciseCatalogPickerRoute
    extends _i14.PageRouteInfo<ExerciseCatalogPickerRouteArgs> {
  ExerciseCatalogPickerRoute({
    required String sessionTabLabel,
    List<String> existingExerciseIds = const [],
    _i15.Key? key,
    List<_i14.PageRouteInfo>? children,
  }) : super(
         ExerciseCatalogPickerRoute.name,
         args: ExerciseCatalogPickerRouteArgs(
           sessionTabLabel: sessionTabLabel,
           existingExerciseIds: existingExerciseIds,
           key: key,
         ),
         initialChildren: children,
       );

  static const String name = 'ExerciseCatalogPickerRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ExerciseCatalogPickerRouteArgs>();
      return _i1.ExerciseCatalogPickerScreen(
        sessionTabLabel: args.sessionTabLabel,
        existingExerciseIds: args.existingExerciseIds,
        key: args.key,
      );
    },
  );
}

class ExerciseCatalogPickerRouteArgs {
  const ExerciseCatalogPickerRouteArgs({
    required this.sessionTabLabel,
    this.existingExerciseIds = const [],
    this.key,
  });

  final String sessionTabLabel;

  final List<String> existingExerciseIds;

  final _i15.Key? key;

  @override
  String toString() {
    return 'ExerciseCatalogPickerRouteArgs{sessionTabLabel: $sessionTabLabel, existingExerciseIds: $existingExerciseIds, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ExerciseCatalogPickerRouteArgs) return false;
    return sessionTabLabel == other.sessionTabLabel &&
        const _i16.ListEquality<String>().equals(
          existingExerciseIds,
          other.existingExerciseIds,
        ) &&
        key == other.key;
  }

  @override
  int get hashCode =>
      sessionTabLabel.hashCode ^
      const _i16.ListEquality<String>().hash(existingExerciseIds) ^
      key.hashCode;
}

/// generated route for
/// [_i2.ExperienceLevelScreen]
class ExperienceLevelRoute extends _i14.PageRouteInfo<void> {
  const ExperienceLevelRoute({List<_i14.PageRouteInfo>? children})
    : super(ExperienceLevelRoute.name, initialChildren: children);

  static const String name = 'ExperienceLevelRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      return const _i2.ExperienceLevelScreen();
    },
  );
}

/// generated route for
/// [_i3.LoginScreen]
class LoginRoute extends _i14.PageRouteInfo<void> {
  const LoginRoute({List<_i14.PageRouteInfo>? children})
    : super(LoginRoute.name, initialChildren: children);

  static const String name = 'LoginRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      return const _i3.LoginScreen();
    },
  );
}

/// generated route for
/// [_i4.OnboardingProfileScreen]
class OnboardingProfileRoute extends _i14.PageRouteInfo<void> {
  const OnboardingProfileRoute({List<_i14.PageRouteInfo>? children})
    : super(OnboardingProfileRoute.name, initialChildren: children);

  static const String name = 'OnboardingProfileRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      return const _i4.OnboardingProfileScreen();
    },
  );
}

/// generated route for
/// [_i5.ProgramBuilderScreen]
class ProgramBuilderRoute extends _i14.PageRouteInfo<ProgramBuilderRouteArgs> {
  ProgramBuilderRoute({
    _i15.Key? key,
    int initialSessionIndex = 0,
    List<_i14.PageRouteInfo>? children,
  }) : super(
         ProgramBuilderRoute.name,
         args: ProgramBuilderRouteArgs(
           key: key,
           initialSessionIndex: initialSessionIndex,
         ),
         initialChildren: children,
       );

  static const String name = 'ProgramBuilderRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ProgramBuilderRouteArgs>(
        orElse: () => const ProgramBuilderRouteArgs(),
      );
      return _i5.ProgramBuilderScreen(
        key: args.key,
        initialSessionIndex: args.initialSessionIndex,
      );
    },
  );
}

class ProgramBuilderRouteArgs {
  const ProgramBuilderRouteArgs({this.key, this.initialSessionIndex = 0});

  final _i15.Key? key;

  final int initialSessionIndex;

  @override
  String toString() {
    return 'ProgramBuilderRouteArgs{key: $key, initialSessionIndex: $initialSessionIndex}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ProgramBuilderRouteArgs) return false;
    return key == other.key && initialSessionIndex == other.initialSessionIndex;
  }

  @override
  int get hashCode => key.hashCode ^ initialSessionIndex.hashCode;
}

/// generated route for
/// [_i6.ProgramPreviewScreen]
class ProgramPreviewRoute extends _i14.PageRouteInfo<void> {
  const ProgramPreviewRoute({List<_i14.PageRouteInfo>? children})
    : super(ProgramPreviewRoute.name, initialChildren: children);

  static const String name = 'ProgramPreviewRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      return const _i6.ProgramPreviewScreen();
    },
  );
}

/// generated route for
/// [_i7.RegisterScreen]
class RegisterRoute extends _i14.PageRouteInfo<void> {
  const RegisterRoute({List<_i14.PageRouteInfo>? children})
    : super(RegisterRoute.name, initialChildren: children);

  static const String name = 'RegisterRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      return const _i7.RegisterScreen();
    },
  );
}

/// generated route for
/// [_i8.ResetPasswordScreen]
class ResetPasswordRoute extends _i14.PageRouteInfo<void> {
  const ResetPasswordRoute({List<_i14.PageRouteInfo>? children})
    : super(ResetPasswordRoute.name, initialChildren: children);

  static const String name = 'ResetPasswordRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      return const _i8.ResetPasswordScreen();
    },
  );
}

/// generated route for
/// [_i9.SkeletonHomeScreen]
class SkeletonHomeRoute extends _i14.PageRouteInfo<void> {
  const SkeletonHomeRoute({List<_i14.PageRouteInfo>? children})
    : super(SkeletonHomeRoute.name, initialChildren: children);

  static const String name = 'SkeletonHomeRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      return const _i9.SkeletonHomeScreen();
    },
  );
}

/// generated route for
/// [_i10.SplashScreen]
class SplashRoute extends _i14.PageRouteInfo<void> {
  const SplashRoute({List<_i14.PageRouteInfo>? children})
    : super(SplashRoute.name, initialChildren: children);

  static const String name = 'SplashRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      return const _i10.SplashScreen();
    },
  );
}

/// generated route for
/// [_i11.TrainingGoalScreen]
class TrainingGoalRoute extends _i14.PageRouteInfo<void> {
  const TrainingGoalRoute({List<_i14.PageRouteInfo>? children})
    : super(TrainingGoalRoute.name, initialChildren: children);

  static const String name = 'TrainingGoalRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      return const _i11.TrainingGoalScreen();
    },
  );
}

/// generated route for
/// [_i12.WeeklyScheduleScreen]
class WeeklyScheduleRoute extends _i14.PageRouteInfo<void> {
  const WeeklyScheduleRoute({List<_i14.PageRouteInfo>? children})
    : super(WeeklyScheduleRoute.name, initialChildren: children);

  static const String name = 'WeeklyScheduleRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      return const _i12.WeeklyScheduleScreen();
    },
  );
}

/// generated route for
/// [_i13.WelcomeScreen]
class WelcomeRoute extends _i14.PageRouteInfo<void> {
  const WelcomeRoute({List<_i14.PageRouteInfo>? children})
    : super(WelcomeRoute.name, initialChildren: children);

  static const String name = 'WelcomeRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      return const _i13.WelcomeScreen();
    },
  );
}
