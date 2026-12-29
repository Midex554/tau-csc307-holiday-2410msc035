import '../models/course.dart';

class CgpaCalculator {
  static int totalUnits(List<Course> courses) =>
      courses.fold(0, (sum, c) => sum + c.units);

  static double cgpa(List<Course> courses) {
    final units = totalUnits(courses);
    if (units == 0) return 0;
    final points =
    courses.fold<int>(0, (sum, c) => sum + c.units * c.gradePoint);
    return points / units;
  }

  static String classification(double cgpa) {
    if (cgpa >= 4.5) return 'First Class';
    if (cgpa >= 3.5) return 'Second Class Upper';
    if (cgpa >= 2.4) return 'Second Class Lower';
    if (cgpa >= 1.5) return 'Third Class';
    if (cgpa >= 1.0) return 'Pass';
    return 'Fail';
  }
}