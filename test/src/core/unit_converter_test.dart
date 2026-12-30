import 'package:eidara/src/core/utils/unit_converter.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('UnitConverter', () {
    test('converts cm <-> feet and kg <-> lbs accurately', () {
      final feet = UnitConverter.cmToFeet(175);
      expect(feet, closeTo(5.7415, 0.001));
      expect(UnitConverter.feetToCm(feet), closeTo(175, 0.001));

      final lbs = UnitConverter.kgToLbs(72);
      expect(lbs, closeTo(158.7328, 0.001));
      expect(UnitConverter.lbsToKg(lbs), closeTo(72, 0.001));
    });

    test('parseDecimal accepts both dot and comma decimal separators', () {
      expect(UnitConverter.parseDecimal('175'), 175);
      expect(UnitConverter.parseDecimal('5.74'), 5.74);
      expect(UnitConverter.parseDecimal(' 5,74 '), 5.74);
      expect(UnitConverter.parseDecimal(''), isNull);
      expect(UnitConverter.parseDecimal('   '), isNull);
      expect(UnitConverter.parseDecimal('abc'), isNull);
      expect(UnitConverter.parseDecimal('1.2.3'), isNull);
      expect(UnitConverter.parseDecimal('NaN'), isNull);
      expect(UnitConverter.parseDecimal('Infinity'), isNull);
    });

    test('formatNumber strips redundant trailing zeroes', () {
      expect(UnitConverter.formatNumber(175), '175');
      expect(UnitConverter.formatNumber(175.02), '175');
      expect(UnitConverter.formatNumber(72.5), '72.5');
      expect(UnitConverter.formatNumber(5.704, maxDecimals: 2), '5.7');
      expect(UnitConverter.formatNumber(5.7415, maxDecimals: 2), '5.74');
    });
  });
}
