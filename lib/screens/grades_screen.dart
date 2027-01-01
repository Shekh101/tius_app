import 'package:flutter/material.dart';
import '../data/sample_courses.dart';
import '../data/sample_grades.dart';
import '../models/grade.dart';
import '../theme/app_theme.dart';

class GradesScreen extends StatelessWidget {
  final String studentId;

  const GradesScreen({
    super.key,
    required this.studentId,
  });

  Color getGradeColor(String grade) {
    if (grade == 'AA' || grade == 'BA') return Colors.green;
    if (grade == 'BB' || grade == 'CB') return Colors.blue;
    if (grade == 'CC' || grade == 'DC') return Colors.orange;
    if (grade == 'DD' || grade == 'FD') return Colors.deepOrange;
    return Colors.red;
  }

  @override
  Widget build(BuildContext context) {
    final List<Grade> grades = gradesForStudent(studentId);
    final double gpa = calculateGpa(studentId);

    double totalMarks = 0;
    for (final grade in grades) {
      totalMarks += grade.total;
    }
    final double average = grades.isEmpty ? 0 : totalMarks / grades.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Grades'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppTheme.maroon,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Academic Performance',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          '${average.toStringAsFixed(1)}%',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          'Average across ${grades.length} courses',
                          style: const TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppTheme.gold,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      children: [
                        const Text(
                          'GPA',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                          ),
                        ),
                        Text(
                          gpa.toStringAsFixed(2),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
            const Text(
              'Course Results',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: grades.isEmpty
                  ? const Center(
                      child: Text(
                        'No grades have been published yet.',
                        style: TextStyle(color: Colors.grey),
                      ),
                    )
                  : ListView.builder(
                      itemCount: grades.length,
                      itemBuilder: (context, index) {
                        final Grade grade = grades[index];
                        final String letter = grade.letterGrade;
                        final Color gradeColor = getGradeColor(letter);
                        final String result = gradeResultForStudent(grade);
                        final course = findCourse(grade.courseCode);

                        return Card(
                          margin: const EdgeInsets.only(bottom: 15),
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            findCourse(grade.courseCode)
                                                .courseName,
                                            style: const TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            grade.courseCode,
                                            style: const TextStyle(
                                              color: Colors.grey,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color:
                                            gradeColor.withValues(alpha: 0.12),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Text(
                                        letter,
                                        style: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                          color: gradeColor,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 18),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    _buildMark(
                                      'Assignment',
                                      grade.assignment,
                                      course.assignmentMax,
                                    ),
                                    _buildMark(
                                      'Midterm',
                                      grade.midterm,
                                      course.midtermMax,
                                    ),
                                    _buildMark(
                                      'Final',
                                      grade.finalExam,
                                      course.finalExamMax,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 18),
                                const Divider(),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      result,
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                        color: result == 'Failed'
                                            ? Colors.red
                                            : Colors.green,
                                      ),
                                    ),
                                    Text(
                                      '${formatMark(grade.total)} / ${formatMark(course.totalAssessmentMarks)}',
                                      style: TextStyle(
                                        fontSize: 17,
                                        fontWeight: FontWeight.bold,
                                        color: gradeColor,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMark(String title, double mark, double maximum) {
    return Column(
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          '${formatMark(mark)}/$maximum',
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
