class Course {
  final String code;
  final int units;
  final String grade;

  const Course({
    required this.code,
    required this.units,
    required this.grade,
  });

  /// 5-point scale
  static const Map<String, int> gradePoints = {
    'A': 5,
    'B': 4,
    'C': 3,
    'D': 2,
    'E': 1,
    'F': 0,
  };

  int get gradePoint => gradePoints[grade] ?? 0;
}