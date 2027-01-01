class Course {
  final String courseCode;
  final String courseName;
  final String instructor;
  final int creditHours;
  final String schedule;
  final double assignmentMax;
  final double midtermMax;
  final double finalExamMax;
  final double requiredAttendancePercent;

  const Course({
    required this.courseCode,
    required this.courseName,
    required this.instructor,
    required this.creditHours,
    required this.schedule,
    required this.assignmentMax,
    required this.midtermMax,
    required this.finalExamMax,
    required this.requiredAttendancePercent,
  }) : assert(assignmentMax + midtermMax + finalExamMax == 100);

  double get totalAssessmentMarks =>
      assignmentMax + midtermMax + finalExamMax;
}
