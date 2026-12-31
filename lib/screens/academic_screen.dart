import 'package:flutter/material.dart';
import '../data/sample_courses.dart';
import '../data/sample_grades.dart';
import '../models/grade.dart';
import '../theme/app_theme.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/dashboard_card.dart';

class AcademicScreen extends StatelessWidget {
  final String studentId;

  const AcademicScreen({
    super.key,
    required this.studentId,
  });

  final int completedCredits = 66;

  String academicStanding(double gpa) {
    if (gpa >= 3.5) return 'Excellent - Honor List';
    if (gpa >= 3.0) return 'Very Good';
    if (gpa >= 2.5) return 'Good';
    if (gpa >= 2.0) return 'Satisfactory';
    return 'Academic Probation';
  }

  @override
  Widget build(BuildContext context) {
    final double gpa = calculateGpa(studentId);
    final List<Grade> grades = gradesForStudent(studentId);

    int semesterCredits = 0;
    for (final course in sampleCourses) {
      semesterCredits += course.creditHours;
    }

    return Scaffold(
      appBar: const CustomAppBar(title: 'Academic Information'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: AppTheme.maroon,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Semester GPA',
                    style: TextStyle(color: Colors.white70, fontSize: 15),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    gpa.toStringAsFixed(2),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.gold,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      academicStanding(gpa),
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: DashboardCard(
                    title: 'Semester Credits',
                    value: '$semesterCredits',
                    icon: Icons.school_outlined,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DashboardCard(
                    title: 'Completed Credits',
                    value: '$completedCredits',
                    icon: Icons.task_alt,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 25),
            _buildSectionTitle('Program Information'),
            _buildInfoCard([
              _buildInfoRow(
                Icons.account_balance_outlined,
                'University',
                'Tishk International University',
              ),
              _buildInfoRow(
                Icons.business_outlined,
                'College',
                'College of Engineering and Computer Science',
              ),
              _buildInfoRow(
                Icons.computer_outlined,
                'Department',
                'Computer Science',
              ),
              _buildInfoRow(
                Icons.calendar_month_outlined,
                'Academic Level',
                'Third Year',
              ),
              _buildInfoRow(
                Icons.date_range_outlined,
                'Academic Year',
                '2026 - 2027',
              ),
              _buildInfoRow(
                Icons.supervisor_account_outlined,
                'Academic Advisor',
                'Dr. Mohammed',
              ),
            ]),
            const SizedBox(height: 25),
            _buildSectionTitle('Semester Results'),
            _buildInfoCard([
              for (final grade in grades) _buildResultRow(grade),
            ]),
            const SizedBox(height: 25),
            _buildSectionTitle('Grading Scale'),
            _buildInfoCard([
              _buildScaleRow('A', '90 - 100', '4.0', Colors.green),
              _buildScaleRow('B', '80 - 89', '3.0', Colors.blue),
              _buildScaleRow('C', '70 - 79', '2.0', Colors.orange),
              _buildScaleRow('D', '60 - 69', '1.0', Colors.deepOrange),
              _buildScaleRow('F', 'Below 60', '0.0', Colors.red),
            ]),
            const SizedBox(height: 10),
            const Text(
              'This grading scale is demonstration data used in this application.',
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: AppTheme.maroon,
        ),
      ),
    );
  }

  Widget _buildInfoCard(List<Widget> children) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(children: children),
    );
  }

  Widget _buildInfoRow(IconData icon, String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppTheme.maroon, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResultRow(Grade grade) {
    final course = findCourse(grade.courseCode);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  course.courseName,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Text(
                  '${course.courseCode} • ${course.creditHours} Credits',
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ),
          Text(
            '${grade.letterGrade}  (${grade.gradePoint.toStringAsFixed(1)})',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: AppTheme.maroon,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScaleRow(
    String letter,
    String range,
    String points,
    Color color,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          CircleAvatar(
            radius: 16,
            backgroundColor: color.withValues(alpha: 0.12),
            child: Text(
              letter,
              style: TextStyle(color: color, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 15),
          Expanded(child: Text(range)),
          Text(
            '$points points',
            style: const TextStyle(color: Colors.black54),
          ),
        ],
      ),
    );
  }
}
