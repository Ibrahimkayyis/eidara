import 'dart:async';

import 'package:eidara/src/core/error/app_failure.dart';
import 'package:eidara/src/core/result/result.dart';
import 'package:eidara/src/modules/onboarding/domain/entities/onboarding_profile.dart';
import 'package:eidara/src/modules/onboarding/domain/repositories/onboarding_profile_repository.dart';
import 'package:eidara/src/modules/onboarding/domain/services/profile_validator.dart';
import 'package:eidara/src/modules/onboarding/presentation/cubit/onboarding_profile_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockOnboardingProfileRepository extends Mock
    implements OnboardingProfileRepository;

void main() {
  late _MockOnboardingProfileRepository repository;

  setUpAll(() {
    registerFallbackValue(const OnboardingProfile());
    registerFallbackValue(MeasurementUnit.metric);
  });

  setUp(() {
    repository = _MockOnboardingProfileRepository();
  });

  group('OnboardingProfileCubit', () {
    test('starts with metric default, unselected gender, and empty inputs', () {
      final cubit = OnboardingProfileCubit.fromRepository(repository);
      addTearDown(cubit.close);

      expect(cubit.state.unit, MeasurementUnit.metric);
      expect(cubit.state.gender, isNull);
      expect(cubit.state.heightInput, isEmpty);
      expect(cubit.state.weightInput, isEmpty);
      expect(cubit.state.canonicalHeightCm, isNull);
      expect(cubit.state.canonicalWeightKg, isNull);
      expect(cubit.state.isSubmitting, isFalse);
    });

    test(
      'preserves canonical metric values without drift across unit toggles',
      () {
        final cubit = OnboardingProfileCubit.fromRepository(repository);
        addTearDown(cubit.close);

        cubit
          ..updateHeightInput('175')
          ..updateWeightInput('72');

        expect(cubit.state.canonicalHeightCm, 175);
        expect(cubit.state.canonicalWeightKg, 72);

        cubit.selectUnit(MeasurementUnit.imperial);
        expect(cubit.state.unit, MeasurementUnit.imperial);
        expect(cubit.state.heightInput, '5.74');
        expect(cubit.state.weightInput, '158.7');
        expect(cubit.state.canonicalHeightCm, 175);
        expect(cubit.state.canonicalWeightKg, 72);

        cubit.selectUnit(MeasurementUnit.metric);
        expect(cubit.state.unit, MeasurementUnit.metric);
        expect(cubit.state.heightInput, '175');
        expect(cubit.state.weightInput, '72');
        expect(cubit.state.canonicalHeightCm, 175);
        expect(cubit.state.canonicalWeightKg, 72);
      },
    );

    test(
      'blocks submit on out-of-range values without clearing user input',
      () async {
        final cubit = OnboardingProfileCubit.fromRepository(repository);
        addTearDown(cubit.close);

        cubit
          ..updateHeightInput('90')
          ..updateWeightInput('350');

        await cubit.submit();

        expect(cubit.state.heightError, ProfileFieldError.outOfRange);
        expect(cubit.state.weightError, ProfileFieldError.outOfRange);
        expect(cubit.state.heightInput, '90');
        expect(cubit.state.weightInput, '350');
        expect(cubit.state.isCompleted, isFalse);
        verifyNever(() => repository.saveProfile(any()));
      },
    );

    test(
      'saves canonical profile and converts ProfileGender.skip to null',
      () async {
        OnboardingProfile? saved;
        when(() => repository.saveProfile(any())).thenAnswer((inv) async {
          saved = inv.positionalArguments.first as OnboardingProfile;
          return const Success(null);
        });

        final cubit = OnboardingProfileCubit.fromRepository(repository);
        addTearDown(cubit.close);

        cubit
          ..selectGender(ProfileGender.skip)
          ..updateHeightInput('175')
          ..updateWeightInput('72')
          ..selectUnit(MeasurementUnit.imperial);

        await cubit.submit();

        expect(cubit.state.isCompleted, isTrue);
        expect(saved, isNotNull);
        expect(saved!.unit, MeasurementUnit.imperial);
        expect(saved!.gender, isNull);
        expect(saved!.heightCm, 175);
        expect(saved!.weightKg, 72);
      },
    );

    test('emits errorMessage when save fails', () async {
      when(() => repository.saveProfile(any())).thenAnswer(
        (_) async => const ErrorResult(
          LocalStorageFailure(message: 'Storage write failed.'),
        ),
      );

      final cubit = OnboardingProfileCubit.fromRepository(repository);
      addTearDown(cubit.close);

      await cubit.submit();

      expect(cubit.state.isSubmitting, isFalse);
      expect(cubit.state.isCompleted, isFalse);
      expect(cubit.state.errorMessage, 'Storage write failed.');
    });

    test('skip persists preferred unit only and emits isSkipped', () async {
      when(() => repository.skipProfile(unit: MeasurementUnit.imperial))
          .thenAnswer((_) async => const Success(null));

      final cubit = OnboardingProfileCubit.fromRepository(repository);
      addTearDown(cubit.close);

      cubit
        ..selectUnit(MeasurementUnit.imperial)
        ..selectGender(ProfileGender.male)
        ..updateHeightInput('5.8');

      await cubit.skip();

      expect(cubit.state.isSkipped, isTrue);
      verify(() => repository.skipProfile(unit: MeasurementUnit.imperial))
          .called(1);
      verifyNever(() => repository.saveProfile(any()));
    });

    test('ignores concurrent submit calls while already submitting', () async {
      final completer = Completer<Result<void>>();
      when(() => repository.saveProfile(any()))
          .thenAnswer((_) => completer.future);

      final cubit = OnboardingProfileCubit.fromRepository(repository);
      addTearDown(cubit.close);

      final first = cubit.submit();
      final second = cubit.submit();

      completer.complete(const Success(null));
      await Future.wait([first, second]);

      verify(() => repository.saveProfile(any())).called(1);
    });
  });
}
