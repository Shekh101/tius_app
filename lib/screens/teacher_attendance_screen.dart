import 'package:flutter/material.dart';
import '../data/sample_attendance.dart';
import '../data/sample_courses.dart';
import '../data/sample_students.dart';
import '../models/course.dart';
import '../models/student.dart';
import '../theme/app_theme.dart';

class TeacherAttendanceScreen extends StatefulWidget {
  final String teacherName;

  const TeacherAttendanceScreen({
    super.key,
    required this.teacherName,
  });

  @override
  State<TeacherAttendanceScreen> createState() =>
      _TeacherAttendanceScreenState();
}

class _TeacherAttendanceScreenState extends State<TeacherAttendanceScreen> {
  late final List<Course> courses;
  late String selectedCourse;
  int selectedWeek = 1;

  final Map<String, String> attendance = {};

  @override
  void initState() {
    super.initState();
    courses = coursesForTeacher(widget.teacherName);
    selectedCourse = courses.isEmpty ? '' : courses.first.courseCode;
  }

  String getStudentKey(String courseCode, String studentId) {
    return '${courseCode}_$studentId';
  }

  String getAttendance(String studentId) {
    final String key = getStudentKey(selectedCourse, studentId);
    return attendance[key] ??
        getWeeklyAttendance(studentId, selectedCourse, selectedWeek) ??
        'Present';
  }

  void changeAttendance(String studentId, String status) {
    final String key = getStudentKey(selectedCourse, studentId);

    setState(() {
      attendance[key] = status;
    });
  }

  void resetAttendance() {
    final List<Student> students = studentsInCourse(selectedCourse);

    setState(() {
      for (final student in students) {
        final String key = getStudentKey(selectedCourse, student.id);
        attendance.remove(key);
        clearWeeklyAttendance(student.id, selectedCourse, selectedWeek);
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Week $selectedWeek attendance has been reset.'),
      ),
    );
  }

  void saveSessionAttendance() {
    final List<Student> students = studentsInCourse(selectedCourse);

    for (final student in students) {
      recordAttendance(
        student.id,
        selectedCourse,
        selectedWeek,
        getAttendance(student.id),
      );
    }

    setState(() {});

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Week $selectedWeek attendance saved for $selectedCourse.'),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Student> students = studentsInCourse(selectedCourse);

    int presentCount = 0;
    int absentCount = 0;
    int lateCount = 0;

    for (final student in students) {
      final String status = getAttendance(student.id);

      if (status == 'Present') {
        presentCount++;
      } else if (status == 'Absent') {
        absentCount++;
      } else if (status == 'Late') {
        lateCount++;
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Attendance Management',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: AppTheme.maroon,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: courses.isEmpty
          ? const Center(child: Text('No courses assigned yet.'))
          : Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Manage Attendance',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Select a course and record student attendance.',
                    style: TextStyle(color: Colors.black54),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: DropdownButtonFormField<String>(
                      initialValue: selectedCourse,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        labelText: 'Select Course',
                        border: InputBorder.none,
                      ),
                      items: courses.map((course) {
                        return DropdownMenuItem<String>(
                          value: course.courseCode,
                          child: Text(
                            '${course.courseCode} - ${course.courseName}',
                            overflow: TextOverflow.ellipsis,
                          ),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          selectedCourse = value!;
                        });
                      },
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: DropdownButtonFormField<int>(
                      initialValue: selectedWeek,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        labelText: 'Select Week',
                        border: InputBorder.none,
                      ),
                      items: List.generate(semesterWeekCount, (index) => index + 1)
                          .map((week) => DropdownMenuItem<int>(
                                value: week,
                                child: Text('Week $week'),
                              ))
                          .toList(),
                      onChanged: (value) {
                        if (value == null) return;
                        setState(() {
                          selectedWeek = value;
                          attendance.clear();
                        });
                      },
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildCompactCount('Present', presentCount, Colors.green),
                        _buildCompactCount('Absent', absentCount, Colors.red),
                        _buildCompactCount('Late', lateCount, Colors.orange),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Student List',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextButton.icon(
                        onPressed: resetAttendance,
                        icon: const Icon(Icons.refresh),
                        label: const Text('Reset'),
                        style: TextButton.styleFrom(
                          foregroundColor: AppTheme.maroon,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Expanded(
                    child: ListView.builder(
                      itemCount: students.length,
                      itemBuilder: (context, index) {
                        final Student student = students[index];
                        final String status = getAttendance(student.id);

                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          child: Padding(
                            padding: const EdgeInsets.all(14),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    const CircleAvatar(
                                      backgroundColor: AppTheme.lightMaroon,
                                      child: Icon(
                                        Icons.person,
                                        color: AppTheme.maroon,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            student.name,
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 15,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            'ID: ${student.id}',
                                            style: const TextStyle(
                                              color: Colors.grey,
                                              fontSize: 12,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    _buildStatusBadge(status),
                                  ],
                                ),
                                const SizedBox(height: 15),
                                const Text(
                                  'Attendance Status',
                                  style: TextStyle(fontWeight: FontWeight.w600),
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    _buildStatusButton(
                                      'Present',
                                      Colors.green,
                                      status,
                                      () {
                                        changeAttendance(student.id, 'Present');
                                      },
                                    ),
                                    const SizedBox(width: 6),
                                    _buildStatusButton(
                                      'Absent',
                                      Colors.red,
                                      status,
                                      () {
                                        changeAttendance(student.id, 'Absent');
                                      },
                                    ),
                                    const SizedBox(width: 6),
                                    _buildStatusButton(
                                      'Late',
                                      Colors.orange,
                                      status,
                                      () {
                                        changeAttendance(student.id, 'Late');
                                      },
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
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton.icon(
                      onPressed: saveSessionAttendance,
                      icon: const Icon(Icons.save),
                      label: const Text(
                        'Save Attendance',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.maroon,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildCompactCount(
    String title,
    int value,
    Color color,
  ) {
    return Text(
      '$title: $value',
      style: TextStyle(
        color: color,
        fontWeight: FontWeight.w600,
        fontSize: 13,
      ),
    );
  }

  Widget _buildStatusBadge(String status) {
    Color color;

    if (status == 'Present') {
      color = Colors.green;
    } else if (status == 'Absent') {
      color = Colors.red;
    } else {
      color = Colors.orange;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.bold,
          fontSize: 11,
        ),
      ),
    );
  }

  Widget _buildStatusButton(
    String title,
    Color color,
    String currentStatus,
    VoidCallback onPressed,
  ) {
    final bool isSelected = currentStatus == title;

    return Expanded(
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: isSelected ? color : Colors.white,
          foregroundColor: isSelected ? Colors.white : color,
          side: BorderSide(color: color),
          padding: const EdgeInsets.symmetric(vertical: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(9),
          ),
        ),
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
