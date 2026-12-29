import 'package:flutter_test/flutter_test.dart';
import 'package:app2_unit_converter/models/course.dart';
import 'package:app2_unit_converter/utils/cgpa_calculator.dart';
import 'package:app2_unit_converter/utils/converter.dart';

void main() {
  group('Converter', () {
    test('1 kilometer equals 1000 meters', () {
      final r = Converter.convert(
        category: 'Length',
        from: 'Kilometer',
        to: 'Meter',
        value: 1,
      );
      expect(r, closeTo(1000, 0.0001));
    });

    test('100 Celsius equals 212 Fahrenheit', () {
      final r = Converter.convert(
        category: 'Temperature',
        from: 'Celsius',
        to: 'Fahrenheit',
        value: 100,
      );
      expect(r, closeTo(212, 0.0001));
    });

    test('0 Celsius equals 273.15 Kelvin', () {
      final r = Converter.convert(
        category: 'Temperature',
        from: 'Celsius',
        to: 'Kelvin',
        value: 0,
      );
      expect(r, closeTo(273.15, 0.0001));
    });

    test('1 kilogram is about 2.20462 pounds', () {
      final r = Converter.convert(
        category: 'Weight',
        from: 'Kilogram',
        to: 'Pound',
        value: 1,
      );
      expect(r, closeTo(2.20462, 0.0001));
    });

    test('format removes trailing zeros', () {
      expect(Converter.format(2.5), '2.5');
      expect(Converter.format(10), '10');
      expect(Converter.format(100), '100');
    });
  });

  group('CgpaCalculator', () {
    test('empty list gives 0', () {
      expect(CgpaCalculator.cgpa([]), 0);
    });

    test('weighted CGPA is computed correctly', () {
      const courses = [
        Course(code: 'CSC301', units: 3, grade: 'A'),
        Course(code: 'CSC302', units: 2, grade: 'B'),
      ];
      expect(CgpaCalculator.totalUnits(courses), 5);
      expect(CgpaCalculator.cgpa(courses), closeTo(4.6, 0.0001));
    });

    test('classification boundaries', () {
      expect(CgpaCalculator.classification(4.6), 'First Class');
      expect(CgpaCalculator.classification(3.0), 'Second Class Lower');
      expect(CgpaCalculator.classification(0.5), 'Fail');
    });
  });
}