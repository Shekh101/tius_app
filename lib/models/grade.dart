class Grade {
  final String courseCode;
  final String studentId;
  final double assignment;
  final double midterm;
  final double finalExam;

  const Grade({
    required this.courseCode,
    required this.studentId,
    required this.assignment,
    required this.midterm,
    required this.finalExam,
  });

  double get total => assignment + midterm + finalExam;

  String get letterGrade => letterGradeFor(total);

  bool get isPassed => total >= 60;

  double get gradePoint {
    if (letterGrade == 'A') return 4.0;
    if (letterGrade == 'B') return 3.0;
    if (letterGrade == 'C') return 2.0;
    if (letterGrade == 'D') return 1.0;
    return 0.0;
  }
}

String letterGradeFor(double total) {
  if (total >= 90) return 'A';
  if (total >= 80) return 'B';
  if (total >= 70) return 'C';
  if (total >= 60) return 'D';
  return 'F';
}

String formatMark(double mark) {
  if (mark == mark.roundToDouble()) {
    return mark.toStringAsFixed(0);
  }
  return mark.toStringAsFixed(1);
}
