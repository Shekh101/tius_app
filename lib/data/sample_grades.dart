import '../models/grade.dart';
import 'sample_courses.dart';

final List<Grade> gradeRecords = [
  const Grade(
    courseCode: 'ITCS312',
    studentId: '202400123',
    assignment: 18,
    midterm: 27,
    finalExam: 45,
  ),
  const Grade(
    courseCode: 'ITCS301',
    studentId: '202400123',
    assignment: 17,
    midterm: 25,
    finalExam: 42,
  ),
  const Grade(
    courseCode: 'ITCS305',
    studentId: '202400123',
    assignment: 19,
    midterm: 28,
    finalExam: 46,
  ),
  const Grade(
    courseCode: 'ITCS310',
    studentId: '202400123',
    assignment: 16,
    midterm: 24,
    finalExam: 40,
  ),
  const Grade(
    courseCode: 'ITCS315',
    studentId: '202400123',
    assignment: 18,
    midterm: 26,
    finalExam: 43,
  ),
  const Grade(
    courseCode: 'ITCS320',
    studentId: '202400123',
    assignment: 19,
    midterm: 29,
    finalExam: 47,
  ),
  const Grade(
    courseCode: 'ITCS312',
    studentId: '202400124',
    assignment: 16,
    midterm: 24,
    finalExam: 38,
  ),
  const Grade(
    courseCode: 'ITCS301',
    studentId: '202400126',
    assignment: 19,
    midterm: 26,
    finalExam: 44,
  ),
];

Grade? findGrade(String courseCode, String studentId) {
  for (final grade in gradeRecords) {
    if (grade.courseCode == courseCode && grade.studentId == studentId) {
      return grade;
    }
  }
  return null;
}

void saveGrade(Grade newGrade) {
  for (int i = 0; i < gradeRecords.length; i++) {
    if (gradeRecords[i].courseCode == newGrade.courseCode &&
        gradeRecords[i].studentId == newGrade.studentId) {
      gradeRecords[i] = newGrade;
      return;
    }
  }
  gradeRecords.add(newGrade);
}

List<Grade> gradesForStudent(String studentId) {
  return gradeRecords
      .where((grade) => grade.studentId == studentId)
      .toList();
}

double calculateGpa(String studentId) {
  double totalPoints = 0;
  int totalCredits = 0;

  for (final grade in gradesForStudent(studentId)) {
    final int creditHours = findCourse(grade.courseCode).creditHours;
    totalPoints += grade.gradePoint * creditHours;
    totalCredits += creditHours;
  }

  if (totalCredits == 0) {
    return 0;
  }

  return totalPoints / totalCredits;
}

String gradeResultForStudent(Grade grade) {
  if (grade.total >= 70) return 'Passed';
  if (grade.total >= 50 && calculateGpa(grade.studentId) > 2.0) {
    return 'Conditional Pass';
  }
  return 'Failed';
}
