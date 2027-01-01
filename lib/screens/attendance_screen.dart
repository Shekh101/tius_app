import 'package:flutter/material.dart';
import '../data/sample_attendance.dart';
import '../data/sample_courses.dart';
import '../theme/app_theme.dart';

class AttendanceScreen extends StatelessWidget {
  final String studentId;

  const AttendanceScreen({
    super.key,
    required this.studentId,
  });

  @override
  Widget build(BuildContext context) {
    int totalPresent = 0;
    int totalAbsent = 0;
    int totalLate = 0;

    for (final course in sampleCourses) {
      final summary = getAttendanceSummary(studentId, course.courseCode);
      totalPresent += summary['present']!;
      totalAbsent += summary['absent']!;
      totalLate += summary['late']!;
    }

    final int totalClassCount = totalPresent + totalAbsent + totalLate;
    final double overallPercentage =
        overallAttendance(studentId, sampleCourses);

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Attendance'),
      ),
      body: SingleChildScrollView(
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Overall Attendance',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '${overallPercentage.toStringAsFixed(1)}%',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  LinearProgressIndicator(
                    value: overallPercentage / 100,
                    backgroundColor: Colors.white24,
                    color: AppTheme.gold,
                    minHeight: 8,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Combined attendance across your courses.',
                    style: const TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppTheme.lightMaroon,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppTheme.maroon.withValues(alpha: 0.12)),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.info_outline, color: AppTheme.maroon),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'TIU requires at least $theoreticalAttendanceRequirement% attendance in theoretical courses '
                      'and $appliedAttendanceRequirement% in applied or laboratory courses.',
                      style: const TextStyle(
                        color: AppTheme.maroon,
                        fontWeight: FontWeight.w500,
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
                  child: _buildStatCard(
                    'Total',
                    totalClassCount.toString(),
                    Icons.menu_book,
                    Colors.blue,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildStatCard(
                    'Present',
                    totalPresent.toString(),
                    Icons.check_circle,
                    Colors.green,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildStatCard(
                    'Late',
                    totalLate.toString(),
                    Icons.access_time,
                    Colors.orange,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildStatCard(
                    'Absent',
                    totalAbsent.toString(),
                    Icons.cancel,
                    Colors.red,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 25),
            const Text(
              'Course Attendance',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: sampleCourses.length,
              itemBuilder: (context, index) {
                final course = sampleCourses[index];
                final summary =
                    getAttendanceSummary(studentId, course.courseCode);
                final double percentage = attendancePercentage(summary);
                final int absences = summary['absent']!;
                final int allowedAbsences = maximumAllowedAbsences(course);
                final bool hasFailed =
                    !meetsAttendanceRequirement(summary, course);
                final Color statusColor =
                    hasFailed ? Colors.red : Colors.green;

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          course.courseName,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          course.courseCode,
                          style: const TextStyle(color: Colors.grey),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Required attendance: ${course.requiredAttendancePercent.toStringAsFixed(0)}%',
                          style: const TextStyle(
                            color: Colors.black54,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 15),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Present: ${summary['present']}'),
                            Text('Late: ${summary['late']}'),
                            Text('Absent: ${summary['absent']}'),
                            Text(
                              '${percentage.toStringAsFixed(0)}%',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: statusColor,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: statusColor.withValues(alpha: 0.08),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                hasFailed ? Icons.cancel : Icons.check_circle,
                                color: statusColor,
                                size: 18,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  hasFailed
                                      ? 'Failed: $absences absences'
                                      : 'Eligible: $absences of $allowedAbsences allowed absences',
                                  style: TextStyle(
                                    color: statusColor,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        LinearProgressIndicator(
                          value: percentage / 100,
                          backgroundColor: Colors.grey.shade200,
                          color: statusColor,
                          minHeight: 7,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        ExpansionTile(
                          tilePadding: EdgeInsets.zero,
                          childrenPadding: const EdgeInsets.only(bottom: 8),
                          title: Text(
                            '$semesterWeekCount-week attendance record',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                          subtitle: Text(
                            '${List.generate(semesterWeekCount, (weekIndex) => getWeeklyAttendance(studentId, course.courseCode, weekIndex + 1)).where((status) => status != null).length} of $semesterWeekCount weeks recorded',
                          ),
                          children: [
                            for (int week = 1; week <= semesterWeekCount; week++)
                              ListTile(
                                dense: true,
                                contentPadding: EdgeInsets.zero,
                                title: Text('Week $week'),
                                trailing: Text(
                                  getWeeklyAttendance(
                                        studentId,
                                        course.courseCode,
                                        week,
                                      ) ??
                                      'Not recorded',
                                  style: TextStyle(
                                    color: _weeklyStatusColor(
                                      getWeeklyAttendance(
                                        studentId,
                                        course.courseCode,
                                        week,
                                      ),
                                    ),
                                    fontWeight: FontWeight.w600,
                                  ),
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
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            color: color,
            size: 25,
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(
              fontSize: 11,
              color: Colors.grey,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Color _weeklyStatusColor(String? status) {
    switch (status) {
      case 'Present':
        return Colors.green;
      case 'Late':
        return Colors.orange;
      case 'Absent':
        return Colors.red;
      default:
        return Colors.blueGrey;
    }
  }
}
