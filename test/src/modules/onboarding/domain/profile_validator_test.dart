import 'package:eidara/src/modules/onboarding/domain/entities/onboarding_profile.dart';
import 'package:eidara/src/modules/onboarding/domain/services/profile_validator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ProfileValidator', () {
    test('treats empty inputs as valid because measurements are optional', () {
      expect(
        ProfileValidator.validateHeightInput('', MeasurementUnit.metric),
        isNull,
      );
      expect(
        ProfileValidator.validateHeightInput('   ', MeasurementUnit.imperial),
        isNull,
      );
      expect(
        ProfileValidator.validateWeightInput('', MeasurementUnit.metric),
        isNull,
      );
      expect(
        ProfileValidator.validateWeightInput('   ', MeasurementUnit.imperial),
        isNull,
      );
    });

    test('validates metric height bounds (100 - 250 cm)', () {
      expect(
        ProfileValidator.validateHeightInput('100', MeasurementUnit.metric),
        isNull,
      );
      expect(
        ProfileValidator.validateHeightInput('250', MeasurementUnit.metric),
        isNull,
      );
      expect(
        ProfileValidator.validateHeightInput('175,5', MeasurementUnit.metric),
        isNull,
      );
      expect(
        ProfileValidator.validateHeightInput('99.9', MeasurementUnit.metric),
        ProfileFieldError.outOfRange,
      );
      expect(
        ProfileValidator.validateHeightInput('250.1', MeasurementUnit.metric),
        ProfileFieldError.outOfRange,
      );
      expect(
        ProfileValidator.validateHeightInput('0', MeasurementUnit.metric),
        ProfileFieldError.invalidNumber,
      );
      expect(
        ProfileValidator.validateHeightInput('abc', MeasurementUnit.metric),
        ProfileFieldError.invalidNumber,
      );
    });

    test('validates imperial height bounds with rounding tolerance (~3.28 - 8.20 ft)', () {
      expect(
        ProfileValidator.validateHeightInput('3.28', MeasurementUnit.imperial),
        isNull,
      );
      expect(
        ProfileValidator.validateHeightInput('8.20', MeasurementUnit.imperial),
        isNull,
      );
      expect(
        ProfileValidator.validateHeightInput('5.74', MeasurementUnit.imperial),
        isNull,
      );
      expect(
        ProfileValidator.validateHeightInput('3.0', MeasurementUnit.imperial),
        ProfileFieldError.outOfRange,
      );
      expect(
        ProfileValidator.validateHeightInput('9.0', MeasurementUnit.imperial),
        ProfileFieldError.outOfRange,
      );
    });

    test('validates metric weight bounds (30 - 300 kg)', () {
      expect(
        ProfileValidator.validateWeightInput('30', MeasurementUnit.metric),
        isNull,
      );
      expect(
        ProfileValidator.validateWeightInput('300', MeasurementUnit.metric),
        isNull,
      );
      expect(
        ProfileValidator.validateWeightInput('72,5', MeasurementUnit.metric),
        isNull,
      );
      expect(
        ProfileValidator.validateWeightInput('29.9', MeasurementUnit.metric),
        ProfileFieldError.outOfRange,
      );
      expect(
        ProfileValidator.validateWeightInput('300.1', MeasurementUnit.metric),
        ProfileFieldError.outOfRange,
      );
      expect(
        ProfileValidator.validateWeightInput('-5', MeasurementUnit.metric),
        ProfileFieldError.invalidNumber,
      );
    });

    test('validates imperial weight bounds with rounding tolerance (~66.1 - 661.4 lbs)', () {
      expect(
        ProfileValidator.validateWeightInput('66.1', MeasurementUnit.imperial),
        isNull,
      );
      expect(
        ProfileValidator.validateWeightInput('661.4', MeasurementUnit.imperial),
        isNull,
      );
      expect(
        ProfileValidator.validateWeightInput('158.7', MeasurementUnit.imperial),
        isNull,
      );
      expect(
        ProfileValidator.validateWeightInput('60', MeasurementUnit.imperial),
        ProfileFieldError.outOfRange,
      );
      expect(
        ProfileValidator.validateWeightInput('700', MeasurementUnit.imperial),
        ProfileFieldError.outOfRange,
      );
    });
  });
}
