import 'package:material_ui/material_ui.dart';

class AppTheme {
  static const Color blue = Color(0xFF1E6FFF);
  static const Color deepBlue = Color(0xFF0A3FBF);
  static const Color skyBlue = Color(0xFF4DA3FF);
  static const Color navy = Color(0xFF071226);
  static const Color ice = Color(0xFFF2F7FF);

  static const Color incomeColor = Color(0xFF16A34A);
  static const Color expenseColor = Color(0xFFE11D48);

  static const LinearGradient headerGradient = LinearGradient(
    colors: [skyBlue, blue, deepBlue],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient barGradient = LinearGradient(
    colors: [deepBlue, blue],
  );

  static ThemeData light() => _build(Brightness.light);
  static ThemeData dark() => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: blue,
        brightness: brightness,
      ),
      scaffoldBackgroundColor: isDark ? navy : ice,
    );
  }
}