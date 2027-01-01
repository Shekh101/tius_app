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

  bool get isPassed => total >= 70;

  double get gradePoint {
    switch (letterGrade) {
      case 'AA':
        return 4.0;
      case 'BA':
        return 3.5;
      case 'BB':
        return 3.0;
      case 'CB':
        return 2.5;
      case 'CC':
        return 2.0;
      case 'DC':
        return 1.5;
      case 'DD':
        return 1.0;
      case 'FD':
        return 0.5;
      default:
        return 0.0;
    }
  }
}

String letterGradeFor(double total) {
  if (total >= 90) return 'AA';
  if (total >= 85) return 'BA';
  if (total >= 80) return 'BB';
  if (total >= 75) return 'CB';
  if (total >= 70) return 'CC';
  if (total >= 60) return 'DC';
  if (total >= 50) return 'DD';
  if (total >= 40) return 'FD';
  return 'FF';
}

String formatMark(double mark) {
  if (mark == mark.roundToDouble()) {
    return mark.toStringAsFixed(0);
  }
  return mark.toStringAsFixed(1);
}
