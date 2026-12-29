class Converter {
  static const List<String> categories = ['Length', 'Weight', 'Temperature'];

  static const List<String> _temperatureUnits = [
    'Celsius',
    'Fahrenheit',
    'Kelvin',
  ];

  // Every factor is relative to the category's base unit
  // (Length: meter, Weight: kilogram).
  static const Map<String, Map<String, double>> _factors = {
    'Length': {
      'Meter': 1.0,
      'Kilometer': 1000.0,
      'Centimeter': 0.01,
      'Mile': 1609.344,
      'Foot': 0.3048,
      'Inch': 0.0254,
    },
    'Weight': {
      'Kilogram': 1.0,
      'Gram': 0.001,
      'Pound': 0.45359237,
      'Ounce': 0.028349523125,
    },
  };

  static List<String> unitsFor(String category) {
    if (category == 'Temperature') return _temperatureUnits;
    return _factors[category]!.keys.toList();
  }

  static double convert({
    required String category,
    required String from,
    required String to,
    required double value,
  }) {
    if (category == 'Temperature') {
      return _convertTemperature(value, from, to);
    }
    final factors = _factors[category]!;
    return value * factors[from]! / factors[to]!;
  }

  static double _convertTemperature(double value, String from, String to) {
    double celsius;
    switch (from) {
      case 'Celsius':
        celsius = value;
        break;
      case 'Fahrenheit':
        celsius = (value - 32) * 5 / 9;
        break;
      default:
        celsius = value - 273.15;
    }
    switch (to) {
      case 'Celsius':
        return celsius;
      case 'Fahrenheit':
        return celsius * 9 / 5 + 32;
      default:
        return celsius + 273.15;
    }
  }

  /// Removes useless trailing zeros: 2.500000 -> 2.5, 10.000000 -> 10
  static String format(double value) {
    var s = value.toStringAsFixed(6);
    if (s.contains('.')) {
      s = s.replaceFirst(RegExp(r'0+$'), '');
      s = s.replaceFirst(RegExp(r'\.$'), '');
    }
    return s == '-0' ? '0' : s;
  }
}